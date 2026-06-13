# Case: Full Table Scan Without WHERE

## Problem

```sql
SELECT * FROM users;
SELECT COUNT(*) FROM orders;
SELECT DISTINCT category FROM products;
```

**Symptoms:**
- Every query reads all rows
- No filtering conditions
- D1 Row Reads = total table size

## Root Cause

Missing or ineffective WHERE clause forces full table scan.

## Solution

### Add Meaningful Filters

```sql
-- Bad: Reads all rows
SELECT * FROM users;

-- Good: Add relevant filter
SELECT * FROM users WHERE created_at > datetime('now', '-30 days');
```

### Use Index for COUNT

```sql
-- Bad: Scans all rows
SELECT COUNT(*) FROM orders;

-- Good: Use covering index
CREATE INDEX idx_orders_id ON orders(id);
SELECT COUNT(*) FROM orders;  -- Now uses index
```

### Optimize DISTINCT

```sql
-- Bad: Scans all rows
SELECT DISTINCT category FROM products;

-- Good: Use index
CREATE INDEX idx_products_category ON products(category);
SELECT DISTINCT category FROM products;  -- Uses index scan
```

## Benchmark

| Metric | Before | After | Improvement |
|--------|--------|-------|-------------|
| Row Reads | 100,000 | 1,000 | 99% |

## Prevention

- Always add WHERE clause when possible
- Create indexes for frequently queried columns
- Use LIMIT for exploratory queries
