# Case: SELECT * Fetching Unnecessary Data

## Problem

```sql
SELECT * FROM products WHERE id = 1;
SELECT * FROM large_table WHERE status = 'active';
```

**Symptoms:**
- Fetches all columns including unused ones
- Increases data transfer
- Wastes bandwidth and memory

## Root Cause

SELECT * retrieves all columns, even when only a few are needed.

## Solution

### Select Specific Columns

```sql
-- Bad: Fetches all 20 columns
SELECT * FROM products WHERE id = 1;

-- Good: Fetch only needed columns
SELECT id, name, price FROM products WHERE id = 1;
```

### Use Covering Index

```sql
-- Create covering index
CREATE INDEX idx_products_covering ON products(id) INCLUDE (name, price);

-- Query uses index only
SELECT id, name, price FROM products WHERE id = 1;
```

## Benchmark

| Metric | SELECT * | Specific Columns | Improvement |
|--------|----------|------------------|-------------|
| Data transferred | 200KB | 20KB | 90% |
| Query time | 50ms | 10ms | 80% |

## Common Scenarios

| Scenario | Problem | Solution |
|----------|---------|----------|
| API responses | Returns unnecessary fields | Select specific fields |
| Dashboard queries | Fetches unused metrics | Select only displayed metrics |
| Data exports | Includes all columns | Select required columns only |

## Prevention

- Never use SELECT * in production code
- Define explicit column lists
- Use views for common queries
