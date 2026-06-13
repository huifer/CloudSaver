# Query Rewrite Report Template

## Audit Information

- **Audit Date:** {{AUDIT_DATE}}
- **Database Type:** {{DB_TYPE}}
- **Query Count:** {{QUERY_COUNT}}

## 1. Query Analysis

### 1.1 Problem Query Statistics

| Problem Type | Count | Impact |
|--------------|-------|--------|
| SELECT * | {{SELECT_STAR_COUNT}} | IO Waste |
| N+1 Queries | {{N_PLUS_1_COUNT}} | Poor Performance |
| Inefficient Subqueries | {{SUBQUERY_COUNT}} | Full Table Scan |
| Deep Paging | {{DEEP_PAGING_COUNT}} | Excessive Reads |

### 1.2 Query Details

| Query ID | Problem Type | Original Query | Duration | Row Reads |
|----------|--------------|----------------|----------|-----------|
{{QUERY_DETAILS}}

## 2. Optimization Suggestions

### 2.1 Eliminate SELECT *

**Problem Query:**
```sql
{{SELECT_STAR_QUERY}}
```

**Optimized:**
```sql
{{SELECT_STAR_OPTIMIZED}}
```

**Expected Impact:** {{SELECT_STAR_SAVINGS}}

### 2.2 Resolve N+1 Queries

**Problem Query:**
```sql
{{N_PLUS_1_QUERY}}
```

**Optimized:**
```sql
{{N_PLUS_1_OPTIMIZED}}
```

**Expected Impact:** {{N_PLUS_1_SAVINGS}}

### 2.3 Optimize Subqueries

**Problem Query:**
```sql
{{SUBQUERY_QUERY}}
```

**Optimized:**
```sql
{{SUBQUERY_OPTIMIZED}}
```

**Expected Impact:** {{SUBQUERY_SAVINGS}}

### 2.4 Optimize Deep Paging

**Problem Query:**
```sql
{{DEEP_PAGING_QUERY}}
```

**Optimized:**
```sql
{{DEEP_PAGING_OPTIMIZED}}
```

**Expected Impact:** {{DEEP_PAGING_SAVINGS}}

## 3. Benchmark Comparison

| Scenario | Before | After | Improvement |
|----------|--------|-------|-------------|
{{BENCHMARK}}

## 4. Implementation Plan

### Phase 1 (Immediate)
{{PHASE_1}}

### Phase 2 (This Week)
{{PHASE_2}}

### Phase 3 (This Month)
{{PHASE_3}}