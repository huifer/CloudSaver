# Case: OR Condition Optimization

## Problem

OR conditions can prevent index usage and cause full table scans.

## Identifying the Issue

```sql
-- Bad: OR prevents index usage
SELECT * FROM users 
WHERE email = 'user@example.com' 
   OR phone = '1234567890';

-- May cause full table scan
```

## Solution

### 1. Use UNION

```sql
-- Good: Each branch can use its own index
SELECT * FROM users WHERE email = 'user@example.com'
UNION
SELECT * FROM users WHERE phone = '1234567890';
```

### 2. Use Separate Queries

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

### 3. Use ANY/ALL (PostgreSQL)

```sql
-- For array conditions
SELECT * FROM users 
WHERE id = ANY(ARRAY[1, 2, 3]);
```

### 4. Use IN for Same Column

```sql
-- Bad: OR on same column
SELECT * FROM users WHERE status = 'active' OR status = 'pending';

-- Good: IN
SELECT * FROM users WHERE status IN ('active', 'pending');
```

## Benchmark

| Metric | OR | UNION | Improvement |
|--------|-----|-------|-------------|
| Query time | 200ms | 20ms | 90% faster |
| Index usage | None | Full | 100% improvement |
| Rows scanned | 100K | 100 | 99.9% reduction |

## Trade-offs

**UNION approach:**
- Pros: Uses indexes, clear intent
- Cons: Multiple scans, potential duplicates (use UNION ALL if no duplicates)

**Separate queries:**
- Pros: Simple, each query optimized
- Cons: Multiple round trips, merge logic needed

## When to Use

| Pattern | Recommended Approach |
|---------|---------------------|
| Different columns | UNION |
| Same column | IN |
| Complex conditions | Separate queries |
| High-performance needs | UNION ALL + dedup in app |

## Best Practices

1. Avoid OR across different columns
2. Use IN for same-column conditions
3. Consider UNION for complex OR logic
4. Check query execution plan
5. Test with realistic data
