# Case: UNION vs UNION ALL

## Problem

```sql
SELECT id, name FROM users WHERE status = 'active'
UNION
SELECT id, name FROM users WHERE role = 'admin';
```

**Symptoms:**
- UNION removes duplicates (expensive)
- Extra sort/distinct operation
- D1 Row Reads increased for dedup

## Root Cause

UNION performs implicit DISTINCT, which is expensive.

## Solution

### Use UNION ALL When Possible

```sql
-- Bad: UNION with dedup
SELECT id, name FROM users WHERE status = 'active'
UNION
SELECT id, name FROM users WHERE role = 'admin';

-- Good: UNION ALL (if no duplicates expected)
SELECT id, name FROM users WHERE status = 'active'
UNION ALL
SELECT id, name FROM users WHERE role = 'admin';
```

### Handle Duplicates in Application

```javascript
// UNION ALL + dedup in app
const activeUsers = await db.query('SELECT id, name FROM users WHERE status = ?', ['active']);
const adminUsers = await db.query('SELECT id, name FROM users WHERE role = ?', ['admin']);

const allUsers = [...activeUsers, ...adminUsers];
const uniqueUsers = [...new Map(allUsers.map(u => [u.id, u])).values()];
```

### Use DISTINCT Only When Needed

```sql
-- If duplicates are possible and unwanted
SELECT DISTINCT * FROM (
  SELECT id, name FROM users WHERE status = 'active'
  UNION ALL
  SELECT id, name FROM users WHERE role = 'admin'
);
```

## Benchmark

| Metric | UNION | UNION ALL | Improvement |
|--------|-------|-----------|-------------|
| Dedup operation | Yes | No | - |
| Row Reads | 200,000 | 100,000 | 50% |
| Query time | 300ms | 100ms | 66.7% |

## Prevention

- Use UNION ALL when duplicates are impossible or acceptable
- Only use UNION when dedup is required
- Consider application-level dedup for complex cases
