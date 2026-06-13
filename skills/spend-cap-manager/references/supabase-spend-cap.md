# Case: Supabase Spend Cap Management

## Problem

Unexpected charges when exceeding free tier limits.

## Solution

### Enable Spend Cap

1. Go to Supabase Dashboard → Organization → Billing
2. Enable "Spend Cap" for each service
3. Set custom limits if needed

### Monitor Spend Cap Status

```sql
-- Check current usage vs limits
SELECT 
  'database_size' as metric,
  pg_database_size(current_database()) as current_bytes,
  500 * 1024 * 1024 as limit_bytes,  -- 500MB free tier
  ROUND(pg_database_size(current_database()) * 100.0 / (500 * 1024 * 1024), 2) as usage_pct
UNION ALL
SELECT 
  'storage',
  (SELECT SUM(size) FROM storage.objects),
  1 * 1024 * 1024 * 1024,  -- 1GB free tier
  ROUND((SELECT SUM(size) FROM storage.objects) * 100.0 / (1 * 1024 * 1024 * 1024), 2);
```

### Set Up Usage Alerts

```sql
-- Create alert function
CREATE OR REPLACE FUNCTION check_spend_cap()
RETURNS void AS $$
DECLARE
  db_size BIGINT;
  storage_size BIGINT;
BEGIN
  SELECT pg_database_size(current_database()) INTO db_size;
  SELECT COALESCE(SUM(size), 0) FROM storage.objects INTO storage_size;
  
  -- Alert at 80% of free tier
  IF db_size > 400 * 1024 * 1024 THEN
    PERFORM pg_notify('spend_cap_alert', json_build_object(
      'service', 'database',
      'usage_pct', ROUND(db_size * 100.0 / (500 * 1024 * 1024), 2)
    )::text);
  END IF;
  
  IF storage_size > 800 * 1024 * 1024 THEN
    PERFORM pg_notify('spend_cap_alert', json_build_object(
      'service', 'storage',
      'usage_pct', ROUND(storage_size * 100.0 / (1 * 1024 * 1024 * 1024), 2)
    )::text);
  END IF;
END;
$$ LANGUAGE plpgsql;
```

## Free Tier Limits

| Service | Free Tier | Spend Cap Action |
|---------|-----------|------------------|
| Database | 500MB | Pause writes |
| Storage | 1GB | Block uploads |
| Auth | 50K MAU | Block new signups |
| Edge Functions | 500K invocations | Block executions |
| Bandwidth | 5GB | Block requests |

## Best Practices

1. Enable Spend Cap for all services
2. Set alerts at 70% and 90% thresholds
3. Monitor usage daily
4. Have upgrade plan ready before hitting limits
5. Clean up unused data regularly
