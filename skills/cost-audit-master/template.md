# Cloud Service Cost Comprehensive Audit Report Template

## Audit Information

- **Audit Date:** {{AUDIT_DATE}}
- **Audit Scope:** {{AUDIT_SCOPE}}
- **Service Count:** {{SERVICE_COUNT}}

## 1. Executive Summary

### 1.1 Cost Risk Level

**Overall Risk Level:** {{OVERALL_RISK_LEVEL}}

- 🔴 High Risk Services: {{HIGH_RISK_COUNT}}
- 🟡 Medium Risk Services: {{MEDIUM_RISK_COUNT}}
- 🟢 Low Risk Services: {{LOW_RISK_COUNT}}

### 1.2 Key Findings

{{KEY_FINDINGS}}

## 2. Service Details

### 2.1 Supabase

| Metric | Current Value | Limit | Usage % | Risk |
|--------|---------------|-------|---------|------|
| Database Size | {{SUPABASE_DB}} | 8GB | {{SUPABASE_DB_PCT}}% | {{SUPABASE_DB_RISK}} |
| Egress | {{SUPABASE_EGRESS}} | 250GB | {{SUPABASE_EGRESS_PCT}}% | {{SUPABASE_EGRESS_RISK}} |
| Auth MAU | {{SUPABASE_AUTH}} | 100K | {{SUPABASE_AUTH_PCT}}% | {{SUPABASE_AUTH_RISK}} |

**Issues:**
{{SUPABASE_ISSUES}}

**Recommendations:**
{{SUPABASE_RECOMMENDATIONS}}

### 2.2 Cloudflare

| Metric | Current Value | Limit | Usage % | Risk |
|--------|---------------|-------|---------|------|
| Workers | {{CF_WORKERS}} | 100K/day | {{CF_WORKERS_PCT}}% | {{CF_WORKERS_RISK}} |
| D1 | {{CF_D1}} | 5M/day | {{CF_D1_PCT}}% | {{CF_D1_RISK}} |
| KV | {{CF_KV}} | 100K/day | {{CF_KV_PCT}}% | {{CF_KV_RISK}} |

**Issues:**
{{CF_ISSUES}}

**Recommendations:**
{{CF_RECOMMENDATIONS}}

### 2.3 Redis

| Metric | Current Value | Limit | Usage % | Risk |
|--------|---------------|-------|---------|------|
| Memory | {{REDIS_MEMORY}} | 1GB | {{REDIS_MEMORY_PCT}}% | {{REDIS_MEMORY_RISK}} |
| Connections | {{REDIS_CONN}} | 200 | {{REDIS_CONN_PCT}}% | {{REDIS_CONN_RISK}} |

**Issues:**
{{REDIS_ISSUES}}

**Recommendations:**
{{REDIS_RECOMMENDATIONS}}

## 3. Optimization Recommendations (By Priority)

### P0 - Immediate Action

{{P0_RECOMMENDATIONS}}

### P1 - This Week

{{P1_RECOMMENDATIONS}}

### P2 - This Month

{{P2_RECOMMENDATIONS}}

## 4. Estimated Savings

| Service | Current Cost | Optimized Cost | Savings |
|---------|--------------|----------------|---------|
{{COST_SAVINGS}}

**Total Savings:** {{TOTAL_SAVINGS}}

## 5. Implementation Plan

### Week 1
{{WEEK_1}}

### Week 2
{{WEEK_2}}

### Week 3
{{WEEK_3}}

### Week 4
{{WEEK_4}}

## 6. Monitoring Recommendations

### 6.1 Daily Monitoring
{{DAILY_MONITORING}}

### 6.2 Weekly Report
{{WEEKLY_REPORT}}

### 6.3 Monthly Audit
{{MONTHLY_AUDIT}}