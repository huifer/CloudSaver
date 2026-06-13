# Redis

In-memory data store for caching, sessions, and real-time applications.

## Capabilities

| Integration | Available | Notes |
|-------------|-----------|-------|
| CLI | ✓ | `redis-cli` |
| SDK | ✓ | Official clients for most languages |
| Cloud | ✓ | Redis Cloud, Upstash, etc. |

## Authentication

- **Type**: Password / ACL
- **Command**: `AUTH <password>` or `AUTH <username> <password>`
- **TLS**: Use `rediss://` for TLS connections

## Common Agent Operations

### Memory Analysis

```bash
# Get memory info
redis-cli INFO memory

# Check memory usage per key
redis-cli MEMORY USAGE <key>

# Find large keys
redis-cli --bigkeys
```

### Key Analysis

```bash
# Get key count
redis-cli DBSIZE

# List keys (use with caution in production)
redis-cli KEYS *

# Check key TTL
redis-cli TTL <key>

# Check key type
redis-cli TYPE <key>
```

### Performance Monitoring

```bash
# Get slow queries
redis-cli SLOWLOG GET 10

# Monitor commands in real-time
redis-cli MONITOR

# Get client list
redis-cli CLIENT LIST
```

### Command Statistics

```bash
# Get command stats
redis-cli INFO commandstats

# Get hit rate
redis-cli INFO stats | grep keyspace
```

## Configuration

```bash
# Get max memory
redis-cli CONFIG GET maxmemory

# Get eviction policy
redis-cli CONFIG GET maxmemory-policy

# Set max memory
redis-cli CONFIG SET maxmemory 256mb
```

## Environment Variables

```bash
REDIS_URL=redis://:<password>@<host>:<port>
REDIS_HOST=<host>
REDIS_PORT=<port>
REDIS_PASSWORD=<password>
```

## Cost Optimization Tips

1. **Set TTLs**: Always set expiration for cache data
2. **Use Hashes**: More memory-efficient than individual keys
3. **Compress Values**: Compress large values before storing
4. **Monitor Memory**: Track `used_memory` and `mem_fragmentation_ratio`
5. **Use Pipelines**: Batch operations to reduce round trips

## Related Skills

- `redis-audit`: Comprehensive Redis audit
- `cost-monitor`: Usage monitoring
