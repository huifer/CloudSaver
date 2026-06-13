# Case: Connection Pooling in Supabase

## Problem

Too many direct connections exhaust database resources and hit connection limits.

**Symptoms:**
- "Too many connections" errors
- High memory usage
- Slow query response times

## Supabase Connection Limits

| Plan | Max Connections | Recommended |
|------|-----------------|-------------|
| Free | 60 | 20-30 |
| Pro | 120 | 40-60 |
| Team | 200 | 80-100 |

## Solution: Supabase Connection Pooler

### Using Transaction Mode (Recommended)

```javascript
// Direct connection (limited)
const supabase = createClient(url, key);

// Pooled connection (recommended)
const supabase = createClient(url, key, {
  db: {
    host: 'aws-0-us-east-1.pooler.supabase.com',
    port: 6543,
  }
});
```

### Configuration

```env
# .env
SUPABASE_URL=https://xxx.supabase.co
SUPABASE_ANON_KEY=xxx
DATABASE_URL=postgresql://xxx:xxx@aws-0-us-east-1.pooler.supabase.com:6543/postgres
```

## Monitoring Connections

```sql
-- Current connections
SELECT count(*) FROM pg_stat_activity;

-- Connections by state
SELECT state, count(*) 
FROM pg_stat_activity 
GROUP BY state;

-- Long-running connections
SELECT pid, state, query_start, query
FROM pg_stat_activity
WHERE state = 'active' 
AND query_start < now() - interval '5 minutes';
```

## Benchmark

| Metric | Without Pooling | With Pooling | Improvement |
|--------|-----------------|--------------|-------------|
| Max connections | 60 | 200+ | 233%+ |
| Connection time | 50ms | 5ms | 90% |
| Memory usage | High | Low | 60% reduction |

## Best Practices

1. Use connection pooling for all production apps
2. Set appropriate pool size (2-4 per server instance)
3. Close connections when not in use
4. Monitor connection usage regularly
5. Use transaction mode for serverless/edge functions
