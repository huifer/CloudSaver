# Case: Composite Index Optimization

## Problem

Queries using multiple columns in WHERE clause without proper composite index.

## Identifying Need

```sql
-- Query pattern
SELECT * FROM orders 
WHERE user_id = 123 AND status = 'completed' 
ORDER BY created_at DESC;

-- Current indexes
CREATE INDEX idx_orders_user_id ON orders(user_id);
CREATE INDEX idx_orders_status ON orders(status);
```

## Solution

### Create Composite Index

```sql
-- Optimal order: equality first, then range/sort
CREATE INDEX idx_orders_user_status_date 
ON orders(user_id, status, created_at DESC);
```

### Index Column Order Rules

| Position | Column Type | Example |
|----------|-------------|---------|
| 1 | Equality (=) | user_id = ? |
| 2 | Equality (=) | status = ? |
| 3 | Range/Sort | created_at DESC |

### Verify with EXPLAIN

```sql
EXPLAIN ANALYZE 
SELECT * FROM orders 
WHERE user_id = 123 AND status = 'completed' 
ORDER BY created_at DESC;
```

## Benchmark

| Metric | Before | After | Improvement |
|--------|--------|-------|-------------|
| Sequential scans | 100K | 0 | 100% |
| Query time | 500ms | 5ms | 99% |
| Rows scanned | 100K | 50 | 99.95% |

## Trade-offs

**Pros:**
- Single index covers entire query
- Eliminates sorting overhead
- Reduces I/O significantly

**Cons:**
- Larger index size
- Slower writes
- Only benefits specific query patterns

## When to Use

- Query pattern is frequent and predictable
- Columns always used together
- Read/write ratio > 10:1
