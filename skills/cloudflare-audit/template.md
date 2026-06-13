# Cloudflare Cost Audit Report Template

## Audit Information

- **Audit Date:** {{AUDIT_DATE}}
- **Account ID:** {{ACCOUNT_ID}}
- **Zone ID:** {{ZONE_ID}}

## 1. Resource Usage Overview

### 1.1 Workers Usage

| Metric | Current Value | Limit | Usage % | Status |
|--------|---------------|-------|---------|--------|
| Requests/Day | {{WORKERS_REQUESTS}} | {{WORKERS_LIMIT}} | {{WORKERS_PCT}}% | {{WORKERS_STATUS}} |
| CPU Time | {{CPU_TIME}} | 10ms/request | {{CPU_PCT}}% | {{CPU_STATUS}} |

### 1.2 D1 Usage

| Metric | Current Value | Limit | Usage % | Status |
|--------|---------------|-------|---------|--------|
| Row Reads/Day | {{D1_READS}} | {{D1_LIMIT}} | {{D1_PCT}}% | {{D1_STATUS}} |
| Storage Size | {{D1_STORAGE}} | 5GB | {{D1_STORAGE_PCT}}% | {{D1_STORAGE_STATUS}} |

### 1.3 KV Usage

| Metric | Current Value | Limit | Usage % | Status |
|--------|---------------|-------|---------|--------|
| Reads/Day | {{KV_READS}} | {{KV_LIMIT}} | {{KV_PCT}}% | {{KV_STATUS}} |
| Writes/Day | {{KV_WRITES}} | 1000 | {{KV_WRITE_PCT}}% | {{KV_WRITE_STATUS}} |
| Storage Size | {{KV_STORAGE}} | 1GB | {{KV_STORAGE_PCT}}% | {{KV_STORAGE_STATUS}} |

### 1.4 R2 Usage

| Metric | Current Value | Limit | Usage % | Status |
|--------|---------------|-------|---------|--------|
| Storage Size | {{R2_STORAGE}} | - | - | - |
| Operations/Month | {{R2_OPS}} | 10M | {{R2_PCT}}% | {{R2_STATUS}} |

## 2. Workers Audit

### 2.1 Workers List

| Worker Name | Requests | Avg CPU | Error Rate |
|-------------|----------|---------|------------|
{{WORKERS_LIST}}

### 2.2 Slow Request Analysis

| Worker | Request | Duration | Reason |
|--------|---------|----------|--------|
{{SLOW_REQUESTS}}

## 3. D1 Audit

### 3.1 Database List

| Database | Size | Table Count | Row Reads/Day |
|----------|------|-------------|---------------|
{{D1_DATABASES}}

### 3.2 Query Analysis

| Query | Call Count | Row Reads | Optimization Suggestion |
|-------|------------|-----------|------------------------|
{{D1_QUERIES}}

### 3.3 Index Diagnosis

| Table Name | Missing Index | Suggestion |
|------------|---------------|------------|
{{D1_INDEXES}}

## 4. KV Audit

### 4.1 Namespace List

| Namespace | Key Count | Reads/Day | Writes/Day |
|-----------|-----------|-----------|------------|
{{KV_NAMESPACES}}

### 4.2 Hot Key Analysis

| Key | Read Count | Size | Suggestion |
|-----|------------|------|------------|
{{KV_HOT_KEYS}}

## 5. Optimization Suggestions

### 5.1 Workers Optimization

```javascript
{{WORKERS_OPTIMIZATION}}
```

**Estimated Impact:** {{WORKERS_SAVINGS}}

### 5.2 D1 Optimization

```sql
{{D1_OPTIMIZATION}}
```

**Estimated Impact:** {{D1_SAVINGS}}

### 5.3 KV Optimization

```javascript
{{KV_OPTIMIZATION}}
```

**Estimated Impact:** {{KV_SAVINGS}}

### 5.4 Cache Strategy

```javascript
{{CACHE_STRATEGY}}
```

**Estimated Impact:** {{CACHE_SAVINGS}}

## 6. Benchmark Comparison

| Scenario | Before | After | Cost Reduction |
|----------|--------|-------|----------------|
{{BENCHMARK}}

## 7. Cost Estimation

### 7.1 Current Cost

| Service | Usage | Unit Price | Cost |
|---------|-------|------------|------|
{{CURRENT_COSTS}}

**Current Monthly Cost:** ${{TOTAL_CURRENT_COST}}

### 7.2 Optimized Cost

| Service | Optimized Usage | Unit Price | Cost |
|---------|-----------------|------------|------|
{{OPTIMIZED_COSTS}}

**Optimized Monthly Cost:** ${{TOTAL_OPTIMIZED_COST}}

### 7.3 Savings

- **Monthly Savings:** ${{MONTHLY_SAVINGS}}
- **Annual Savings:** ${{YEARLY_SAVINGS}}