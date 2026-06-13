# Case: Setting Up Cost Alerts

## Problem

Unexpected cost spikes without early warning.

## Solution

### Supabase Alerts

```sql
-- Create function to check usage
CREATE OR REPLACE FUNCTION check_database_size()
RETURNS void AS $$
DECLARE
  current_size BIGINT;
BEGIN
  SELECT pg_database_size(current_database()) INTO current_size;
  
  IF current_size > 400 * 1024 * 1024 THEN -- 400MB threshold
    PERFORM pg_notify('cost_alert', json_build_object(
      'service', 'supabase',
      'metric', 'database_size',
      'value', current_size,
      'threshold', 400 * 1024 * 1024
    )::text);
  END IF;
END;
$$ LANGUAGE plpgsql;
```

### Cloudflare Workers Alert

```javascript
export default {
  async scheduled(event, env, ctx) {
    const usage = await getWorkersUsage(env);
    
    if (usage.requests > 80000) { // 80% of free tier
      await sendAlert({
        service: 'cloudflare-workers',
        metric: 'requests',
        value: usage.requests,
        threshold: 80000
      });
    }
  }
};
```

### Redis Memory Alert

```bash
#!/bin/bash
THRESHOLD=80 # 80% of max memory

USED_MEMORY=$(redis-cli INFO memory | grep used_memory: | cut -d: -f2 | tr -d '\r')
MAX_MEMORY=$(redis-cli CONFIG GET maxmemory | tail -1)

USAGE=$((USED_MEMORY * 100 / MAX_MEMORY))

if [ $USAGE -gt $THRESHOLD ]; then
  send_alert "Redis memory usage at ${USAGE}%"
fi
```

## Alert Channels

| Channel | Use Case | Setup |
|---------|----------|-------|
| Email | Low urgency | SMTP/webhook |
| Slack | Team notification | Webhook URL |
| PagerDuty | Critical alerts | API integration |
| Discord | Community alerts | Webhook URL |

## Threshold Recommendations

| Service | Warning | Critical |
|---------|---------|----------|
| Supabase DB | 70% | 90% |
| Supabase Storage | 70% | 90% |
| Workers requests | 70% | 90% |
| D1 Row Reads | 70% | 90% |
| Redis memory | 70% | 90% |

## Implementation

See `scripts/setup-alerts.sh` for automated setup.
