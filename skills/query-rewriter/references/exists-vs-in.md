# Case: EXISTS vs IN Optimization

## Problem

Using IN with large subqueries when EXISTS would be more efficient.

## Identifying the Issue

```sql
-- Bad: IN with large subquery
SELECT * FROM users 
WHERE id IN (
  SELECT user_id FROM orders WHERE total > 100
);

-- The subquery may return millions of rows
```

## Solution

### Use EXISTS

```sql
-- Good: EXISTS stops at first match
SELECT * FROM users u
WHERE EXISTS (
  SELECT 1 FROM orders o 
  WHERE o.user_id = u.id AND o.total > 100
);
```

### Use JOIN

```sql
-- Alternative: JOIN with DISTINCT
SELECT DISTINCT u.*
FROM users u
JOIN orders o ON o.user_id = u.id
WHERE o.total > 100;
```

## When to Use Which

| Scenario | Best Choice | Reason |
|----------|-------------|--------|
| Large outer, small inner | IN | Inner query runs once |
| Small outer, large inner | EXISTS | Stops early per row |
| Need NULL handling | IN | Handles NULLs correctly |
| Correlated check | EXISTS | Natural fit |

## Benchmark

| Metric | IN | EXISTS | Improvement |
|--------|-----|--------|-------------|
| Query time | 500ms | 50ms | 90% faster |
| Rows processed | 1M | 10K | 99% reduction |
| Memory usage | High | Low | 90% reduction |

## Implementation Notes

### PostgreSQL

```sql
-- EXISTS is generally preferred
-- Optimizer can often convert IN to EXISTS automatically
```

### SQLite/D1

```sql
-- EXISTS is explicitly better
-- No automatic conversion
```

### Edge Cases

```sql
-- IN handles NULLs correctly
SELECT * FROM users WHERE id IN (1, 2, NULL);
-- Returns rows with id 1 and 2

-- EXISTS with NULL
SELECT * FROM users u WHERE EXISTS (
  SELECT 1 FROM orders WHERE user_id = u.id AND status = NULL
);
-- May not work as expected, use IS NULL instead
```

## Best Practices

1. Use EXISTS for existence checks
2. Use IN for small, fixed lists
3. Use JOIN when you need data from both tables
4. Always check query execution plan
5. Test with realistic data volumes
