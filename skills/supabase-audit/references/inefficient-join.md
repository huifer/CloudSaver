# Case: Inefficient JOIN Patterns

## Problem

```sql
-- Cartesian product (missing join condition)
SELECT * FROM users, orders;

-- Join without index
SELECT * FROM users u
JOIN orders o ON o.user_id = u.id
WHERE u.status = 'active';

-- Multiple joins without indexes
SELECT * FROM users u
JOIN orders o ON o.user_id = u.id
JOIN products p ON p.id = o.product_id
JOIN categories c ON c.id = p.category_id;
```

**Symptoms:**
- Cartesian product creates N×M rows
- Joins without indexes are slow
- Multiple joins compound the problem

## Solution

### Add Join Indexes

```sql
-- Index on join columns
CREATE INDEX idx_orders_user_id ON orders(user_id);
CREATE INDEX idx_products_id ON products(id);
CREATE INDEX idx_categories_id ON categories(id);
```

### Use Explicit JOIN Syntax

```sql
-- Bad: Implicit join
SELECT * FROM users, orders WHERE users.id = orders.user_id;

-- Good: Explicit join
SELECT * FROM users u
JOIN orders o ON o.user_id = u.id;
```

### Limit Join Results

```sql
-- Add filters before join
SELECT * FROM users u
JOIN orders o ON o.user_id = u.id
WHERE u.status = 'active'
AND o.created_at > NOW() - INTERVAL '30 days';
```

## Benchmark

| Metric | Without Index | With Index | Improvement |
|--------|---------------|------------|-------------|
| Query time | 5000ms | 50ms | 99% |
| Rows processed | 10,000,000 | 1,000 | 99.99% |

## Prevention

- Always create indexes on join columns
- Use explicit JOIN syntax
- Filter before joining when possible
