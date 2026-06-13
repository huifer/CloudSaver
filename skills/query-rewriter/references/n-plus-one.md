# Case: N+1 Query Problem

## Problem

Executing N additional queries for N results from a parent query.

## Identifying N+1 Patterns

```javascript
// Bad: N+1 pattern
const users = await db.query('SELECT * FROM users');
for (const user of users) {
  const orders = await db.query(
    'SELECT * FROM orders WHERE user_id = ?', 
    [user.id]
  );
  user.orders = orders;
}
// Results in 1 + N queries
```

## Solution

### 1. Use JOIN

```sql
SELECT u.*, o.*
FROM users u
LEFT JOIN orders o ON o.user_id = u.id
WHERE u.status = 'active';
```

### 2. Use IN with Batch

```javascript
// Good: Single batch query
const users = await db.query('SELECT * FROM users');
const userIds = users.map(u => u.id);

const orders = await db.query(
  'SELECT * FROM orders WHERE user_id IN (?)',
  [userIds]
);

// Group orders by user
const ordersByUser = orders.reduce((acc, order) => {
  acc[order.user_id] = acc[order.user_id] || [];
  acc[order.user_id].push(order);
  return acc;
}, {});

// Merge
users.forEach(user => {
  user.orders = ordersByUser[user.id] || [];
});
```

### 3. Use Subquery (D1/SQLite)

```sql
SELECT 
  u.*,
  (SELECT COUNT(*) FROM orders o WHERE o.user_id = u.id) as order_count
FROM users u
WHERE u.status = 'active';
```

### 4. Use DataLoader (GraphQL)

```javascript
const DataLoader = require('dataloader');

const ordersLoader = new DataLoader(async (userIds) => {
  const orders = await db.query(
    'SELECT * FROM orders WHERE user_id IN (?)',
    [userIds]
  );
  return userIds.map(id => orders.filter(o => o.user_id === id));
});
```

## Benchmark

| Metric | N+1 Pattern | Optimized | Improvement |
|--------|-------------|-----------|-------------|
| Query count | 101 | 2 | 98% reduction |
| Total time | 500ms | 50ms | 90% faster |
| DB load | High | Low | 95% reduction |

## Trade-offs

**JOIN approach:**
- Pros: Single query, atomic
- Cons: Complex result mapping, potential data duplication

**Batch IN approach:**
- Pros: Simple, clear separation
- Cons: Two queries, potential IN clause size limit

**Subquery approach:**
- Pros: Works well for counts, simple syntax
- Cons: May not be efficient for large datasets

## When to Use Each

| Scenario | Recommended Approach |
|----------|---------------------|
| Simple parent-child | JOIN |
| Large datasets | Batch IN |
| Count/aggregates | Subquery |
| GraphQL | DataLoader |
