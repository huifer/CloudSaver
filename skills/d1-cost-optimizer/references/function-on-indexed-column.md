# Case: Function on Indexed Column

## Problem

```sql
SELECT * FROM users WHERE UPPER(email) = 'TEST@EXAMPLE.COM';
SELECT * FROM orders WHERE YEAR(created_at) = 2024;
SELECT * FROM products WHERE LENGTH(name) > 10;
SELECT * FROM users WHERE email LIKE 'test%';  -- Can use index
SELECT * FROM users WHERE LOWER(email) LIKE 'test%';  -- Cannot use index
```

**Symptoms:**
- Index exists but not used
- Function applied to column prevents index lookup
- D1 Row Reads = full table scan

## Root Cause

Applying functions to indexed columns prevents index usage.

## Solution

### Move Function to Value

```sql
-- Bad: Function on column
SELECT * FROM users WHERE UPPER(email) = 'TEST@EXAMPLE.COM';

-- Good: Function on value
SELECT * FROM users WHERE email = lower('TEST@EXAMPLE.COM');
```

### Use Generated Columns

```sql
-- Add generated column
ALTER TABLE users ADD COLUMN email_lower TEXT GENERATED ALWAYS AS (LOWER(email)) STORED;

-- Create index on generated column
CREATE INDEX idx_users_email_lower ON users(email_lower);

-- Query uses index
SELECT * FROM users WHERE email_lower = 'test@example.com';
```

### Use Range Instead of Function

```sql
-- Bad: YEAR function
SELECT * FROM orders WHERE YEAR(created_at) = 2024;

-- Good: Range query
SELECT * FROM orders 
WHERE created_at >= '2024-01-01' AND created_at < '2025-01-01';
```

### Use Expression Index (PostgreSQL)

```sql
-- Create expression index
CREATE INDEX idx_users_email_lower ON users(LOWER(email));

-- Query uses index
SELECT * FROM users WHERE LOWER(email) = 'test@example.com';
```

## Benchmark

| Metric | Function on Column | Rewritten Query | Improvement |
|--------|-------------------|-----------------|-------------|
| Index used | No | Yes | - |
| Row Reads | 100,000 | 1 | 99.999% |
| Query time | 200ms | 2ms | 99% |

## Prevention

- Never apply functions to indexed columns in WHERE clause
- Use generated columns or expression indexes
- Rewrite queries to move functions to values
