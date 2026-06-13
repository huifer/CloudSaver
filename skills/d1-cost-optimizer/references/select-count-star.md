# Case: SELECT COUNT(*) Without Index

## Problem

```sql
SELECT COUNT(*) FROM users;
SELECT COUNT(*) FROM orders WHERE status = 'pending';
SELECT COUNT(DISTINCT user_id) FROM orders;
```

**Symptoms:**
- COUNT(*) scans all rows
- No index benefit for counting
- D1 Row Reads = entire table

## Root Cause

COUNT(*) requires scanning all rows unless covering index exists.

## Solution

### Use Covering Index

```sql
-- Create covering index for COUNT
CREATE INDEX idx_orders_status ON orders(status);

-- COUNT with index
SELECT COUNT(*) FROM orders WHERE status = 'pending';
```

### Use Approximate Count

```sql
-- PostgreSQL: Use pg_stat for approximate count
SELECT reltuples::bigint AS estimate
FROM pg_class
WHERE relname = 'users';
```

### Use Summary Table

```sql
-- Create counters table
CREATE TABLE counters (
  name TEXT PRIMARY KEY,
  value INTEGER DEFAULT 0
);

-- Initialize
INSERT INTO counters (name, value) VALUES ('total_users', 0);

-- Update with trigger
CREATE TRIGGER increment_user_count
AFTER INSERT ON users
BEGIN
  UPDATE counters SET value = value + 1 WHERE name = 'total_users';
END;

-- Fast count
SELECT value FROM counters WHERE name = 'total_users';
```

### Use EXISTS Instead of COUNT

```sql
-- Bad: Count then check
SELECT COUNT(*) FROM orders WHERE user_id = 123;
-- Then check if count > 0

-- Good: EXISTS
SELECT EXISTS(SELECT 1 FROM orders WHERE user_id = 123);
```

## Benchmark

| Metric | COUNT(*) | Summary Table | Improvement |
|--------|----------|---------------|-------------|
| Row Reads | 1,000,000 | 1 | 99.9999% |
| Query time | 500ms | 1ms | 99.8% |

## Prevention

- Use summary tables for frequent counts
- Use EXISTS for existence checks
- Create covering indexes for filtered counts
