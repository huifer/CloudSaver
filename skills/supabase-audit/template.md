# Supabase Cost Audit Report Template

## Audit Information

- **Audit Date:** {{AUDIT_DATE}}
- **Project Name:** {{PROJECT_NAME}}
- **Project ID:** {{PROJECT_ID}}
- **Plan Type:** {{PLAN_TYPE}}

## 1. Resource Usage Overview

### 1.1 Billing Items

| Item | Current Value | Limit | Usage % | Status |
|------|---------------|-------|---------|--------|
| Database Size | {{DB_SIZE}} | {{DB_LIMIT}} | {{DB_PCT}}% | {{DB_STATUS}} |
| Egress | {{EGRESS}} | {{EGRESS_LIMIT}} | {{EGRESS_PCT}}% | {{EGRESS_STATUS}} |
| Auth MAU | {{AUTH_MAU}} | {{AUTH_LIMIT}} | {{AUTH_PCT}}% | {{AUTH_STATUS}} |
| Storage Size | {{STORAGE_SIZE}} | {{STORAGE_LIMIT}} | {{STORAGE_PCT}}% | {{STORAGE_STATUS}} |
| Edge Function Invocations | {{EDGE_INVOCATIONS}} | {{EDGE_LIMIT}} | {{EDGE_PCT}}% | {{EDGE_STATUS}} |

### 1.2 Spend Cap Status

- **Spend Cap:** {{SPEND_CAP_STATUS}}
- **Recommendation:** {{SPEND_CAP_RECOMMENDATION}}

## 2. Database Performance Audit

### 2.1 Top 10 Slow Queries

| Query | Call Count | Total Time | Avg Time | Rows |
|-------|------------|------------|----------|------|
| {{SLOW_QUERIES}} |

### 2.2 Sequential Scan Queries

| Table | Scan Count | Rows Read | Recommendation |
|-------|------------|-----------|----------------|
| {{SEQ_SCANS}} |

### 2.3 Index Usage

| Index Name | Table | Scan Count | Usage Rate |
|------------|-------|------------|------------|
| {{INDEX_USAGE}} |

### 2.4 Table Bloat Analysis

| Table | Live Rows | Dead Rows | Bloat % | Last VACUUM |
|-------|-----------|-----------|---------|-------------|
| {{TABLE_BLOAT}} |

## 3. Connection Audit

### 3.1 Connection Statistics

- **Total Connections:** {{TOTAL_CONNECTIONS}}
- **Active Connections:** {{ACTIVE_CONNECTIONS}}
- **Idle Connections:** {{IDLE_CONNECTIONS}}
- **Max Connections:** {{MAX_CONNECTIONS}}

### 3.2 Connection Details

| User | State | Count |
|------|-------|-------|
| {{CONNECTION_DETAILS}} |

## 4. Storage Audit

### 4.1 Database Size

| Database | Size |
|----------|------|
| {{DATABASE_SIZES}} |

### 4.2 Table Size Ranking

| Table | Table Size | Index Size | Total Size |
|-------|------------|------------|------------|
| {{TABLE_SIZES}} |

### 4.3 Storage Buckets

| Bucket | File Count | Size | Access Policy |
|--------|------------|------|---------------|
| {{STORAGE_BUCKETS}} |

## 5. Auth Audit

### 5.1 User Statistics

- **Total Users:** {{TOTAL_USERS}}
- **Monthly Active Users (MAU):** {{MAU}}
- **Daily Active Users (DAU):** {{DAU}}
- **New Users (This Month):** {{NEW_USERS}}

### 5.2 User Growth Trend

| Month | New Users | Cumulative Users |
|-------|-----------|------------------|
| {{USER_GROWTH}} |

## 6. Optimization Recommendations

### 6.1 Index Optimization

```sql
{{INDEX_RECOMMENDATIONS}}
```

**Expected Impact:** {{INDEX_SAVINGS}}

### 6.2 Query Optimization

**Before:**
```sql
{{BEFORE_QUERY}}
```

**After:**
```sql
{{AFTER_QUERY}}
```

**Expected Impact:** {{QUERY_SAVINGS}}

### 6.3 Connection Pool Optimization

```javascript
{{CONNECTION_POOL_CONFIG}}
```

**Expected Impact:** {{CONNECTION_SAVINGS}}

### 6.4 Storage Optimization

```javascript
{{STORAGE_OPTIMIZATION}}
```

**Expected Impact:** {{STORAGE_SAVINGS}}

### 6.5 Spend Cap Configuration

{{SPEND_CAP_CONFIG}}

## 7. Cost Estimation

### 7.1 Current Cost

| Item | Usage | Unit Price | Cost |
|------|-------|------------|------|
| {{CURRENT_COSTS}} |

**Current Monthly Cost:** ${{TOTAL_CURRENT_COST}}

### 7.2 Optimized Cost

| Item | Optimized Usage | Unit Price | Cost |
|------|-----------------|------------|------|
| {{OPTIMIZED_COSTS}} |

**Optimized Monthly Cost:** ${{TOTAL_OPTIMIZED_COST}}

### 7.3 Savings

- **Monthly Savings:** ${{MONTHLY_SAVINGS}}
- **Yearly Savings:** ${{YEARLY_SAVINGS}}
- **Savings Rate:** {{SAVINGS_PCT}}%

## 8. Implementation Plan

### Phase 1 (Immediate)
{{PHASE_1}}

### Phase 2 (This Week)
{{PHASE_2}}

### Phase 3 (This Month)
{{PHASE_3}}
