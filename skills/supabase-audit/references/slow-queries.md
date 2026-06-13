# Case: Identifying Slow Queries in Supabase

## Problem

Queries consuming high CPU time or causing slow response times.

## Solution

### Using pg_stat_statements

```sql
-- Enable extension (run once)
CREATE EXTENSION IF NOT EXISTS pg_stat_statements;

-- Find slow queries
SELECT 
  query,
  calls,
  total_exec_time as total_time,
  mean_exec_time as mean_time,
  rows,
  100.0 * shared_blks_hit / nullif(shared_blks_hit + shared_blks_read, 0) AS hit_percent
FROM pg_stat_statements 
ORDER BY total_exec_time DESC 
LIMIT 20;
```

### Using pg_stat_activity

```sql
-- Find currently running slow queries
SELECT 
  pid,
  now() - pg_stat_activity.query_start AS duration,
  query,
  state
FROM pg_stat_activity
WHERE (now() - pg_stat_activity.query_start) > interval '5 minutes';
```

## Common Patterns

| Pattern | Problem | Solution |
|---------|---------|----------|
| `SELECT *` | Fetches unnecessary data | Select specific columns |
| Missing WHERE | Scans full table | Add filters |
| N+1 queries | Too many round trips | Use JOIN or batch |
| No pagination | Large result sets | Add LIMIT/OFFSET |

## Optimization

See `cases/index-optimization.md` for indexing strategies.
See `cases/query-rewriting.md` for query optimization patterns.
