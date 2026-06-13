# Case: Covering Index Optimization

## Problem

Queries that need to access the table even after using an index.

## Identifying Need

```sql
-- Query pattern
SELECT user_id, email, created_at 
FROM users 
WHERE status = 'active';

-- Current index
CREATE INDEX idx_users_status ON users(status);
-- Database must lookup each row to get other columns
```

## Solution

### Create Covering Index

```sql
CREATE INDEX idx_users_covering 
ON users(status) 
INCLUDE (user_id, email, created_at);
```

### Verify Index-Only Scan

```sql
EXPLAIN ANALYZE 
SELECT user_id, email, created_at 
FROM users 
WHERE status = 'active';
```

Expected output:
```
Index Only Scan using idx_users_covering on users
```

## Benchmark

| Metric | Regular Index | Covering Index | Improvement |
|--------|---------------|----------------|-------------|
| Table lookups | 10K | 0 | 100% reduction |
| I/O operations | 20K | 10K | 50% reduction |
| Query time | 50ms | 10ms | 80% faster |

## Trade-offs

**Pros:**
- Eliminates table lookups
- Reduces I/O significantly
- Faster query execution

**Cons:**
- Larger index size
- Slower writes
- More storage required

## When to Use

- Query returns few columns
- Columns frequently accessed together
- Read-heavy workload
- I/O is bottleneck
