# Case: Worker Cache for D1 Queries

## Problem

High-frequency queries consume D1 Row Reads even when data rarely changes.

```
10,000 requests/day × 20 Row Reads = 200,000 Row Reads/day
```

## Solution

Use Cloudflare's Cache API to cache query results at the edge.

### Implementation

```javascript
export default {
  async fetch(request, env, ctx) {
    const cacheUrl = new URL(request.url);
    const cacheKey = new Request(cacheUrl.toString(), request);
    const cache = caches.default;
    
    // Check cache first
    let response = await cache.match(cacheKey);
    
    if (!response) {
      // Cache miss - query D1
      const { results } = await env.DB.prepare(
        `SELECT * FROM campaigns ORDER BY created_at DESC LIMIT 20`
      ).all();
      
      response = new Response(JSON.stringify(results), {
        headers: {
          'Content-Type': 'application/json',
          'Cache-Control': 's-maxage=60' // Cache for 60 seconds
        }
      });
      
      // Store in cache
      ctx.waitUntil(cache.put(cacheKey, response.clone()));
    }
    
    return response;
  }
};
```

## Benchmark

| Metric | Without Cache | With Cache | Improvement |
|--------|---------------|------------|-------------|
| D1 Queries | 10,000/day | 1,440/day | 85.6% |
| Row Reads | 200,000/day | 28,800/day | 85.6% |
| Latency | 15ms | 1ms | 93.3% |

## Cache Strategy

| Data Type | TTL | Reason |
|-----------|-----|--------|
| Static lists | 300s | Rarely changes |
| User data | 60s | Moderate change frequency |
| Real-time data | 0s | No caching |

## Invalidation

```javascript
// Manual cache busting
async function invalidateCache(env, key) {
  await caches.default.delete(key);
}
```
