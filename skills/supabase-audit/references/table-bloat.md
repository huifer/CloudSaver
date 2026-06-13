# Case: Table Bloat in PostgreSQL

## Problem

Dead tuples accumulate and waste storage, degrading performance over time.

## Identifying Bloat

```sql
SELECT 
  schemaname,
  tablename,
  pg_size_pretty(pg_total_relation_size(schemaname || '.' || tablename)) as total_size,
  n_dead_tup,
  n_live_tup,
  round(n_dead_tup * 100.0 / nullif(n_live_tup + n_dead_tup, 0), 2) as dead_pct
FROM pg_stat_user_tables
WHERE n_dead_tup > 10000
ORDER BY n_dead_tup DESC;
```

## Solution

### Auto-Vacuum Configuration

```sql
ALTER TABLE <table_name> SET (
  autovacuum_vacuum_scale_factor = 0.1,
  autovacuum_analyze_scale_factor = 0.05
);
```

### Manual Vacuum

```sql
-- Standard vacuum (non-blocking)
VACUUM <table_name>;

-- Full vacuum (blocking, reclaims more space)
VACUUM FULL <table_name>;

-- Vacuum with statistics update
VACUUM ANALYZE <table_name>;
```

## Prevention

```sql
-- Enable autovacuum (default in Supabase)
ALTER TABLE <table_name> SET (autovacuum_enabled = true);
```

## Benchmark

| Metric | Before | After Vacuum | Improvement |
|--------|--------|--------------|-------------|
| Table size | 500MB | 300MB | 40% reduction |
| Query time | 100ms | 60ms | 40% faster |
| Dead tuples | 500,000 | 0 | 100% cleaned |

## Best Practices

1. Monitor dead tuple ratio regularly
2. Schedule VACUUM during low-traffic periods
3. Use VACUUM FULL only when necessary (blocks table)
4. Configure autovacuum thresholds based on update frequency
