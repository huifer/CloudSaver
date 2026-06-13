# Case: Unused Index Detection and Removal

## Problem

Indexes that are never used but consume storage and slow down writes.

## Identifying Unused Indexes

### PostgreSQL (Supabase)

```sql
SELECT 
  indexrelid::regclass as index_name,
  relname as table_name,
  idx_scan as times_used,
  pg_size_pretty(pg_relation_size(indexrelid)) as index_size
FROM pg_stat_user_indexes
WHERE idx_scan = 0
AND indexrelid::regclass::text NOT LIKE '%_pkey'
ORDER BY pg_relation_size(indexrelid) DESC;
```

### SQLite/D1

```sql
-- List all indexes
SELECT name, sql FROM sqlite_master 
WHERE type='index' AND sql IS NOT NULL;

-- Check if index is used in queries
EXPLAIN QUERY PLAN <your_query>;
```

## Solution

### Remove Unused Indexes

```sql
-- PostgreSQL
DROP INDEX CONCURRENTLY idx_unused_index;

-- SQLite/D1
DROP INDEX idx_unused_index;
```

### Verify No Impact

```sql
-- Check query plans still use expected indexes
EXPLAIN ANALYZE <critical_queries>;
```

## Benchmark

| Metric | Before | After | Improvement |
|--------|--------|-------|-------------|
| Write speed | 100ms | 70ms | 30% faster |
| Storage | 500MB | 400MB | 20% reduction |
| Index maintenance | High | Low | Reduced overhead |

## Trade-offs

**Pros:**
- Faster writes
- Less storage
- Reduced maintenance overhead

**Cons:**
- Risk of removing needed index
- Requires careful analysis

## When to Use

- Index has 0 scans over significant period
- Index is not used by any critical queries
- Write performance is important
- Storage is constrained

## Safety Checklist

1. Monitor index usage for 7+ days
2. Check all application queries
3. Test in staging environment first
4. Have rollback plan ready
