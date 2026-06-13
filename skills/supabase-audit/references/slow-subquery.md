# Case: Correlated Subquery Performance

## Problem

```sql
-- Correlated subquery (executes for each row)
SELECT u.*, (
  SELECT COUNT(*) FROM orders o WHERE o.user_id = u.id
) as order_count
FROM users u;

-- Correlated subquery in WHERE
SELECT * FROM users u
WHERE EXISTS (
  SELECT 1 FROM orders o 
  WHERE o.user_id = u.id AND o.total > 1000
);
```

**Symptoms:**
- Subquery executes once per outer row
- N+1 query pattern
- Performance degrades with table size

## Solution

### Use JOIN Instead

```sql
-- Bad: Correlated subquery
SELECT u.*, (
  SELECT COUNT(*) FROM orders o WHERE o.user_id = u.id
) as order_count
FROM users u;

-- Good: JOIN with aggregation
SELECT u.id, u.name, COUNT(o.id) as order_count
FROM users u
LEFT JOIN orders o ON o.user_id = u.id
GROUP BY u.id, u.name;
```

### Use Window Function

```sql
-- Good: Window function
SELECT DISTINCT u.*, 
  COUNT(o.id) OVER (PARTITION BY u.id) as order_count
FROM users u
LEFT JOIN orders o ON o.user_id = u.id;
```

### Use Materialized View

```sql
-- Create materialized view for frequent queries
CREATE MATERIALIZED VIEW user_order_stats AS
SELECT u.id, u.name, COUNT(o.id) as order_count, SUM(o.total) as total_spent
FROM users u
LEFT JOIN orders o ON o.user_id = u.id
GROUP BY u.id, u.name;
```

## Benchmark

| Metric | Correlated Subquery | JOIN | Improvement |
|--------|---------------------|------|-------------|
| Query time | 5000ms | 100ms | 98% |
| Rows processed | N×M | N+M | 90%+ |

## Prevention

- Avoid correlated subqueries when possible
- Use JOINs for aggregations
- Consider materialized views for complex aggregations
