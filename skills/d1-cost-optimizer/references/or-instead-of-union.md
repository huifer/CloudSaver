# Case: OR Across Different Columns

## Problem

```sql
SELECT * FROM users WHERE email = 'test@example.com' OR phone = '1234567890';
SELECT * FROM orders WHERE status = 'pending' OR total > 1000;
SELECT * FROM products WHERE category = 'electronics' OR brand = 'Apple';
```

**Symptoms:**
- OR across different columns prevents index usage
- Full table scan required
- D1 Row Reads = entire table

## Root Cause

OR across different columns cannot use single index efficiently.

## Solution

### Use UNION

```sql
-- Bad: OR across columns
SELECT * FROM users WHERE email = 'test@example.com' OR phone = '1234567890';

-- Good: UNION of indexed queries
SELECT * FROM users WHERE email = 'test@example.com'
UNION
SELECT * FROM users WHERE phone = '1234567890';
```

### Use Separate Queries

```javascript
// Execute separately and merge
const byEmail = await db.query(
  'SELECT * FROM users WHERE email = ?', [email]
);
const byPhone = await db.query(
  'SELECT * FROM users WHERE phone = ?', [phone]
);
const results = [...byEmail, ...byPhone];
```

### Use IN for Same Column

```sql
-- Bad: OR on same column
SELECT * FROM orders WHERE status = 'pending' OR status = 'processing';

-- Good: IN
SELECT * FROM orders WHERE status IN ('pending', 'processing');
```

### Use Coalesce Pattern

```sql
-- If columns have similar meaning
SELECT * FROM users 
WHERE COALESCE(email, phone) = 'test@example.com';
```

## Benchmark

| Metric | OR Pattern | UNION Pattern | Improvement |
|--------|------------|---------------|-------------|
| Index usage | None | Both indexes | - |
| Row Reads | 100,000 | 2 | 99.998% |
| Query time | 150ms | 10ms | 93.3% |

## Prevention

- Avoid OR across different columns
- Use UNION for complex OR conditions
- Use IN for same-column OR
