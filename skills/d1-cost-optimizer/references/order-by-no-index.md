# Case: ORDER BY Without Index

## Problem

```sql
SELECT * FROM users ORDER BY created_at DESC;
SELECT * FROM orders ORDER BY total DESC, created_at ASC;
SELECT * FROM products ORDER BY name;
```

**Symptoms:**
- Uses temporary B-tree for sorting
- Extra memory allocation
- D1 Row Reads includes sort overhead

## Root Cause

Sorting without index requires in-memory sort.

## Solution

### Create Sort Index

```sql
-- Single column sort
CREATE INDEX idx_users_created_at ON users(created_at DESC);

-- Multi-column sort
CREATE INDEX idx_orders_total_created ON orders(total DESC, created_at ASC);

-- Text sort
CREATE INDEX idx_products_name ON products(name);
```

### Use LIMIT with Sort

```sql
-- Without LIMIT: sorts all rows
SELECT * FROM users ORDER BY created_at DESC;

-- With LIMIT: can stop early
SELECT * FROM users ORDER BY created_at DESC LIMIT 20;
```

## Benchmark

| Metric | Without Index | With Index | Improvement |
|--------|---------------|------------|-------------|
| Sort operation | USE TEMP B-TREE | USING INDEX | - |
| Row Reads | 100,000 | 20 | 99.98% |
| Query time | 300ms | 5ms | 98.3% |

## Prevention

- Create indexes for frequently sorted columns
- Always use LIMIT with ORDER BY
- Consider composite indexes for multi-column sorts
