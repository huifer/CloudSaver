#!/bin/bash
# D1 cost optimization validation script
# Usage: ./validate.sh <database-name>

set -e

# Color definitions
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check arguments
if [ -z "$1" ]; then
    echo -e "${RED}Error: Please provide a database name${NC}"
    echo "Usage: $0 <database-name>"
    exit 1
fi

DATABASE=$1

echo "=== D1 Cost Optimization Validation ==="
echo "Database: $DATABASE"
echo "Time: $(date)"
echo ""

# 1. Check if database exists
echo -e "${YELLOW}1. Checking database...${NC}"
if ! wrangler d1 list | grep -q "$DATABASE"; then
    echo -e "${RED}Error: Database $DATABASE does not exist${NC}"
    exit 1
fi
echo -e "${GREEN}✓ Database exists${NC}"

# 2. Check table structure
echo -e "${YELLOW}2. Checking table structure...${NC}"
TABLES=$(wrangler d1 execute "$DATABASE" --command "SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%'" 2>/dev/null | grep -v "^name$")
echo "Tables found: $TABLES"

# 3. Check indexes
echo -e "${YELLOW}3. Checking indexes...${NC}"
INDEXES=$(wrangler d1 execute "$DATABASE" --command "SELECT name, tbl_name FROM sqlite_master WHERE type='index' AND sql IS NOT NULL" 2>/dev/null)
echo "Existing indexes:"
echo "$INDEXES"

# 4. Check missing indexes (foreign key fields)
echo -e "${YELLOW}4. Checking missing indexes...${NC}"
MISSING_INDEXES=()

# Check offers table campaign_id field
if echo "$TABLES" | grep -q "offers"; then
    if ! echo "$INDEXES" | grep -q "idx_offers_campaign_id"; then
        MISSING_INDEXES+=("idx_offers_campaign_id")
    fi
fi

# Check campaigns table created_at field
if echo "$TABLES" | grep -q "campaigns"; then
    if ! echo "$INDEXES" | grep -q "idx_campaigns_created_at"; then
        MISSING_INDEXES+=("idx_campaigns_created_at")
    fi
fi

if [ ${#MISSING_INDEXES[@]} -eq 0 ]; then
    echo -e "${GREEN}✓ All required indexes exist${NC}"
else
    echo -e "${RED}✗ Found ${#MISSING_INDEXES[@]} missing indexes:${NC}"
    for idx in "${MISSING_INDEXES[@]}"; do
        echo "  - $idx"
    done
fi

# 5. Analyze query plans
echo -e "${YELLOW}5. Analyzing query plans...${NC}"

# Test campaigns list query
if echo "$TABLES" | grep -q "campaigns"; then
    echo "Campaigns list query:"
    wrangler d1 execute "$DATABASE" --command "EXPLAIN QUERY PLAN SELECT * FROM campaigns ORDER BY created_at DESC LIMIT 20" 2>/dev/null
fi

# 6. Check table row counts
echo -e "${YELLOW}6. Checking table row counts...${NC}"
for table in $TABLES; do
    COUNT=$(wrangler d1 execute "$DATABASE" --command "SELECT COUNT(*) FROM $table" 2>/dev/null | tail -1)
    echo "  $table: $COUNT rows"
done

# 7. Generate recommendations
echo ""
echo -e "${YELLOW}7. Optimization recommendations:${NC}"

if [ ${#MISSING_INDEXES[@]} -gt 0 ]; then
    echo -e "${RED}Indexes need to be added:${NC}"
    for idx in "${MISSING_INDEXES[@]}"; do
        if [ "$idx" = "idx_offers_campaign_id" ]; then
            echo "  CREATE INDEX idx_offers_campaign_id ON offers(campaign_id);"
        elif [ "$idx" = "idx_campaigns_created_at" ]; then
            echo "  CREATE INDEX idx_campaigns_created_at ON campaigns(created_at DESC);"
        fi
    done
fi

echo ""
echo "=== Validation Complete ==="
