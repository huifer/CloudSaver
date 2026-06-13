# Case: Inefficient Pagination

## Problem

```sql
-- OFFSET-based pagination
SELECT * FROM users ORDER BY id LIMIT 20 OFFSET 10000;

-- Deep pagination
SELECT * FROM users ORDER BY created_at DESC LIMIT 20 OFFSET 100000;
```

**Symptoms:**
- OFFSET scans and discards rows
- Performance degrades with page depth
- D1 Row Reads = OFFSET + LIMIT

## Solution

### Cursor-Based Pagination

```sql
-- Use cursor instead of OFFSET
SELECT * FROM users 
WHERE id > 10000  -- Last ID from previous page
ORDER BY id 
LIMIT 20;
```

### Keyset Pagination

```sql
-- Use multiple columns for stable pagination
SELECT * FROM users 
WHERE (created_at, id) < ('2024-01-15', 12345)
ORDER BY created_at DESC, id DESC
LIMIT 20;
```

### Seek Method

```sql
-- Efficient for any page depth
SELECT * FROM users 
WHERE created_at < (
  SELECT created_at FROM users WHERE id = 12345
)
ORDER BY created_at DESC
LIMIT 20;
```

## Benchmark

| Metric | OFFSET Pagination | Cursor Pagination | Improvement |
|--------|-------------------|-------------------|-------------|
| Row Reads | 10,020 | 20 | 99.8% |
| Query time | 100ms | 5ms | 95% |
| Page 1000 | Very slow | Same speed | - |

## Prevention

- Never use OFFSET for deep pagination
- Use cursor-based pagination
- Store last item's ID/timestamp for next page
