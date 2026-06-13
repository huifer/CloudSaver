# Case: Index Skip Scan Issue

## Problem

```sql
-- Composite index
CREATE INDEX idx_orders_status_user ON orders(status, user_id);

-- Query that cannot use index efficiently
SELECT * FROM orders WHERE user_id = 123;
-- Skips 'status' column, cannot use index
```

**Symptoms:**
- Composite index exists but not used
- Query filters on second column only
- Full table scan required

## Root Cause

Composite index requires leading column in query.

## Solution

### Create Appropriate Index

```sql
-- Create index for this query pattern
CREATE INDEX idx_orders_user_id ON orders(user_id);
```

### Rewrite Query to Use Index

```sql
-- If possible, include leading column
SELECT * FROM orders 
WHERE status = 'completed' AND user_id = 123;
```

### Use Multiple Indexes

```sql
-- Create separate indexes for different query patterns
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_orders_user ON orders(user_id);
```

## Benchmark

| Metric | Index Skip Scan | Proper Index | Improvement |
|--------|-----------------|--------------|-------------|
| Index used | No | Yes | - |
| Row Reads | 100,000 | 10 | 99.99% |
| Query time | 200ms | 5ms | 97.5% |

## Prevention

- Design indexes based on query patterns
- Leading column of composite index must be in WHERE
- Create separate indexes for different access patterns
