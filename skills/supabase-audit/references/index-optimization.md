# Case: Index Optimization for Supabase (PostgreSQL)

## Problem

Missing or inefficient indexes causing slow queries and high CPU usage.

## Identifying Missing Indexes

```sql
-- Find tables with sequential scans
SELECT 
  relname as table_name,
  seq_scan,
  seq_tup_read,
  idx_scan,
  idx_tup_fetch
FROM pg_stat_user_tables
WHERE seq_scan > 0
ORDER BY seq_tup_read DESC;
```

## Creating Effective Indexes

### Single Column Index
```sql
CREATE INDEX idx_users_email ON users(email);
```

### Composite Index
```sql
CREATE INDEX idx_orders_user_date ON orders(user_id, created_at DESC);
```

### Partial Index
```sql
CREATE INDEX idx_active_users ON users(email) WHERE status = 'active';
```

### Covering Index
```sql
CREATE INDEX idx_orders_covering ON orders(user_id, created_at) INCLUDE (total, status);
```

## Redundant Index Detection

```sql
SELECT 
  a.indexrelid::regclass as index_name,
  a.indrelid::regclass as table_name,
  a.indkey as index_columns
FROM pg_index a
JOIN pg_index b ON a.indrelid = b.indrelid 
  AND a.indkey = b.indkey 
  AND a.indexrelid != b.indexrelid;
```

## Benchmark

| Scenario | Before | After | Improvement |
|----------|--------|-------|-------------|
| Sequential scan | 500ms | 5ms | 99% |
| No index on JOIN | 200ms | 2ms | 99% |
| Missing composite | 300ms | 10ms | 96.7% |

## Trade-offs

**Pros:**
- Faster reads
- Reduced CPU usage

**Cons:**
- Slower writes (index maintenance)
- Increased storage
- Write amplification

**Rule of thumb:** Index columns used in WHERE, JOIN, ORDER BY, and GROUP BY.
