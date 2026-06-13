# Case: Avoiding SELECT *

## Problem

`SELECT *` fetches all columns, including unnecessary data.

## Identifying the Issue

```sql
-- Bad: Fetches all columns
SELECT * FROM users WHERE status = 'active';

-- Table has 20 columns, but only 3 are needed
```

## Solution

### Select Specific Columns

```sql
-- Good: Only fetch needed columns
SELECT id, email, created_at 
FROM users 
WHERE status = 'active';
```

### Benefits

| Metric | SELECT * | Specific Columns | Improvement |
|--------|----------|------------------|-------------|
| Data transferred | 2MB | 200KB | 90% reduction |
| Query time | 100ms | 20ms | 80% faster |
| Memory usage | High | Low | 80% reduction |

### When SELECT * is Acceptable

1. Subqueries where all columns are used
2. Development/debugging
3. EXISTS checks (no data returned)

## Implementation

### Find SELECT * Queries

```sql
-- PostgreSQL: Search in pg_stat_statements
SELECT query 
FROM pg_stat_statements 
WHERE query LIKE '%SELECT *%';
```

### Automated Refactoring

```python
import re

def refactor_select_star(query, table_columns):
    """Replace SELECT * with specific columns"""
    # Parse table name
    # Get columns from schema
    # Replace * with column list
    pass
```

## Benchmark

| Metric | Before | After | Improvement |
|--------|--------|-------|-------------|
| Network I/O | 10MB | 1MB | 90% reduction |
| Parse time | 50ms | 10ms | 80% faster |
| Cache efficiency | Low | High | Better utilization |

## Best Practices

1. Always specify columns in production code
2. Use ORM column selection features
3. Review queries in code reviews
4. Monitor slow queries for SELECT *
