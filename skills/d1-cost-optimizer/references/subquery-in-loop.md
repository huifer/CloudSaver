# Case: Subquery in Application Loop

## Problem

```javascript
// Bad: Query in loop
const users = await db.query('SELECT id, name FROM users');
for (const user of users) {
  const orders = await db.query(
    'SELECT * FROM orders WHERE user_id = ?',
    [user.id]
  );
  user.orders = orders;
}
```

**Symptoms:**
- 1 + N queries (1 for users, N for orders)
- Each query has round-trip overhead
- D1 Row Reads multiplied by loop iterations

## Root Cause

Executing queries inside loops creates N+1 problem.

## Solution

### Use Batch Query

```javascript
// Good: Single batch query
const users = await db.query('SELECT id, name FROM users');
const userIds = users.map(u => u.id);

const orders = await db.query(
  `SELECT * FROM orders WHERE user_id IN (${userIds.map(() => '?').join(',')})`,
  userIds
);

// Group orders by user
const ordersByUser = {};
for (const order of orders) {
  if (!ordersByUser[order.user_id]) ordersByUser[order.user_id] = [];
  ordersByUser[order.user_id].push(order);
}

// Merge
for (const user of users) {
  user.orders = ordersByUser[user.id] || [];
}
```

### Use JOIN

```sql
SELECT u.id, u.name, o.id as order_id, o.total
FROM users u
LEFT JOIN orders o ON o.user_id = u.id
ORDER BY u.id;
```

## Benchmark

| Metric | Loop Queries | Batch Query | Improvement |
|--------|--------------|-------------|-------------|
| Query count | 101 | 2 | 98% |
| Total time | 500ms | 50ms | 90% |
| Row Reads | 10,000 | 1,000 | 90% |

## Prevention

- Never query inside loops
- Use batch operations
- Use JOINs for related data
