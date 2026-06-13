#!/bin/bash
# Supabase CLI helper functions for cost optimization

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Check database size
check_db_size() {
    echo -e "${YELLOW}Checking database size...${NC}"
    psql "$DATABASE_URL" -c "SELECT pg_size_pretty(pg_database_size(current_database()));"
}

# Check active connections
check_connections() {
    echo -e "${YELLOW}Checking active connections...${NC}"
    psql "$DATABASE_URL" -c "SELECT count(*) as active_connections FROM pg_stat_activity;"
}

# Check slow queries
check_slow_queries() {
    echo -e "${YELLOW}Checking slow queries...${NC}"
    psql "$DATABASE_URL" -c "
        SELECT query, calls, total_exec_time, mean_exec_time
        FROM pg_stat_statements 
        ORDER BY total_exec_time DESC 
        LIMIT 10;
    "
}

# Check table bloat
check_table_bloat() {
    echo -e "${YELLOW}Checking table bloat...${NC}"
    psql "$DATABASE_URL" -c "
        SELECT 
            schemaname,
            tablename,
            pg_size_pretty(pg_total_relation_size(schemaname || '.' || tablename)) as total_size,
            n_dead_tup,
            n_live_tup,
            round(n_dead_tup * 100.0 / nullif(n_live_tup + n_dead_tup, 0), 2) as dead_pct
        FROM pg_stat_user_tables
        WHERE n_dead_tup > 1000
        ORDER BY n_dead_tup DESC;
    "
}

# Check index usage
check_index_usage() {
    echo -e "${YELLOW}Checking index usage...${NC}"
    psql "$DATABASE_URL" -c "
        SELECT 
            indexrelid::regclass as index_name,
            relname as table_name,
            idx_scan as times_used,
            pg_size_pretty(pg_relation_size(indexrelid)) as index_size
        FROM pg_stat_user_indexes
        ORDER BY idx_scan ASC;
    "
}

# Main
case "$1" in
    "db-size")
        check_db_size
        ;;
    "connections")
        check_connections
        ;;
    "slow-queries")
        check_slow_queries
        ;;
    "bloat")
        check_table_bloat
        ;;
    "indexes")
        check_index_usage
        ;;
    *)
        echo "Usage: $0 {db-size|connections|slow-queries|bloat|indexes}"
        ;;
esac
