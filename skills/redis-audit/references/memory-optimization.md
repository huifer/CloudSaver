# Case: Redis Memory Optimization

## Problem

Redis memory usage exceeding limits or causing OOM errors.

## Identifying Memory Issues

```bash
# Check memory usage
redis-cli INFO memory

# Find large keys
redis-cli --bigkeys

# Analyze memory per key
redis-cli MEMORY USAGE <key>
```

## Optimization Strategies

### 1. Set TTLs

```bash
# Set expiration
redis-cli EXPIRE key 3600  # 1 hour

# Check TTL
redis-cli TTL key
```

### 2. Use Efficient Data Structures

```bash
# Bad: Many individual keys
SET user:1:name "John"
SET user:1:email "john@example.com"

# Good: Use hash
HSET user:1 name "John" email "john@example.com"
```

### 3. Compress Values

```python
import json
import zlib

# Store compressed
data = json.dumps(large_object)
compressed = zlib.compress(data.encode())
redis.set('key', compressed)

# Retrieve decompressed
compressed = redis.get('key')
data = zlib.decompress(compressed).decode()
result = json.loads(data)
```

### 4. Use Memory-Efficient Encoding

```bash
# Check encoding
redis-cli OBJECT ENCODING key

# Optimize small hashes
redis-cli CONFIG SET hash-max-ziplist-entries 128
redis-cli CONFIG SET hash-max-ziplist-value 64
```

## Benchmark

| Metric | Before | After | Improvement |
|--------|--------|-------|-------------|
| Memory usage | 1GB | 300MB | 70% reduction |
| Key count | 1M | 200K | 80% reduction |
| Hit rate | 60% | 95% | 58% improvement |

## Monitoring

```bash
# Continuous monitoring
redis-cli --stat

# Memory fragmentation
redis-cli INFO memory | grep mem_fragmentation_ratio
```

## Best Practices

1. Always set TTLs for cache data
2. Use hashes for object storage
3. Compress large values
4. Monitor memory fragmentation
5. Use appropriate eviction policies
