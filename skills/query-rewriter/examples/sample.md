# Query Rewriting Report Example

## Audit Information

- **Audit Time:** 2024-01-15 14:30:00
- **Database Type:** PostgreSQL
- **Query Count:** 50

## 1. Query Analysis

### 1.1 Problem Query Statistics

| Problem Type | Count | Impact |
|--------------|-------|--------|
| SELECT * | 25 | IO waste |
| N+1 queries | 5 | Poor performance |
| Inefficient subqueries | 10 | Full table scans |
| Deep pagination | 3 | Excessive reads |

### 1.2 Query Details

| Query ID | Problem Type | Original Query | Duration | Row Reads |
|----------|--------------|----------------|----------|-----------|
| Q001 | SELECT * | SELECT * FROM campaigns WHERE status = 'active' | 150ms | 125,000 |
| Q002 | N+1 | Application-level loop querying offers | 1200ms | 1,250,000 |
| Q003 | Subquery | SELECT * FROM campaigns WHERE id IN (SELECT...) | 800ms | 156,250,000 |
| Q004 | Deep pagination | SELECT * FROM campaigns LIMIT 20 OFFSET 10000 | 100ms | 10,020 |

## 2. Optimization Recommendations

### 2.1 Eliminate SELECT *

**Problem Query:**
```sql
SELECT * FROM campaigns WHERE status = 'active';
```

**After Optimization:**
```sql
SELECT id, name, status, created_at FROM campaigns WHERE status = 'active';
```

**Estimated Effect:** IO reduced by 80%

### 2.2 Resolve N+1 Queries

**Problem Query:**
```sql
-- Application-level loop
for campaign in campaigns:
    offers = SELECT * FROM offers WHERE campaign_id = campaign.id
```

**After Optimization:**
```sql
-- Batch query
SELECT * FROM offers WHERE campaign_id = ANY($1::int[]);

-- Or JOIN
SELECT c.*, o.* FROM campaigns c
LEFT JOIN offers o ON o.campaign_id = c.id
WHERE c.status = 'active';
```

**Estimated Effect:** Query count reduced by 99.9%

### 2.3 Optimize Subqueries

**Problem Query:**
```sql
SELECT c.*, COUNT(o.id) as offer_count
FROM campaigns c
LEFT JOIN offers o ON o.campaign_id = c.id
GROUP BY c.id
ORDER BY c.created_at DESC;
```

**After Optimization:**
```sql
SELECT c.*, 
       (SELECT COUNT(*) FROM offers o WHERE o.campaign_id = c.id) as offer_count
FROM campaigns c
ORDER BY c.created_at DESC
LIMIT 20 OFFSET 0;
```

**Estimated Effect:** Row Reads reduced by 99.99997%

### 2.4 Optimize Deep Pagination

**Problem Query:**
```sql
SELECT * FROM campaigns 
ORDER BY created_at DESC 
LIMIT 20 OFFSET 10000;
```

**After Optimization:**
```sql
-- Cursor-based pagination
SELECT * FROM campaigns 
WHERE created_at < '2024-01-01 00:00:00'
ORDER BY created_at DESC 
LIMIT 20;

-- Or Keyset pagination
SELECT * FROM campaigns 
WHERE (created_at, id) < ('2024-01-01 00:00:00', 12345)
ORDER BY created_at DESC, id DESC
LIMIT 20;
```

**Estimated Effect:** Row Reads reduced by 99.8%

## 3. Benchmark Comparison

| Scenario | Before Optimization | After Optimization | Improvement |
|----------|---------------------|-------------------|-------------|
| SELECT * | 150ms | 30ms | 5x |
| N+1 queries | 1200ms | 15ms | 80x |
| Subqueries | 800ms | 15ms | 53x |
| Deep pagination | 100ms | 2ms | 50x |

## 4. Implementation Plan

### Phase 1 (Immediate)
1. Eliminate all SELECT * queries
2. Resolve N+1 query issues

### Phase 2 (This Week)
1. Optimize inefficient subqueries
2. Implement cursor-based pagination

### Phase 3 (This Month)
1. Monitor performance changes
2. Continuous optimization
