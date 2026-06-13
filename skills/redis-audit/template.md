# Redis Cost Audit Report Template

## Audit Information

- **Audit Date:** {{AUDIT_DATE}}
- **Redis Version:** {{REDIS_VERSION}}
- **Connection Address:** {{REDIS_HOST}}

## 1. Resource Usage Overview

### 1.1 Memory Usage

| Metric | Current Value | Max Value | Usage % |
|--------|---------------|-----------|---------|
| Used Memory | {{USED_MEMORY}} | {{MAX_MEMORY}} | {{MEMORY_PCT}}% |
| Memory Peak | {{USED_MEMORY_PEAK}} | - | - |
| Memory Fragmentation Ratio | {{MEM_FRAGMENTATION_RATIO}} | - | - |

### 1.2 Connections

| Metric | Current Value | Max Value | Usage % |
|--------|---------------|-----------|---------|
| Connected Clients | {{CONNECTED_CLIENTS}} | {{MAX_CLIENTS}} | {{CLIENTS_PCT}}% |
| Blocked Clients | {{BLOCKED_CLIENTS}} | - | - |

### 1.3 Command Statistics

| Metric | Value |
|--------|-------|
| Total Commands | {{TOTAL_COMMANDS}} |
| Commands Per Second | {{COMMANDS_PER_SEC}} |
| Slow Query Count | {{SLOW_LOG_COUNT}} |

## 2. Key Statistics

### 2.1 Key Overview

| Metric | Value |
|--------|-------|
| Total Key Count | {{TOTAL_KEYS}} |
| Keys with TTL | {{KEYS_WITH_TTL}} |
| Average TTL | {{AVG_TTL}} |

### 2.2 Top 10 Large Keys

| Key | Type | Size | Element Count |
|-----|------|------|---------------|
{{BIG_KEYS}}

### 2.3 Top 10 Hot Keys

| Key | Type | Read Count | Size |
|-----|------|------------|------|
{{HOT_KEYS}}

## 3. Command Analysis

### 3.1 Top 10 Command Statistics

| Command | Call Count | Total Duration | Avg Duration |
|---------|------------|----------------|--------------|
{{COMMAND_STATS}}

### 3.2 Slow Queries

| Time | Command | Duration | Key |
|------|---------|----------|-----|
{{SLOW_QUERIES}}

## 4. Configuration Audit

### 4.1 Memory Configuration

| Config Item | Current Value | Recommended Value | Status |
|-------------|---------------|-------------------|--------|
| maxmemory | {{MAXMEMORY}} | - | {{MAXMEMORY_STATUS}} |
| maxmemory-policy | {{MAXMEMORY_POLICY}} | allkeys-lru | {{POLICY_STATUS}} |

### 4.2 Persistence Configuration

| Config Item | Current Value | Suggestion |
|-------------|---------------|------------|
| save | {{SAVE_CONFIG}} | {{SAVE_RECOMMENDATION}} |
| appendonly | {{AOF_CONFIG}} | {{AOF_RECOMMENDATION}} |

## 5. Optimization Suggestions

### 5.1 Memory Optimization

```bash
{{MEMORY_OPTIMIZATION}}
```

**Estimated Impact:** {{MEMORY_SAVINGS}}

### 5.2 Key Optimization

```bash
{{KEY_OPTIMIZATION}}
```

**Estimated Impact:** {{KEY_SAVINGS}}

### 5.3 Command Optimization

```bash
{{COMMAND_OPTIMIZATION}}
```

**Estimated Impact:** {{COMMAND_SAVINGS}}

### 5.4 Connection Optimization

```bash
{{CONNECTION_OPTIMIZATION}}
```

**Estimated Impact:** {{CONNECTION_SAVINGS}}

## 6. Benchmark Comparison

| Scenario | Before | After | Improvement |
|----------|--------|-------|-------------|
{{BENCHMARK}}

## 7. Cost Estimation

### 7.1 Current Cost

| Resource | Usage | Unit Price | Cost |
|----------|-------|------------|------|
{{CURRENT_COSTS}}

**Current Monthly Cost:** ${{TOTAL_CURRENT_COST}}

### 7.2 Optimized Cost

| Resource | Optimized Usage | Unit Price | Cost |
|----------|-----------------|------------|------|
{{OPTIMIZED_COSTS}}

**Optimized Monthly Cost:** ${{TOTAL_OPTIMIZED_COST}}

### 7.3 Savings

- **Monthly Savings:** ${{MONTHLY_SAVINGS}}
- **Annual Savings:** ${{YEARLY_SAVINGS}}