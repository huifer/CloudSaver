#!/bin/bash
# Cost monitoring validation script
# Usage: ./validate.sh [config-file]

set -e

# Color definitions
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

CONFIG_FILE=${1:-"cost-alerts.yaml"}

echo "=== Cost Monitoring Validation ==="
echo "Config file: $CONFIG_FILE"
echo "Time: $(date)"
echo ""

# 1. Check config file
echo -e "${YELLOW}1. Checking config file...${NC}"
if [ ! -f "$CONFIG_FILE" ]; then
    echo -e "${RED}Warning: Config file $CONFIG_FILE does not exist${NC}"
    echo "Will use default configuration"
else
    echo -e "${GREEN}✓ Config file exists${NC}"
fi

# 2. Check environment variables
echo -e "${YELLOW}2. Checking environment variables...${NC}"
ENV_VARS=("SUPABASE_ACCESS_TOKEN" "CF_API_TOKEN" "REDIS_HOST")
MISSING_VARS=()

for var in "${ENV_VARS[@]}"; do
    if [ -z "${!var}" ]; then
        MISSING_VARS+=("$var")
    fi
done

if [ ${#MISSING_VARS[@]} -eq 0 ]; then
    echo -e "${GREEN}✓ All environment variables are set${NC}"
else
    echo -e "${RED}Missing environment variables:${NC}"
    for var in "${MISSING_VARS[@]}"; do
        echo "  - $var"
    done
fi

# 3. Check Supabase
echo -e "${YELLOW}3. Checking Supabase...${NC}"
if [ ! -z "$SUPABASE_ACCESS_TOKEN" ]; then
    # Fetch usage
    USAGE=$(curl -s "https://api.supabase.com/v1/projects" \
        -H "Authorization: Bearer $SUPABASE_ACCESS_TOKEN" 2>/dev/null || echo "Unable to fetch")
    
    if echo "$USAGE" | grep -q "error"; then
        echo -e "${RED}Unable to fetch Supabase info${NC}"
    else
        echo -e "${GREEN}✓ Supabase connection successful${NC}"
    fi
else
    echo -e "${YELLOW}Skipping Supabase check (token not set)${NC}"
fi

# 4. Check Cloudflare
echo -e "${YELLOW}4. Checking Cloudflare...${NC}"
if [ ! -z "$CF_API_TOKEN" ]; then
    # Fetch account info
    CF_INFO=$(curl -s "https://api.cloudflare.com/client/v4/accounts" \
        -H "Authorization: Bearer $CF_API_TOKEN" 2>/dev/null || echo "Unable to fetch")
    
    if echo "$CF_INFO" | grep -q "error"; then
        echo -e "${RED}Unable to fetch Cloudflare info${NC}"
    else
        echo -e "${GREEN}✓ Cloudflare connection successful${NC}"
    fi
else
    echo -e "${YELLOW}Skipping Cloudflare check (token not set)${NC}"
fi

# 5. Check Redis
echo -e "${YELLOW}5. Checking Redis...${NC}"
if [ ! -z "$REDIS_HOST" ]; then
    if command -v redis-cli &> /dev/null; then
        if redis-cli -h "$REDIS_HOST" ping 2>/dev/null | grep -q "PONG"; then
            echo -e "${GREEN}✓ Redis connection successful${NC}"
        else
            echo -e "${RED}Unable to connect to Redis${NC}"
        fi
    else
        echo -e "${YELLOW}redis-cli is not installed${NC}"
    fi
else
    echo -e "${YELLOW}Skipping Redis check (host not set)${NC}"
fi

# 6. Generate recommendations
echo ""
echo -e "${YELLOW}6. Monitoring recommendations:${NC}"

echo "Configure alert thresholds:"
echo "  - Supabase Database: 75% warning, 90% critical"
echo "  - Cloudflare Workers: 80% warning, 90% critical"
echo "  - Redis Memory: 80% warning, 90% critical"

echo "Set up notification channels:"
echo "  - Slack Webhook"
echo "  - Email notifications"
echo "  - Webhook callbacks"

echo "Regular monitoring:"
echo "  - Daily usage checks"
echo "  - Weekly report generation"
echo "  - Monthly comprehensive audit"

echo ""
echo "=== Validation Complete ==="
