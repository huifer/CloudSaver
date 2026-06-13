# Case: Unindexed JOIN Query

## Problem

```sql
SELECT c.*, COUNT(o.id) as offer_count
FROM campaigns c
LEFT JOIN offers o ON o.campaign_id = c.id
GROUP BY c.id
ORDER BY c.created_at DESC;
```

**Symptoms:**
- Query takes 2500ms+
- Row Reads: 1,000,000 × 1,000,000 = 1 trillion
- D1 quota exhausted quickly

## Root Cause

No index on `offers.campaign_id` causes full table scan for each row in `campaigns`.

## Solution

### Step 1: Add Missing Index

```sql
CREATE INDEX idx_offers_campaign_id ON offers(campaign_id);
CREATE INDEX idx_campaigns_created_at ON campaigns(created_at DESC);
```

### Step 2: Rewrite Query

```sql
SELECT c.*, 
       (SELECT COUNT(*) FROM offers o WHERE o.campaign_id = c.id) as offer_count
FROM campaigns c
ORDER BY c.created_at DESC
LIMIT 20 OFFSET 0;
```

## Benchmark

| Metric | Before | After | Improvement |
|--------|--------|-------|-------------|
| Row Reads | 1 trillion | 40 | 99.999999996% |
| Query Time | 2500ms | 15ms | 99.4% |

## Verification

```bash
wrangler d1 execute <database> --command "EXPLAIN QUERY PLAN SELECT c.*, (SELECT COUNT(*) FROM offers o WHERE o.campaign_id = c.id) as offer_count FROM campaigns c ORDER BY c.created_at DESC LIMIT 20"
```

Expected output should show `SEARCH TABLE USING INDEX`.
