# Case: Redis Connection Optimization

## Problem

Too many connections exhausting Redis resources.

## Identifying Connection Issues

```bash
# Check current connections
redis-cli INFO clients

# List connected clients
redis-cli CLIENT LIST

# Check max connections
redis-cli CONFIG GET maxclients
```

## Optimization Strategies

### 1. Use Connection Pooling

```python
# Python example with redis-py
import redis

# Create pool
pool = redis.ConnectionPool(
    host='localhost',
    port=6379,
    max_connections=20,
    decode_responses=True
)

# Reuse connections
r = redis.Redis(connection_pool=pool)
```

### 2. Implement Connection Timeout

```python
r = redis.Redis(
    host='localhost',
    port=6379,
    socket_timeout=5,
    socket_connect_timeout=5,
    retry_on_timeout=True
)
```

### 3. Use Pipeline for Batch Operations

```python
# Bad: Multiple round trips
for key in keys:
    r.get(key)

# Good: Single pipeline
pipe = r.pipeline()
for key in keys:
    pipe.get(key)
results = pipe.execute()
```

### 4. Close Idle Connections

```bash
# Kill idle connections
redis-cli CLIENT KILL IDLE 300

# Set timeout
redis-cli CONFIG SET timeout 300
```

## Benchmark

| Metric | Before | After | Improvement |
|--------|--------|-------|-------------|
| Connections | 500 | 50 | 90% reduction |
| Latency | 10ms | 2ms | 80% reduction |
| Memory per conn | 10MB | 1MB | 90% reduction |

## Monitoring

```bash
# Watch connections in real-time
watch -n 1 'redis-cli INFO clients | grep connected_clients'
```

## Best Practices

1. Use connection pooling in all applications
2. Set appropriate timeouts
3. Use pipelines for batch operations
4. Monitor connection count regularly
5. Close connections when not in use
