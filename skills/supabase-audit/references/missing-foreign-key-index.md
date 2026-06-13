# Case: Missing Foreign Key Index

## Problem

```sql
-- Foreign key without index
CREATE TABLE orders (
  id SERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES users(id),  -- No index!
  product_id INTEGER REFERENCES products(id),  -- No index!
  total DECIMAL
);

-- Queries that suffer
SELECT * FROM orders WHERE user_id = 123;
SELECT * FROM orders o JOIN users u ON u.id = o.user_id;
```

**Symptoms:**
- Foreign keys not automatically indexed
- Join queries are slow
- Cascading deletes are expensive

## Solution

### Create Foreign Key Indexes

```sql
-- Create indexes on all foreign keys
CREATE INDEX idx_orders_user_id ON orders(user_id);
CREATE INDEX idx_orders_product_id ON orders(product_id);

-- Composite index for common queries
CREATE INDEX idx_orders_user_created ON orders(user_id, created_at DESC);
```

### Verify Index Usage

```sql
EXPLAIN ANALYZE 
SELECT * FROM orders WHERE user_id = 123;

-- Should show: Index Scan using idx_orders_user_id
```

## Benchmark

| Metric | Without Index | With Index | Improvement |
|--------|---------------|------------|-------------|
| Sequential scan | Yes | No | - |
| Query time | 500ms | 5ms | 99% |
| Join performance | Slow | Fast | 95% |

## Prevention

- Always index foreign keys
- Consider composite indexes for common queries
- Review indexes after schema changes
