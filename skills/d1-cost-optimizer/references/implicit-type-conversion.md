# Case: Implicit Type Conversion

## Problem

```sql
-- Column is INTEGER, comparing with STRING
SELECT * FROM users WHERE id = '123';

-- Column is TEXT, comparing with INTEGER
SELECT * FROM orders WHERE order_number = 12345;

-- Column is DATE, comparing with STRING
SELECT * FROM events WHERE event_date = '2024-01-15';
```

**Symptoms:**
- Type mismatch prevents index usage
- Implicit conversion applied
- D1 Row Reads = full table scan

## Root Cause

Type mismatch causes implicit conversion, preventing index usage.

## Solution

### Match Types Explicitly

```sql
-- Bad: Type mismatch
SELECT * FROM users WHERE id = '123';

-- Good: Correct type
SELECT * FROM users WHERE id = 123;
```

### Use CAST

```sql
-- If conversion is necessary
SELECT * FROM orders WHERE CAST(order_number AS TEXT) = '12345';
```

### Use Proper Date Format

```sql
-- Bad: Wrong format
SELECT * FROM events WHERE event_date = '15/01/2024';

-- Good: ISO format
SELECT * FROM events WHERE event_date = '2024-01-15';
```

## Benchmark

| Metric | Type Mismatch | Correct Type | Improvement |
|--------|---------------|--------------|-------------|
| Index used | No | Yes | - |
| Row Reads | 100,000 | 1 | 99.999% |
| Query time | 150ms | 2ms | 98.7% |

## Prevention

- Always match parameter types to column types
- Use parameterized queries with correct types
- Validate input types in application layer
