# Redis Cost Audit Report Example

## Audit Information

- **Audit Time:** 2024-01-15 14:30:00
- **Redis Version:** 7.0.5
- **Connection Address:** redis.example.com:6379

## 1. Resource Usage Overview

### 1.1 Memory Usage

| Metric | Current Value | Max Value | Usage Rate |
|--------|---------------|-----------|------------|
| Used Memory | 800MB | 1GB | 80% |
| Memory Peak | 950MB | - | - |
| Memory Fragmentation Ratio | 1.25 | - | - |

### 1.2 Connections

| Metric | Current Value | Max Value | Usage Rate |
|--------|---------------|-----------|------------|
| Connections | 150 | 200 | 75% |
| Blocked Connections | 0 | - | - |

### 1.3 Command Statistics

| Metric | Value |
|--------|-------|
| Total Commands | 15,000,000 |
| Commands Per Second | 500 |
| Slow Queries | 25 |

## 2. Key Statistics

### 2.1 Key Overview

| Metric | Value |
|--------|-------|
| Total Key Count | 250,000 |
| Keys with TTL | 180,000 (72%) |
| Average TTL | 3600 seconds |

### 2.2 Large Keys Top 10

| Key | Type | Size | Element Count |
|-----|------|------|---------------|
| user:1001:posts | List | 50MB | 100,000 |
| session:popular | Hash | 10MB | 50,000 |
| cache:products | String | 5MB | 1 |
| stats:daily | Sorted Set | 2MB | 10,000 |
| config:global | Hash | 1MB | 500 |

### 2.3 Hot Keys Top 10

| Key | Type | Read Count | Size |
|-----|------|------------|------|
| config:global | Hash | 10,000/day | 1MB |
| session:popular | Hash | 5,000/day | 10MB |
| cache:homepage | String | 3,000/day | 100KB |
| user:current | Hash | 2,000/day | 50KB |

## 3. Command Analysis

### 3.1 Command Statistics Top 10

| Command | Call Count | Total Duration | Avg Duration |
|---------|------------|----------------|--------------|
| GET | 8,000,000 | 400s | 0.05ms |
| SET | 3,000,000 | 180s | 0.06ms |
| HGET | 2,000,000 | 120s | 0.06ms |
| HSET | 1,000,000 | 80s | 0.08ms |
| KEYS | 500 | 50s | 100ms |
| LRANGE | 100,000 | 20s | 0.2ms |

### 3.2 Slow Queries

| Time | Command | Duration | Key |
|------|---------|----------|-----|
| 2024-01-15 12:00:00 | KEYS * | 150ms | - |
| 2024-01-15 11:30:00 | LRANGE user:1001:posts 0 -1 | 120ms | user:1001:posts |
| 2024-01-15 10:00:00 | SMEMBERS tags:all | 80ms | tags:all |

## 4. Configuration Audit

### 4.1 Memory Configuration

| Config Item | Current Value | Suggested Value | Status |
|-------------|---------------|-----------------|--------|
| maxmemory | 1GB | - | ✅ Normal |
| maxmemory-policy | noeviction | allkeys-lru | ⚠️ Needs adjustment |

### 4.2 Persistence Configuration

| Config Item | Current Value | Suggestion |
|-------------|---------------|------------|
| save | 900 1 300 10 60 10000 | ✅ Reasonable |
| appendonly | no | Consider enabling AOF |

## 5. Optimization Recommendations

### 5.1 Memory Optimization

```bash
# 1. Set a reasonable eviction policy
CONFIG SET maxmemory-policy allkeys-lru

# 2. Clean up unused keys
redis-cli SCAN 0 MATCH "temp:*" COUNT 1000 | xargs redis-cli DEL

# 3. Compress large keys
# Split user:1001:posts into multiple smaller keys
```

**Estimated Effect:** Memory usage reduced by 30%

### 5.2 Key Optimization

```bash
# 1. Set TTL for all keys
EXPIRE config:global 3600
EXPIRE session:popular 86400

# 2. Split large keys
# user:1001:posts (50MB) -> user:1001:posts:1, user:1001:posts:2, ...

# 3. Use Hash instead of String
HSET user:1001 name "John" age 30 email "john@example.com"
```

**Estimated Effect:** Memory usage reduced by 50%

### 5.3 Command Optimization

```bash
# 1. Use Pipeline for batch operations
# Before optimization: 1000 GETs (1000ms)
# After optimization: 1 Pipeline with 1000 GETs (10ms)

# 2. Avoid KEYS command
# Before optimization: KEYS user:*
# After optimization: SCAN 0 MATCH user:* COUNT 100

# 3. Use MGET instead of multiple GETs
MGET key1 key2 key3
```

**Estimated Effect:** Command duration reduced by 90%

### 5.4 Connection Optimization

```bash
# 1. Use connection pool
# Node.js example
const Redis = require('ioredis');
const redis = new Redis({
  maxRetriesPerRequest: 3,
  retryStrategy(times) {
    return Math.min(times * 50, 2000);
  }
});

# 2. Reuse connections
# Avoid creating new connections for each operation
```

**Estimated Effect:** Connection count reduced by 50%

## 6. Benchmark Comparison

| Scenario | Before Optimization | After Optimization | Improvement |
|----------|---------------------|-------------------|-------------|
| Memory Usage | 800MB | 400MB | 50% |
| 1000 GETs | 1000ms | 10ms | 100x |
| Large Key Read | 120ms | 5ms | 24x |
| Connections | 150 | 75 | 50% |

## 7. Cost Estimation

### 7.1 Current Cost

| Resource | Usage | Unit Price | Cost |
|----------|-------|------------|------|
| Memory | 800MB | $0.02/MB/month | $16 |
| Connections | 150 | $0.01/connection/month | $1.50 |
| Bandwidth | 100GB | $0.09/GB | $9 |

**Current Monthly Cost:** $26.50

### 7.2 Cost After Optimization

| Resource | Optimized Usage | Unit Price | Cost |
|----------|-----------------|------------|------|
| Memory | 400MB | $0.02/MB/month | $8 |
| Connections | 75 | $0.01/connection/month | $0.75 |
| Bandwidth | 50GB | $0.09/GB | $4.50 |

**Monthly Cost After Optimization:** $13.25

### 7.3 Savings

- **Monthly Savings:** $13.25
- **Annual Savings:** $159
