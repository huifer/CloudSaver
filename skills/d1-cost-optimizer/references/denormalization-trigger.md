# Case: Denormalization with SQLite Triggers

## Problem

Frequent COUNT queries on related tables consume excessive Row Reads.

```sql
-- Runs 100,000 times/day
SELECT c.*, COUNT(o.id) as offer_count
FROM campaigns c
LEFT JOIN offers o ON o.campaign_id = c.id
GROUP BY c.id;
```

## Solution

Denormalize the count into the parent table using triggers.

### Step 1: Add Counter Column

```sql
ALTER TABLE campaigns ADD COLUMN offer_count INTEGER DEFAULT 0;
```

### Step 2: Create Triggers

```sql
-- Increment on INSERT
CREATE TRIGGER trg_increment_offer_count 
AFTER INSERT ON offers
BEGIN
    UPDATE campaigns SET offer_count = offer_count + 1 WHERE id = NEW.campaign_id;
END;

-- Decrement on DELETE
CREATE TRIGGER trg_decrement_offer_count 
AFTER DELETE ON offers
BEGIN
    UPDATE campaigns SET offer_count = offer_count - 1 WHERE id = OLD.campaign_id;
END;
```

### Step 3: Simplified Query

```sql
SELECT * FROM campaigns ORDER BY created_at DESC LIMIT 20;
```

## Benchmark

| Metric | Before (JOIN+COUNT) | After (Denormalized) | Improvement |
|--------|---------------------|----------------------|-------------|
| Row Reads | 1,000,000+ | 20 | 99.998% |
| Query Time | 2500ms | 2ms | 99.92% |

## Trade-offs

**Pros:**
- Eliminates COUNT queries entirely
- O(1) read performance
- Perfect for read-heavy workloads (100:1 read/write ratio)

**Cons:**
- Slight write overhead (trigger execution)
- Potential consistency lag (minimal in SQLite)
- Not suitable for write-heavy workloads

## When to Use

- Read/write ratio > 10:1
- COUNT queries are frequent
- Real-time consistency not critical
