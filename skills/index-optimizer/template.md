# Index Optimization Report Template

## Audit Information

- **Audit Date:** {{AUDIT_DATE}}
- **Database Type:** {{DB_TYPE}}
- **Database Name:** {{DB_NAME}}

## 1. Current Index Overview

### 1.1 Index Statistics

| Metric | Value |
|--------|-------|
| Table Count | {{TABLE_COUNT}} |
| Index Count | {{INDEX_COUNT}} |
| Total Index Size | {{INDEX_SIZE}} |
| Unused Indexes | {{UNUSED_INDEXES}} |

### 1.2 Table Index Details

| Table Name | Row Count | Index Count | Index Size |
|------------|-----------|-------------|------------|
{{TABLE_INDEX_DETAILS}}

## 2. Index Diagnosis

### 2.1 Missing Indexes

| Table Name | Query Pattern | Scan Count | Suggested Index | Expected Improvement |
|------------|---------------|------------|-----------------|---------------------|
{{MISSING_INDEXES}}

### 2.2 Redundant Indexes

| Table Name | Index A | Index B | Reason | Suggested Action |
|------------|---------|---------|--------|------------------|
{{REDUNDANT_INDEXES}}

### 2.3 Unused Indexes

| Table Name | Index Name | Size | Last Used | Suggested Action |
|------------|------------|------|-----------|------------------|
{{UNUSED_INDEXES_LIST}}

## 3. Query Analysis

### 3.1 Full Table Scan Queries

| Table Name | Query | Scan Count | Rows Read |
|------------|-------|------------|-----------|
{{SEQ_SCAN_QUERIES}}

### 3.2 Index Usage

| Table Name | Index Name | Scan Count | Rows Read | Usage % |
|------------|------------|------------|-----------|---------|
{{INDEX_USAGE}}

## 4. Optimization Suggestions

### 4.1 Add Indexes

```sql
{{ADD_INDEX_RECOMMENDATIONS}}
```

**Expected Impact:** {{ADD_INDEX_SAVINGS}}

### 4.2 Drop Indexes

```sql
{{DROP_INDEX_RECOMMENDATIONS}}
```

**Expected Impact:** {{DROP_INDEX_SAVINGS}}

### 4.3 Rebuild Indexes

```sql
{{REINDEX_RECOMMENDATIONS}}
```

**Expected Impact:** {{REINDEX_SAVINGS}}

## 5. Benchmark Comparison

| Scenario | Before | After | Improvement |
|----------|--------|-------|-------------|
{{BENCHMARK}}

## 6. Implementation Plan

### Phase 1 (Immediate)
{{PHASE_1}}

### Phase 2 (This Week)
{{PHASE_2}}

### Phase 3 (This Month)
{{PHASE_3}}