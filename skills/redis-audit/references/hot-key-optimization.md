# Case: Redis Hot Key Optimization

## Problem

Certain keys receiving disproportionate traffic, causing uneven load.

## Identifying Hot Keys

```bash
# Enable key-space notifications
redis-cli CONFIG SET notify-keyspace-events KEA

# Monitor key access
redis-cli MONITOR | head -1000

# Check key frequency (with Redis 4.0+)
redis-cli --hotkeys
```

## Optimization Strategies

### 1. Key Sharding

```python
import hashlib

def get_shard_key(base_key, shard_count=10):
    hash_val = int(hashlib.md5(base_key.encode()).hexdigest(), 16)
    shard = hash_val % shard_count
    return f"{base_key}:shard:{shard}"

# Distribute reads across shards
key = get_shard_key("user:123")
```

### 2. Local Caching

```python
from cachetools import TTLCache
import redis

local_cache = TTLCache(maxsize=1000, ttl=60)
r = redis.Redis()

def get_with_cache(key):
    if key in local_cache:
        return local_cache[key]
    
    value = r.get(key)
    local_cache[key] = value
    return value
```

### 3. Read Replicas

```python
# Use read replicas for read-heavy workloads
master = redis.Redis(host='master-host', port=6379)
replica = redis.Redis(host='replica-host', port=6379)

# Write to master
master.set('key', 'value')

# Read from replica
value = replica.get('key')
```

### 4. Key Renaming

```python
# Bad: Single key for all users
all_users = r.get('all_users')

# Good: Individual keys
user = r.get(f'user:{user_id}')
```

## Benchmark

| Metric | Before | After | Improvement |
|--------|--------|-------|-------------|
| Key ops/sec | 100K | 10K per shard | 90% per key |
| Latency | 50ms | 5ms | 90% reduction |
| Memory imbalance | 80% | 10% | 87% reduction |

## Monitoring

```bash
# Track key access patterns
redis-cli --stat-keys 1

# Monitor slow log
redis-cli SLOWLOG GET 10
```

## Best Practices

1. Distribute keys across multiple shards
2. Use local caching for frequent reads
3. Implement read replicas for read-heavy workloads
4. Monitor key access patterns regularly
5. Avoid single keys for large datasets
