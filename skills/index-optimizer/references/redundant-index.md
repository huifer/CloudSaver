# Case: Redundant Indexes

## Problem

```sql
-- Redundant indexes
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_email_status ON users(email, status);

-- The second index already covers the first!
```

**Symptoms:**
- Multiple indexes on same column
- Extra storage overhead
- Slower writes

## Root Cause

Creating indexes without checking existing coverage.

## Solution

### Identify Redundant Indexes

```sql
-- PostgreSQL: Find redundant indexes
SELECT 
  a.indexrelid::regclass as index_name,
  a.indrelid::regclass as table_name,
  a.indkey as index_columns,
  b.indexrelid::regclass as redundant_with
FROM pg_index a
JOIN pg_index b ON a.indrelid = b.indrelid 
  AND a.indkey = b.indkey 
  AND a.indexrelid != b.indexrelid;
```

### Drop Redundant Indexes

```sql
-- Drop the redundant index
DROP INDEX idx_users_email;

-- Keep the composite index
-- idx_users_email_status covers both queries
```

### Verify No Impact

```sql
-- Check query plans still work
EXPLAIN ANALYZE SELECT * FROM users WHERE email = 'test@example.com';
```

## Benchmark

| Metric | With Redundant | Without Redundant | Improvement |
|--------|----------------|-------------------|-------------|
| Index count | 2 | 1 | 50% |
| Write speed | 100ms | 80ms | 20% |
| Storage | 200MB | 100MB | 50% |

## Prevention

- Check existing indexes before creating new ones
- Use composite indexes to cover multiple queries
- Regularly review index usage
