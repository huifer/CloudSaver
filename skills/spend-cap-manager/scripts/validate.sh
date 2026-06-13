#!/bin/bash
# Spend Cap management validation script
# Usage: ./validate.sh [org-id]

set -e

# Color definitions
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

ORG_ID=${1:-$SUPABASE_ORG_ID}

echo "=== Spend Cap Management Validation ==="
echo "Organization ID: ${ORG_ID:-N/A}"
echo "Time: $(date)"
echo ""

# 1. Check environment variables
echo -e "${YELLOW}1. Checking environment variables...${NC}"
if [ -z "$SUPABASE_ACCESS_TOKEN" ]; then
    echo -e "${RED}Error: Please set the SUPABASE_ACCESS_TOKEN environment variable${NC}"
    exit 1
fi
echo -e "${GREEN}✓ SUPABASE_ACCESS_TOKEN is set${NC}"

# 2. Fetch organization info
echo -e "${YELLOW}2. Fetching organization info...${NC}"
if [ ! -z "$ORG_ID" ]; then
    ORG_INFO=$(curl -s "https://api.supabase.com/v1/orgs/$ORG_ID" \
        -H "Authorization: Bearer $SUPABASE_ACCESS_TOKEN" 2>/dev/null || echo "Unable to fetch")
    
    if echo "$ORG_INFO" | grep -q "error"; then
        echo -e "${RED}Unable to fetch organization info${NC}"
    else
        echo -e "${GREEN}✓ Organization info fetched successfully${NC}"
        
        # Check Spend Cap
        SPEND_CAP=$(echo "$ORG_INFO" | jq -r '.spend_cap // "unknown"')
        echo "Spend Cap status: $SPEND_CAP"
        
        if [ "$SPEND_CAP" = "true" ]; then
            echo -e "${GREEN}✓ Spend Cap is enabled${NC}"
        elif [ "$SPEND_CAP" = "false" ]; then
            echo -e "${RED}⚠️ Spend Cap is not enabled${NC}"
            echo "Recommendation: Enable it in Organization > Billing > Cost Control"
        fi
    fi
else
    echo -e "${YELLOW}No organization ID provided, skipping check${NC}"
fi

# 3. Fetch usage
echo -e "${YELLOW}3. Fetching usage...${NC}"
if [ ! -z "$ORG_ID" ]; then
    PROJECTS=$(curl -s "https://api.supabase.com/v1/projects" \
        -H "Authorization: Bearer $SUPABASE_ACCESS_TOKEN" 2>/dev/null || echo "Unable to fetch")
    
    if echo "$PROJECTS" | grep -q "error"; then
        echo -e "${RED}Unable to fetch project list${NC}"
    else
        echo -e "${GREEN}✓ Project list fetched successfully${NC}"
        
        # Iterate through projects
        for PROJECT in $(echo "$PROJECTS" | jq -r '.[].id'); do
            echo "Project: $PROJECT"
            
            USAGE=$(curl -s "https://api.supabase.com/v1/projects/$PROJECT/usage" \
                -H "Authorization: Bearer $SUPABASE_ACCESS_TOKEN" 2>/dev/null || echo "Unable to fetch")
            
            if ! echo "$USAGE" | grep -q "error"; then
                DB_SIZE=$(echo $USAGE | jq -r '.db_size_bytes // 0')
                EGRESS=$(echo $USAGE | jq -r '.egress_bytes // 0')
                AUTH_MAU=$(echo $USAGE | jq -r '.auth_mau // 0')
                
                echo "  Database: $(numfmt --to=iec $DB_SIZE) / 8GB"
                echo "  Egress: $(numfmt --to=iec $EGRESS) / 250GB"
                echo "  Auth MAU: $AUTH_MAU / 100K"
            fi
        done
    fi
fi

# 4. Check Cloudflare
echo -e "${YELLOW}4. Checking Cloudflare...${NC}"
if [ ! -z "$CF_API_TOKEN" ]; then
    if command -v wrangler &> /dev/null; then
        echo -e "${GREEN}✓ wrangler is installed${NC}"
        
        # List Workers
        WORKERS=$(wrangler workers list 2>/dev/null || echo "Unable to fetch")
        echo "Workers:"
        echo "$WORKERS"
    else
        echo -e "${YELLOW}wrangler is not installed${NC}"
    fi
else
    echo -e "${YELLOW}CF_API_TOKEN not set, skipping check${NC}"
fi

# 5. Generate recommendations
echo ""
echo -e "${YELLOW}5. Management recommendations:${NC}"

echo "Supabase:"
echo "  - Ensure Spend Cap is enabled"
echo "  - Check usage regularly"
echo "  - Clean up old data to free space"

echo "Cloudflare:"
echo "  - Configure alert thresholds"
echo "  - Implement rate limiting"
echo "  - Use caching to reduce calls"

echo "Redis:"
echo "  - Set maxmemory"
echo "  - Configure eviction policy"
echo "  - Monitor memory usage"

echo ""
echo "=== Validation Complete ==="
