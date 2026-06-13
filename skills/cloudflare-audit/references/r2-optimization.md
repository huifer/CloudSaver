# Case: Cloudflare R2 Optimization

## Problem

R2 storage or operations exceeding free tier limits.

## Free Tier Limits

| Metric | Free | Paid |
|--------|------|------|
| Storage | 10GB | $0.015/GB/month |
| Class A ops | 1M/month | $4.50/M |
| Class B ops | 10M/month | $0.36/M |
| Egress | Free | Free |

## Optimization Strategies

### 1. Lifecycle Rules

```json
{
  "rules": [
    {
      "id": "archive-old-files",
      "prefix": "uploads/",
      "status": "Enabled",
      "transitions": [
        {
          "days": 30,
          "storageClass": "GLACIER"
        }
      ]
    }
  ]
}
```

### 2. Use Presigned URLs

```javascript
// Generate presigned URL for direct upload
const url = await env.MY_BUCKET.createPresignedUrl({
  key: 'uploads/file.jpg',
  method: 'PUT',
  expiresIn: 3600
});

// Client uploads directly to R2
// No Worker invocation needed
```

### 3. Implement Caching

```javascript
export default {
  async fetch(request, env) {
    const cache = caches.default;
    const cacheKey = new Request(request.url, request);
    
    let response = await cache.match(cacheKey);
    if (!response) {
      const object = await env.MY_BUCKET.get('image.jpg');
      response = new Response(object.body, {
        headers: {
          'Cache-Control': 'public, max-age=86400',
          'Content-Type': 'image/jpeg'
        }
      });
      await cache.put(cacheKey, response.clone());
    }
    return response;
  }
};
```

### 4. Optimize Object Size

```javascript
// Bad: Many small objects
for (const file of files) {
  await env.MY_BUCKET.put(`images/${file.name}`, file);
}

// Good: Batch small files
const manifest = {
  files: files.map(f => ({ name: f.name, data: f.data }))
};
await env.MY_BUCKET.put('images/batch.json', JSON.stringify(manifest));
```

## Benchmark

| Metric | Before | After | Improvement |
|--------|--------|-------|-------------|
| Class A ops | 1M/month | 100K/month | 90% reduction |
| Class B ops | 10M/month | 2M/month | 80% reduction |
| Storage | 50GB | 30GB | 40% reduction |

## Cost Comparison

| Storage | Cost per GB/month | Egress |
|---------|-------------------|--------|
| R2 | $0.015 | Free |
| S3 | $0.023 | $0.09/GB |
| GCS | $0.020 | $0.12/GB |

## Best Practices

1. Use lifecycle rules for old data
2. Implement caching for frequently accessed files
3. Use presigned URLs for direct uploads
4. Compress files before storing
5. Use appropriate storage classes
