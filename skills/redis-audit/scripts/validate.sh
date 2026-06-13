#!/bin/bash
# Redis cost optimization validation script
# Usage: ./validate.sh [host] [port]

set -e

# Color definitions
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Default parameters
HOST=${1:-localhost}
PORT=${2:-6379}

echo "=== Redis Cost Optimization Validation ==="
echo "Address: $HOST:$PORT"
echo "Time: $(date)"
echo ""

# 1. Check if redis-cli is installed
echo -e "${YELLOW}1. Checking redis-cli...${NC}"
if ! command -v redis-cli &> /dev/null; then
    echo -e "${RED}Error: redis-cli is not installed${NC}"
    exit 1
fi
echo -e "${GREEN}✓ redis-cli is installed${NC}"

# 2. Check connection
echo -e "${YELLOW}2. Checking connection...${NC}"
if ! redis-cli -h $HOST -p $PORT ping 2>/dev/null | grep -q "PONG"; then
    echo -e "${RED}Error: Unable to connect to Redis${NC}"
    exit 1
fi
echo -e "${GREEN}✓ Connection successful${NC}"

# 3. Get memory info
echo -e "${YELLOW}3. Getting memory info...${NC}"
redis-cli -h $HOST -p $PORT INFO memory | grep -E "used_memory_human|used_memory_peak_human|mem_fragmentation_ratio"

# 4. Get connection info
echo -e "${YELLOW}4. Getting connection info...${NC}"
redis-cli -h $HOST -p $PORT INFO clients | grep -E "connected_clients|blocked_clients"

# 5. Get key statistics
echo -e "${YELLOW}5. Getting key statistics...${NC}"
DBSIZE=$(redis-cli -h $HOST -p $PORT DBSIZE | awk '{print $2}')
echo "Total keys: $DBSIZE"

# 6. Check large keys
echo -e "${YELLOW}6. Checking large keys...${NC}"
redis-cli -h $HOST -p $PORT --bigkeys --no-auth-warning 2>/dev/null | tail -20

# 7. Check slow queries
echo -e "${YELLOW}7. Checking slow queries...${NC}"
redis-cli -h $HOST -p $PORT SLOWLOG GET 5 2>/dev/null

# 8. Check configuration
echo -e "${YELLOW}8. Checking configuration...${NC}"
MAXMEMORY=$(redis-cli -h $HOST -p $PORT CONFIG GET maxmemory | tail -1)
MAXMEMORY_POLICY=$(redis-cli -h $HOST -p $PORT CONFIG GET maxmemory-policy | tail -1)
echo "maxmemory: $MAXMEMORY"
echo "maxmemory-policy: $MAXMEMORY_POLICY"

if [ "$MAXMEMORY_POLICY" = "noeviction" ]; then
    echo -e "${RED}⚠️ Eviction policy is noeviction, consider switching to allkeys-lru${NC}"
fi

# 9. Generate recommendations
echo ""
echo -e "${YELLOW}9. Optimization recommendations:${NC}"

if [ "$MAXMEMORY_POLICY" = "noeviction" ]; then
    echo "- Set eviction policy: CONFIG SET maxmemory-policy allkeys-lru"
fi

echo "- Set TTL for all keys"
echo "- Avoid using KEYS command, use SCAN instead"
echo "- Use Pipeline for batch operations"
echo "- Avoid large keys, split into smaller keys"

echo ""
echo "=== Validation Complete ==="
