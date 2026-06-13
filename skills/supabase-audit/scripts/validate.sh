#!/bin/bash
# Supabase cost optimization validation script
# Usage: ./validate.sh <project-ref>

set -e

# Color definitions
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check arguments
if [ -z "$1" ]; then
    echo -e "${RED}Error: Please provide a project ID${NC}"
    echo "Usage: $0 <project-ref>"
    exit 1
fi

PROJECT_REF=$1

# Check environment variables
if [ -z "$SUPABASE_ACCESS_TOKEN" ]; then
    echo -e "${RED}Error: Please set the SUPABASE_ACCESS_TOKEN environment variable${NC}"
    exit 1
fi

echo "=== Supabase Cost Optimization Validation ==="
echo "Project ID: $PROJECT_REF"
echo "Time: $(date)"
echo ""

# 1. Fetch project info
echo -e "${YELLOW}1. Fetching project info...${NC}"
PROJECT_INFO=$(curl -s "https://api.supabase.com/v1/projects/$PROJECT_REF" \
    -H "Authorization: Bearer $SUPABASE_ACCESS_TOKEN")

if echo "$PROJECT_INFO" | grep -q "error"; then
    echo -e "${RED}Error: Unable to fetch project info${NC}"
    echo "$PROJECT_INFO"
    exit 1
fi

echo -e "${GREEN}✓ Project info fetched successfully${NC}"

# 2. Fetch usage
echo -e "${YELLOW}2. Fetching usage...${NC}"
USAGE=$(curl -s "https://api.supabase.com/v1/projects/$PROJECT_REF/usage" \
    -H "Authorization: Bearer $SUPABASE_ACCESS_TOKEN")

DB_SIZE=$(echo $USAGE | jq -r '.db_size_bytes // 0')
EGRESS=$(echo $USAGE | jq -r '.egress_bytes // 0')
AUTH_MAU=$(echo $USAGE | jq -r '.auth_mau // 0')
STORAGE_SIZE=$(echo $USAGE | jq -r '.storage_size_bytes // 0')

echo "Database size: $(numfmt --to=iec $DB_SIZE)"
echo "Egress: $(numfmt --to=iec $EGRESS)"
echo "Auth MAU: $AUTH_MAU"
echo "Storage size: $(numfmt --to=iec $STORAGE_SIZE)"

# 3. Check quota usage
echo -e "${YELLOW}3. Checking quota usage...${NC}"

# Pro plan quotas
DB_LIMIT=$((8 * 1024 * 1024 * 1024))  # 8GB
EGRESS_LIMIT=$((250 * 1024 * 1024 * 1024))  # 250GB
AUTH_LIMIT=100000
STORAGE_LIMIT=$((100 * 1024 * 1024 * 1024))  # 100GB

DB_PCT=$((DB_SIZE * 100 / DB_LIMIT))
EGRESS_PCT=$((EGRESS * 100 / EGRESS_LIMIT))
AUTH_PCT=$((AUTH_MAU * 100 / AUTH_LIMIT))
STORAGE_PCT=$((STORAGE_SIZE * 100 / STORAGE_LIMIT))

echo "Database: ${DB_PCT}%"
echo "Egress: ${EGRESS_PCT}%"
echo "Auth MAU: ${AUTH_PCT}%"
echo "Storage: ${STORAGE_PCT}%"

# 4. Check warnings
echo -e "${YELLOW}4. Checking warnings...${NC}"
WARNINGS=0

if [ $DB_PCT -ge 75 ]; then
    echo -e "${RED}⚠️ Database usage exceeds 75%${NC}"
    WARNINGS=$((WARNINGS + 1))
fi

if [ $EGRESS_PCT -ge 80 ]; then
    echo -e "${RED}⚠️ Egress exceeds 80%${NC}"
    WARNINGS=$((WARNINGS + 1))
fi

if [ $AUTH_PCT -ge 80 ]; then
    echo -e "${RED}⚠️ Auth MAU exceeds 80%${NC}"
    WARNINGS=$((WARNINGS + 1))
fi

if [ $WARNINGS -eq 0 ]; then
    echo -e "${GREEN}✓ All metrics are within safe range${NC}"
fi

# 5. Generate recommendations
echo ""
echo -e "${YELLOW}5. Optimization recommendations:${NC}"

if [ $DB_PCT -ge 75 ]; then
    echo "- Clean up old data to free database space"
    echo "- Run VACUUM to clean up dead tuples"
fi

if [ $EGRESS_PCT -ge 80 ]; then
    echo "- Enable CDN caching to reduce egress"
    echo "- Compress images and static assets"
fi

if [ $AUTH_PCT -ge 80 ]; then
    echo "- Clean up unused user accounts"
fi

echo ""
echo "=== Validation Complete ==="
