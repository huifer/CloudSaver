#!/bin/bash
# Cloudflare cost optimization validation script
# Usage: ./validate.sh [zone-id]

set -e

# Color definitions
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check environment variables
if [ -z "$CF_API_TOKEN" ]; then
    echo -e "${RED}Error: Please set the CF_API_TOKEN environment variable${NC}"
    exit 1
fi

ZONE_ID=${1:-$CF_ZONE_ID}

echo "=== Cloudflare Cost Optimization Validation ==="
echo "Zone ID: ${ZONE_ID:-N/A}"
echo "Time: $(date)"
echo ""

# 1. Check if wrangler is installed
echo -e "${YELLOW}1. Checking wrangler...${NC}"
if ! command -v wrangler &> /dev/null; then
    echo -e "${RED}Error: wrangler is not installed${NC}"
    echo "Please run: npm install -g wrangler"
    exit 1
fi
echo -e "${GREEN}✓ wrangler is installed${NC}"

# 2. List Workers
echo -e "${YELLOW}2. Listing Workers...${NC}"
WORKERS=$(wrangler workers list 2>/dev/null || echo "Unable to fetch Workers list")
echo "$WORKERS"

# 3. List D1 databases
echo -e "${YELLOW}3. Listing D1 databases...${NC}"
D1_DBS=$(wrangler d1 list 2>/dev/null || echo "Unable to fetch D1 list")
echo "$D1_DBS"

# 4. List KV namespaces
echo -e "${YELLOW}4. Listing KV namespaces...${NC}"
KV_NS=$(wrangler kv:namespace list 2>/dev/null || echo "Unable to fetch KV list")
echo "$KV_NS"

# 5. List R2 buckets
echo -e "${YELLOW}5. Listing R2 buckets...${NC}"
R2_BUCKETS=$(wrangler r2 bucket list 2>/dev/null || echo "Unable to fetch R2 list")
echo "$R2_BUCKETS"

# 6. Check D1 indexes
echo -e "${YELLOW}6. Checking D1 indexes...${NC}"
if echo "$D1_DBS" | grep -q "production"; then
    DB_NAME=$(echo "$D1_DBS" | grep "production" | awk '{print $1}')
    echo "Checking database: $DB_NAME"
    
    INDEXES=$(wrangler d1 execute "$DB_NAME" --command "SELECT name, tbl_name FROM sqlite_master WHERE type='index' AND sql IS NOT NULL" 2>/dev/null || echo "Unable to fetch indexes")
    echo "Existing indexes:"
    echo "$INDEXES"
fi

# 7. Generate recommendations
echo ""
echo -e "${YELLOW}7. Optimization recommendations:${NC}"

# Check Workers caching
echo "Workers:"
echo "  - Enable Cache API caching"
echo "  - Use Smart Placement to optimize latency"

# Check D1 indexes
echo "D1:"
echo "  - Ensure foreign key fields have indexes"
echo "  - Use correlated subqueries instead of JOIN + GROUP BY"
echo "  - Add LIMIT to enforce pagination"

# Check KV caching
echo "KV:"
echo "  - Use local caching to reduce reads"
echo "  - Set appropriate TTL"

echo ""
echo "=== Validation Complete ==="
