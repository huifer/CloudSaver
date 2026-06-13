#!/bin/bash
# Cloudflare CLI helper functions for cost optimization

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Check Workers usage
check_workers() {
    echo -e "${YELLOW}Checking Workers usage...${NC}"
    wrangler analytics
}

# Check D1 databases
check_d1() {
    echo -e "${YELLOW}Checking D1 databases...${NC}"
    wrangler d1 list
}

# Check D1 query performance
check_d1_queries() {
    local db_name=$1
    if [ -z "$db_name" ]; then
        echo "Usage: $0 d1-queries <database_name>"
        return 1
    fi
    
    echo -e "${YELLOW}Checking D1 query plans...${NC}"
    wrangler d1 execute "$db_name" --command "
        SELECT name, sql FROM sqlite_master WHERE type='table';
    "
}

# Check KV namespaces
check_kv() {
    echo -e "${YELLOW}Checking KV namespaces...${NC}"
    wrangler kv:namespace list
}

# Check R2 buckets
check_r2() {
    echo -e "${YELLOW}Checking R2 buckets...${NC}"
    wrangler r2 bucket list
}

# Main
case "$1" in
    "workers")
        check_workers
        ;;
    "d1")
        check_d1
        ;;
    "d1-queries")
        check_d1_queries "$2"
        ;;
    "kv")
        check_kv
        ;;
    "r2")
        check_r2
        ;;
    *)
        echo "Usage: $0 {workers|d1|d1-queries|kv|r2}"
        ;;
esac
