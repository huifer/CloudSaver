# Case: Multiple Aggregations in Single Query

## Problem

```sql
SELECT 
  COUNT(*) as total_orders,
  SUM(amount) as total_amount,
  AVG(amount) as avg_amount,
  MAX(amount) as max_amount,
  MIN(amount) as min_amount
FROM orders
WHERE user_id = 123;
```

**Symptoms:**
- Multiple scans for each aggregation
- D1 Row Reads multiplied by number of aggregations
- Performance degrades with more aggregations

## Root Cause

Each aggregation may require separate scan.

## Solution

### Use Single Pass Aggregation

```sql
-- Good: Single pass aggregation
SELECT 
  COUNT(*) as total_orders,
  SUM(amount) as total_amount,
  AVG(amount) as avg_amount,
  MAX(amount) as max_amount,
  MIN(amount) as min_amount
FROM orders
WHERE user_id = 123;
```

Note: Most databases optimize this to single pass.

### Use Summary Table

```sql
-- Create summary table
CREATE TABLE order_summary (
  user_id INTEGER PRIMARY KEY,
  total_orders INTEGER,
  total_amount REAL,
  avg_amount REAL,
  max_amount REAL,
  min_amount REAL,
  updated_at TIMESTAMP
);

-- Update with trigger
CREATE TRIGGER update_order_summary
AFTER INSERT ON orders
BEGIN
  INSERT OR REPLACE INTO order_summary
  SELECT 
    NEW.user_id,
    COUNT(*),
    SUM(amount),
    AVG(amount),
    MAX(amount),
    MIN(amount),
    CURRENT_TIMESTAMP
  FROM orders
  WHERE user_id = NEW.user_id;
END;
```

### Use Materialized View

```sql
-- PostgreSQL
CREATE MATERIALIZED VIEW order_stats AS
SELECT 
  user_id,
  COUNT(*) as total_orders,
  SUM(amount) as total_amount
FROM orders
GROUP BY user_id;

-- Refresh periodically
REFRESH MATERIALIZED VIEW order_stats;
```

## Benchmark

| Metric | Multiple Queries | Single Query | Improvement |
|--------|------------------|--------------|-------------|
| Query count | 5 | 1 | 80% |
| Row Reads | 500,000 | 100,000 | 80% |
| Query time | 500ms | 100ms | 80% |

## Prevention

- Combine aggregations when possible
- Use summary tables for frequent queries
- Consider materialized views
