# Case: LIKE with Leading Wildcard

## Problem

```sql
SELECT * FROM users WHERE email LIKE '%@gmail.com';
SELECT * FROM products WHERE name LIKE '%phone%';
SELECT * FROM articles WHERE content LIKE '%keyword%';
```

**Symptoms:**
- Cannot use index
- Forces full table scan
- D1 Row Reads = entire table

## Root Cause

Leading wildcard (%) prevents index usage.

## Solution

### Use Full-Text Search

```sql
-- Create FTS table
CREATE VIRTUAL TABLE users_fts USING fts5(email, name);

-- Search
SELECT * FROM users_fts WHERE users_fts MATCH 'gmail.com';
```

### Use Trigram Index (if available)

```sql
-- Create trigram index (PostgreSQL)
CREATE INDEX idx_users_email_trgm ON users USING gin(email gin_trgm_ops);

-- Search
SELECT * FROM users WHERE email LIKE '%@gmail.com';
```

### Reverse Pattern

```sql
-- Store reversed string
ALTER TABLE users ADD COLUMN email_reversed TEXT;
UPDATE users SET email_reversed = reverse(email);

-- Create index
CREATE INDEX idx_users_email_reversed ON users(email_reversed);

-- Search (reversed pattern)
SELECT * FROM users WHERE email_reversed LIKE 'moc.liamg@%';
```

### Application-Level Search

```javascript
// Use dedicated search service
const results = await searchService.query({
  index: 'users',
  query: 'gmail.com',
  fields: ['email']
});
```

## Benchmark

| Metric | LIKE '%xxx%' | FTS Search | Improvement |
|--------|--------------|------------|-------------|
| Row Reads | 100,000 | 500 | 99.5% |
| Query time | 200ms | 20ms | 90% |

## Prevention

- Avoid leading wildcards
- Use FTS for text search
- Consider dedicated search services
