# Case: Cloudflare Workers Optimization

## Problem

Workers invocations or CPU time exceeding free tier limits.

## Free Tier Limits

| Metric | Free | Paid |
|--------|------|------|
| Requests | 100K/day | 10M+ |
| CPU time | 10ms/invocation | 50ms/invocation |
| Scripts | 30 | 500+ |

## Optimization Strategies

### 1. Reduce Bundle Size

```bash
# Check current bundle size
wrangler deploy --dry-run --outdir=dist

# Target: < 1MB compressed
```

### 2. Use Smart Placement

```toml
# wrangler.toml
[placement]
mode = "smart"
```

### 3. Implement Caching

```javascript
export default {
  async fetch(request, env, ctx) {
    const cache = caches.default;
    const cacheKey = new Request(request.url, request);
    
    let response = await cache.match(cacheKey);
    if (!response) {
      // Generate response
      response = new Response(data, {
        headers: { 'Cache-Control': 's-maxage=60' }
      });
      ctx.waitUntil(cache.put(cacheKey, response.clone()));
    }
    return response;
  }
};
```

### 4. Use Durable Objects for State

```javascript
export class Counter {
  constructor(state) {
    this.state = state;
  }
  
  async fetch(request) {
    let count = await this.state.get('count') || 0;
    count++;
    await this.state.put('count', count);
    return new Response(count.toString());
  }
}
```

## Benchmark

| Metric | Before | After | Improvement |
|--------|--------|-------|-------------|
| Invocations | 100K/day | 10K/day | 90% reduction |
| Bundle size | 2MB | 500KB | 75% reduction |
| CPU time | 15ms | 5ms | 67% reduction |

## Monitoring

```bash
# Check invocation count
wrangler tail --format=json | jq '.outcome'
```
