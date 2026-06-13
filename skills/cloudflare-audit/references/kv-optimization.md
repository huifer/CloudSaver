# Case: Cloudflare KV Optimization

## Problem

KV operations or storage exceeding free tier limits.

## Free Tier Limits

| Metric | Free | Paid |
|--------|------|------|
| Reads | 100K/day | 10M+ |
| Writes | 1K/day | 1M+ |
| Storage | 1GB | 25GB+ |
| Keys | 1M | 25M+ |

## Optimization Strategies

### 1. Batch Operations

```javascript
// Bad: Multiple individual reads
const val1 = await env.KV.get('key1');
const val2 = await env.KV.get('key2');

// Good: Batch read (list operation)
const keys = await env.KV.list({ prefix: 'user:' });
const values = await Promise.all(
  keys.keys.map(key => env.KV.get(key.name))
);
```

### 2. Use Metadata for Filtering

```javascript
// Store with metadata
await env.KV.put('user:123', JSON.stringify(data), {
  metadata: { type: 'user', active: true }
});

// List with metadata filter
const keys = await env.KV.list({ prefix: 'user:' });
const activeUsers = keys.keys.filter(k => k.metadata.active);
```

### 3. Optimize TTL

```javascript
// Set appropriate TTL
await env.KV.put('cache:data', value, { expirationTtl: 300 }); // 5 minutes
```

### 4. Compress Large Values

```javascript
// Compress before storing
const compressed = await compress(data);
await env.KV.put('large-data', compressed);

// Decompress after reading
const compressed = await env.KV.get('large-data', 'arrayBuffer');
const data = await decompress(compressed);
```

## Benchmark

| Metric | Before | After | Improvement |
|--------|--------|-------|-------------|
| Daily reads | 100K | 20K | 80% reduction |
| Daily writes | 1K | 200 | 80% reduction |
| Storage | 1GB | 500MB | 50% reduction |

## Cost Comparison

| Operation | KV | D1 | Workers Cache |
|-----------|-----|-----|---------------|
| Read | $0.50/M | $0.75/M | Free |
| Write | $5.00/M | $1.00/M | Free |
| Storage | $0.50/GB | $0.75/GB | Free |

## Best Practices

1. Use KV for read-heavy, eventual consistency data
2. Keep values under 25MB
3. Use metadata for filtering
4. Set appropriate TTLs
5. Compress large values
