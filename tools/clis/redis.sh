#!/bin/bash
# Redis CLI helper functions for cost optimization

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Check memory usage
check_memory() {
    echo -e "${YELLOW}Checking Redis memory usage...${NC}"
    redis-cli INFO memory | grep -E "used_memory_human|used_memory_peak_human|mem_fragmentation_ratio"
}

# Check key count
check_keys() {
    echo -e "${YELLOW}Checking key count...${NC}"
    redis-cli DBSIZE
}

# Check slow queries
check_slow_queries() {
    echo -e "${YELLOW}Checking slow queries...${NC}"
    redis-cli SLOWLOG GET 10
}

# Check hit rate
check_hit_rate() {
    echo -e "${YELLOW}Checking hit rate...${NC}"
    redis-cli INFO stats | grep -E "keyspace_hits|keyspace_misses"
}

# Find large keys
find_large_keys() {
    echo -e "${YELLOW}Finding large keys...${NC}"
    redis-cli --bigkeys
}

# Check clients
check_clients() {
    echo -e "${YELLOW}Checking connected clients...${NC}"
    redis-cli CLIENT LIST | wc -l
    redis-cli INFO clients | grep connected_clients
}

# Main
case "$1" in
    "memory")
        check_memory
        ;;
    "keys")
        check_keys
        ;;
    "slow-queries")
        check_slow_queries
        ;;
    "hit-rate")
        check_hit_rate
        ;;
    "large-keys")
        find_large_keys
        ;;
    "clients")
        check_clients
        ;;
    *)
        echo "Usage: $0 {memory|keys|slow-queries|hit-rate|large-keys|clients}"
        ;;
esac
