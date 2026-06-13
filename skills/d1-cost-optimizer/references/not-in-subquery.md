# Case: NOT IN with Subquery

## Problem

```sql
SELECT * FROM users WHERE id NOT IN (SELECT user_id FROM banned_users);
SELECT * FROM products WHERE id NOT IN (SELECT product_id FROM out_of_stock);
```

**Symptoms:**
- NOT IN with NULL values returns empty result
- Subquery result set too large
- D1 Row Reads multiplied

## Root Cause

NOT IN with NULLs is problematic; large subquery is inefficient.

## Solution

### Use NOT EXISTS

```sql
-- Bad: NOT IN with subquery
SELECT * FROM users WHERE id NOT IN (SELECT user_id FROM banned_users);

-- Good: NOT EXISTS
SELECT * FROM users u
WHERE NOT EXISTS (
  SELECT 1 FROM banned_users b WHERE b.user_id = u.id
);
```

### Use LEFT JOIN with NULL

```sql
-- Good: LEFT JOIN
SELECT u.*
FROM users u
LEFT JOIN banned_users b ON b.user_id = u.id
WHERE b.user_id IS NULL;
```

### Handle NULLs

```sql
-- If NOT IN is necessary, filter NULLs
SELECT * FROM users 
WHERE id NOT IN (
  SELECT user_id FROM banned_users WHERE user_id IS NOT NULL
);
```

## Benchmark

| Metric | NOT IN | NOT EXISTS | Improvement |
|--------|--------|------------|-------------|
| NULL handling | Broken | Correct | - |
| Row Reads | 100,000 | 100 | 99.9% |
| Query time | 200ms | 20ms | 90% |

## Prevention

- Prefer NOT EXISTS over NOT IN
- Always filter NULLs in NOT IN subqueries
- Use LEFT JOIN with NULL check
