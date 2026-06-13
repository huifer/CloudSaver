# Cost Monitoring Report Template

## Monitoring Information

- **Monitoring Date:** {{MONITOR_DATE}}
- **Monitoring Period:** {{MONITOR_PERIOD}}
- **Service Count:** {{SERVICE_COUNT}}

## 1. Service Status Overview

### 1.1 Service Usage

| Service | Metric | Current Value | Limit | Usage % | Status |
|---------|--------|---------------|-------|---------|--------|
{{SERVICE_STATUS}}

### 1.2 Alert Statistics

| Alert Level | Count | Services |
|-------------|-------|----------|
| 🔴 Critical | {{CRITICAL_COUNT}} | {{CRITICAL_SERVICES}} |
| ⚠️ Warning | {{WARNING_COUNT}} | {{WARNING_SERVICES}} |
| ✅ Normal | {{NORMAL_COUNT}} | - |

## 2. Detailed Monitoring

### 2.1 Supabase

| Metric | Current Value | Limit | Usage % | Trend |
|--------|---------------|-------|---------|-------|
| Database Size | {{SUPABASE_DB_SIZE}} | 8GB | {{SUPABASE_DB_PCT}}% | {{SUPABASE_DB_TREND}} |
| Egress | {{SUPABASE_EGRESS}} | 250GB | {{SUPABASE_EGRESS_PCT}}% | {{SUPABASE_EGRESS_TREND}} |
| Auth MAU | {{SUPABASE_AUTH}} | 100K | {{SUPABASE_AUTH_PCT}}% | {{SUPABASE_AUTH_TREND}} |

### 2.2 Cloudflare

| Metric | Current Value | Limit | Usage % | Trend |
|--------|---------------|-------|---------|-------|
| Workers Requests/Day | {{CF_WORKERS}} | 100K | {{CF_WORKERS_PCT}}% | {{CF_WORKERS_TREND}} |
| D1 Row Reads/Day | {{CF_D1}} | 5M | {{CF_D1_PCT}}% | {{CF_D1_TREND}} |
| KV Reads/Day | {{CF_KV}} | 100K | {{CF_KV_PCT}}% | {{CF_KV_TREND}} |

### 2.3 Redis

| Metric | Current Value | Limit | Usage % | Trend |
|--------|---------------|-------|---------|-------|
| Memory Usage | {{REDIS_MEMORY}} | 1GB | {{REDIS_MEMORY_PCT}}% | {{REDIS_MEMORY_TREND}} |
| Connections | {{REDIS_CONNECTIONS}} | 200 | {{REDIS_CONNECTIONS_PCT}}% | {{REDIS_CONNECTIONS_TREND}} |

## 3. Alert Details

### 3.1 Critical Alerts

| Time | Service | Metric | Current Value | Threshold | Message |
|------|---------|--------|---------------|-----------|---------|
{{CRITICAL_ALERTS}}

### 3.2 Warning Alerts

| Time | Service | Metric | Current Value | Threshold | Message |
|------|---------|--------|---------------|-----------|---------|
{{WARNING_ALERTS}}

## 4. Trend Analysis

### 4.1 Usage Trends

| Service | Metric | This Week | Last Week | Change |
|---------|--------|-----------|-----------|--------|
{{USAGE_TRENDS}}

### 4.2 Cost Trends

| Service | This Month Cost | Last Month Cost | Change |
|---------|-----------------|-----------------|--------|
{{COST_TRENDS}}

## 5. Predictions

### 5.1 Usage Predictions

| Service | Metric | Current Value | 7-Day Forecast | 30-Day Forecast | Expected Limit Breach |
|---------|--------|---------------|----------------|-----------------|----------------------|
{{USAGE_PREDICTIONS}}

### 5.2 Cost Predictions

| Service | Current Month Cost | Next Month Forecast | Change |
|---------|-------------------|---------------------|--------|
{{COST_PREDICTIONS}}

## 6. Recommendations

### 6.1 Immediate Actions

{{IMMEDIATE_ACTIONS}}

### 6.2 Short-Term Optimizations

{{SHORT_TERM_OPTIMIZATIONS}}

### 6.3 Long-Term Plans

{{LONG_TERM_PLANS}}