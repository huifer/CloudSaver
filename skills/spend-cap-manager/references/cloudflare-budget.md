# Case: Cloudflare Budget Management

## Problem

No built-in spend cap for Cloudflare services.

## Solution

### Workers Budget Control

```javascript
export default {
  async fetch(request, env, ctx) {
    // Check daily request count
    const today = new Date().toISOString().split('T')[0];
    const count = await env.USAGE_KV.get(`requests:${today}`) || 0;
    
    if (count > 80000) { // 80% of free tier
      return new Response('Daily limit exceeded', { status: 429 });
    }
    
    // Increment counter
    await env.USAGE_KV.put(`requests:${today}`, count + 1, { expirationTtl: 86400 });
    
    // Process request
    return handleRequest(request);
  }
};
```

### D1 Budget Control

```javascript
export default {
  async fetch(request, env, ctx) {
    // Track Row Reads
    const reads = await trackRowReads(env.DB, query);
    
    const today = new Date().toISOString().split('T')[0];
    const totalReads = await env.USAGE_KV.get(`d1_reads:${today}`) || 0;
    
    if (totalReads + reads > 4000000) { // 80% of 5M free tier
      return new Response('Daily read limit exceeded', { status: 429 });
    }
    
    await env.USAGE_KV.put(
      `d1_reads:${today}`, 
      totalReads + reads, 
      { expirationTtl: 86400 }
    );
    
    return handleRequest(request);
  }
};
```

### KV Budget Control

```javascript
export default {
  async fetch(request, env, ctx) {
    const today = new Date().toISOString().split('T')[0];
    const reads = await env.USAGE_KV.get(`kv_reads:${today}`) || 0;
    
    if (reads > 80000) { // 80% of 100K free tier
      // Use cached response instead
      return getCachedResponse(request);
    }
    
    await env.USAGE_KV.put(`kv_reads:${today}`, reads + 1, { expirationTtl: 86400 });
    
    return handleRequest(request);
  }
};
```

## Implementation Steps

1. Create KV namespace for usage tracking
2. Add budget check middleware
3. Set appropriate thresholds (80% recommended)
4. Implement fallback behavior (429 or cached responses)
5. Monitor via dashboard

## Best Practices

1. Track usage per day
2. Set alerts before hitting limits
3. Implement graceful degradation
4. Use caching to reduce operations
5. Monitor via external dashboard
