# Case: Deep Pagination with OFFSET

## Problem

```sql
SELECT * FROM campaigns 
ORDER BY created_at DESC 
LIMIT 20 OFFSET 10000;
```

**Symptoms:**
- Query reads 10,020 rows even though only 20 are returned
- Performance degrades as offset increases
- D1 Row Reads: 10,020 per query

## Root Cause

OFFSET forces D1 to scan and discard all preceding rows.

## Solution

### Cursor-Based Pagination

```sql
SELECT * FROM campaigns 
WHERE created_at < '2024-01-01 00:00:00'  -- Last item from previous page
ORDER BY created_at DESC 
LIMIT 20;
```

### Keyset Pagination (Most Efficient)

```sql
SELECT * FROM campaigns 
WHERE (created_at, id) < ('2024-01-01 00:00:00', 12345)
ORDER BY created_at DESC, id DESC
LIMIT 20;
```

## Benchmark

| Metric | OFFSET Pagination | Cursor Pagination | Improvement |
|--------|-------------------|-------------------|-------------|
| Row Reads | 10,020 | 20 | 99.8% |
| Query Time | 100ms | 2ms | 98% |

## Implementation Notes

- Store last item's `created_at` and `id` from previous page
- Pass as parameters to next query
- Works efficiently at any page depth
