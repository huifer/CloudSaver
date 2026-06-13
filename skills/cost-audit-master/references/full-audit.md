# Case: Full Cloud Cost Audit

## Problem

Need comprehensive audit across multiple cloud services.

## Solution

### Audit Workflow

1. **Inventory Services**
   - List all cloud services in use
   - Identify free tier limits
   - Map service dependencies

2. **Collect Metrics**
   - Current usage for each service
   - Historical trends (30 days)
   - Cost projections

3. **Analyze Patterns**
   - Identify high-cost services
   - Find optimization opportunities
   - Detect anomalies

4. **Generate Recommendations**
   - Prioritize by impact
   - Estimate savings
   - Provide implementation steps

### Service-Specific Audits

| Service | Audit Skill | Focus Areas |
|---------|-------------|-------------|
| Supabase | supabase-audit | DB size, queries, storage |
| Cloudflare | cloudflare-audit | Workers, D1, KV, R2 |
| Redis | redis-audit | Memory, connections |
| D1 | d1-cost-optimizer | Row Reads, indexes |

### Audit Script

```bash
#!/bin/bash
# Comprehensive cloud cost audit

echo "=== Cloud Cost Audit ==="
echo "Date: $(date)"
echo ""

# Supabase
echo "--- Supabase ---"
psql $DATABASE_URL -c "SELECT pg_database_size(current_database());"

# Cloudflare
echo "--- Cloudflare ---"
wrangler analytics

# Redis
echo "--- Redis ---"
redis-cli INFO memory | grep used_memory_human
```

## Output Template

```
# Cloud Cost Audit Report

**Date:** YYYY-MM-DD
**Services:** Supabase, Cloudflare, Redis

## Executive Summary
- Total monthly cost: $X
- Potential savings: $X (XX%)
- Priority actions: X

## Service Breakdown

### 1. Supabase
- Current: $X/month
- Optimization: $X savings

### 2. Cloudflare
- Current: $X/month
- Optimization: $X savings

### 3. Redis
- Current: $X/month
- Optimization: $X savings

## Recommendations (Priority Order)
1. [P0] Action → $X savings
2. [P1] Action → $X savings

## Implementation Timeline
- Week 1: P0 actions
- Week 2: P1 actions
- Week 3: P2 actions
```

## Best Practices

1. Audit monthly
2. Track metrics continuously
3. Implement quick wins first
4. Review quarterly
5. Adjust thresholds based on growth
