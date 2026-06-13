# D1 Cost Audit Report Template

## Audit Information

- **Audit Date:** {{AUDIT_DATE}}
- **Database Name:** {{DATABASE_NAME}}
- **Database Size:** {{DATABASE_SIZE}}
- **Table Count:** {{TABLE_COUNT}}

## 1. Current Status Overview

### 1.1 Table Statistics

| Table | Row Count | Size | Index Count |
|-------|-----------|------|-------------|
| {{TABLE_STATS}} |

### 1.2 Index Statistics

| Index Name | Table | Usage Count | Size |
|------------|-------|-------------|------|
| {{INDEX_STATS}} |

## 2. Query Analysis

### 2.1 High-Frequency Queries

| Query | Call Count | Avg Duration | Row Reads |
|-------|------------|--------------|-----------|
| {{TOP_QUERIES}} |

### 2.2 Slow Queries

| Query | Duration | Row Reads | Optimization Suggestion |
|-------|----------|-----------|------------------------|
| {{SLOW_QUERIES}} |

## 3. Index Diagnosis

### 3.1 Missing Indexes

| Table | Query Pattern | Recommended Index | Expected Improvement |
|-------|---------------|-------------------|---------------------|
| {{MISSING_INDEXES}} |

### 3.2 Redundant Indexes

| Index Name | Table | Reason | Recommended Action |
|------------|-------|--------|-------------------|
| {{REDUNDANT_INDEXES}} |

### 3.3 Unused Indexes

| Index Name | Table | Size | Last Used |
|------------|-------|------|-----------|
| {{UNUSED_INDEXES}} |

## 4. Optimization Recommendations

### 4.1 Index Optimization (Expected Row Reads Reduction: {{INDEX_SAVINGS}}%)

```sql
{{INDEX_RECOMMENDATIONS}}
```

### 4.2 Query Rewrite (Expected Row Reads Reduction: {{QUERY_SAVINGS}}%)

**Before:**
```sql
{{BEFORE_QUERY}}
```

**After:**
```sql
{{AFTER_QUERY}}
```

### 4.3 Denormalization (Expected Row Reads Reduction: {{DENORMALIZE_SAVINGS}}%)

```sql
{{DENORMALIZE_RECOMMENDATIONS}}
```

### 4.4 Caching Strategy

```javascript
{{CACHE_RECOMMENDATIONS}}
```

## 5. Benchmark Comparison

| Scenario | Before Row Reads | After Row Reads | Improvement |
|----------|------------------|-----------------|-------------|
| {{BENCHMARK_COMPARISON}} |

## 6. Implementation Plan

### Phase 1 (Immediate)
{{PHASE_1}}

### Phase 2 (This Week)
{{PHASE_2}}

### Phase 3 (This Month)
{{PHASE_3}}

## 7. Estimated Savings

- **Current Monthly Cost:** ${{CURRENT_COST}}
- **Optimized Monthly Cost:** ${{OPTIMIZED_COST}}
- **Monthly Savings:** ${{MONTHLY_SAVINGS}}
- **Yearly Savings:** ${{YEARLY_SAVINGS}}
