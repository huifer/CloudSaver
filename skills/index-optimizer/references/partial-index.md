# Case: Partial Index Optimization

## Problem

Indexing large tables where only a subset of rows is frequently queried.

## Identifying Need

```sql
-- Query pattern
SELECT * FROM users 
WHERE status = 'active' AND email LIKE '%@company.com';

-- Current index
CREATE INDEX idx_users_email ON users(email);
-- Indexes all 1M users, but only 10K are active
```

## Solution

### Create Partial Index

```sql
CREATE INDEX idx_active_company_users 
ON users(email) 
WHERE status = 'active' AND email LIKE '%@company.com';
```

### Use Cases

| Scenario | Partial Index Condition |
|----------|------------------------|
| Active users only | `WHERE status = 'active'` |
| Recent orders | `WHERE created_at > NOW() - INTERVAL '30 days'` |
| Non-null values | `WHERE email IS NOT NULL` |
| Specific category | `WHERE category = 'premium'` |

### Verify

```sql
EXPLAIN ANALYZE 
SELECT * FROM users 
WHERE status = 'active' AND email LIKE '%@company.com';
```

## Benchmark

| Metric | Full Index | Partial Index | Improvement |
|--------|------------|---------------|-------------|
| Index size | 50MB | 5MB | 90% reduction |
| Insert speed | 100ms | 20ms | 80% faster |
| Query time | 10ms | 5ms | 50% faster |

## Trade-offs

**Pros:**
- Smaller index size
- Faster writes
- Better cache efficiency

**Cons:**
- Only helps specific queries
- Requires careful condition design
- May not be supported in all databases

## When to Use

- Query filters on specific subset
- Large table with skewed data distribution
- Write-heavy workload with read-specific patterns
