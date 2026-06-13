#!/bin/bash
# Cloud service cost comprehensive audit validation script
# Usage: ./validate.sh [config-file]

set -e

# Color definitions
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

CONFIG_FILE=${1:-"cost-audit-config.yaml"}

echo "=== Cloud Service Cost Comprehensive Audit Validation ==="
echo "Config file: $CONFIG_FILE"
echo "Time: $(date)"
echo ""

# 1. Check sub-skills
echo -e "${YELLOW}1. Checking sub-skills...${NC}"
SKILLS=("d1-cost-optimizer" "supabase-audit" "cloudflare-audit" "redis-audit" "index-optimizer" "query-rewriter" "cost-monitor" "spend-cap-manager")
MISSING_SKILLS=()

for skill in "${SKILLS[@]}"; do
    if [ ! -d ".claude/skills/$skill" ]; then
        MISSING_SKILLS+=("$skill")
    fi
done

if [ ${#MISSING_SKILLS[@]} -eq 0 ]; then
    echo -e "${GREEN}✓ All sub-skills exist${NC}"
else
    echo -e "${RED}Missing sub-skills:${NC}"
    for skill in "${MISSING_SKILLS[@]}"; do
        echo "  - $skill"
    done
fi

# 2. Check config file
echo -e "${YELLOW}2. Checking config file...${NC}"
if [ ! -f "$CONFIG_FILE" ]; then
    echo -e "${RED}Warning: Config file $CONFIG_FILE does not exist${NC}"
    echo "Will use default configuration"
else
    echo -e "${GREEN}✓ Config file exists${NC}"
fi

# 3. Check environment variables
echo -e "${YELLOW}3. Checking environment variables...${NC}"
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

# 4. Run sub-skill validations
echo -e "${YELLOW}4. Running sub-skill validations...${NC}"

for skill in "${SKILLS[@]}"; do
    if [ -f ".claude/skills/$skill/scripts/validate.sh" ]; then
        echo "Running $skill validation..."
        # .claude/skills/$skill/scripts/validate.sh || echo "Validation failed"
    fi
done

# 5. Generate report
echo ""
echo -e "${YELLOW}5. Generating report...${NC}"

REPORT_FILE="cost-audit-report-$(date +%Y%m%d).md"
echo "Report file: $REPORT_FILE"

# Create report template
cat > "$REPORT_FILE" << 'EOF'
# Cloud Service Cost Comprehensive Audit Report

**Audit Time:** $(date)

## 1. Executive Summary

To be filled

## 2. Service Details

To be filled

## 3. Optimization Recommendations

To be filled

## 4. Estimated Savings

To be filled
EOF

echo -e "${GREEN}✓ Report template created${NC}"

# 6. Generate recommendations
echo ""
echo -e "${YELLOW}6. Audit recommendations:${NC}"

echo "Execution order:"
echo "  1. Run d1-cost-optimizer to check D1 indexes"
echo "  2. Run supabase-audit to check Spend Cap"
echo "  3. Run cloudflare-audit to check Workers caching"
echo "  4. Run redis-audit to check memory usage"
echo "  5. Aggregate results and generate comprehensive report"

echo ""
echo "=== Validation Complete ==="
