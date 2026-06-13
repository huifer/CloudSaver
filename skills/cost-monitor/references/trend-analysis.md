# Case: Cost Trend Analysis

## Problem

Understanding cost patterns and predicting future expenses.

## Solution

### Collect Historical Data

```sql
-- Supabase: Track database size over time
CREATE TABLE cost_history (
  id SERIAL PRIMARY KEY,
  service VARCHAR(50),
  metric VARCHAR(50),
  value BIGINT,
  recorded_at TIMESTAMP DEFAULT NOW()
);

-- Record daily
INSERT INTO cost_history (service, metric, value)
VALUES ('supabase', 'database_size', pg_database_size(current_database()));
```

### Analyze Trends

```sql
-- Calculate growth rate
SELECT 
  service,
  metric,
  AVG(value) as avg_value,
  MAX(value) as max_value,
  (MAX(value) - MIN(value)) / EXTRACT(DAY FROM (MAX(recorded_at) - MIN(recorded_at))) as daily_growth
FROM cost_history
WHERE recorded_at > NOW() - INTERVAL '30 days'
GROUP BY service, metric;
```

### Predict Future Costs

```python
import pandas as pd
from sklearn.linear_model import LinearRegression

def predict_cost(history_df, days_ahead=30):
    """Predict future costs based on historical data"""
    X = history_df[['days']]
    y = history_df['value']
    
    model = LinearRegression()
    model.fit(X, y)
    
    future_days = pd.DataFrame({'days': range(days_ahead)})
    predictions = model.predict(future_days)
    
    return predictions
```

## Visualization

```javascript
// Chart.js example
const costChart = new Chart(ctx, {
  type: 'line',
  data: {
    labels: dates,
    datasets: [{
      label: 'Database Size',
      data: sizes,
      borderColor: 'rgb(75, 192, 192)',
      tension: 0.1
    }]
  }
});
```

## Alert on Anomalies

```sql
-- Detect sudden spikes
WITH daily_changes AS (
  SELECT 
    service,
    metric,
    value - LAG(value) OVER (PARTITION BY service, metric ORDER BY recorded_at) as change
  FROM cost_history
)
SELECT * FROM daily_changes
WHERE change > (SELECT AVG(change) * 3 FROM daily_changes);
```

## Best Practices

1. Collect data daily
2. Use rolling averages for smoothing
3. Set alerts for anomalies (>2x normal)
4. Review trends weekly
5. Adjust thresholds based on growth
