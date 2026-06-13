#!/bin/bash
# Index optimization validation script
# Usage: ./validate.sh <database-type> <connection-string>

set -e

# Color definitions
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check arguments
if [ -z "$1" ]; then
    echo -e "${RED}Error: Please provide a database type${NC}"
    echo "Usage: $0 <postgres|sqlite|d1> [connection-string]"
    exit 1
fi

DB_TYPE=$1
CONN_STR=${2:-}

echo "=== Index Optimization Validation ==="
echo "Database type: $DB_TYPE"
echo "Time: $(date)"
echo ""

# PostgreSQL validation
if [ "$DB_TYPE" = "postgres" ]; then
    echo -e "${YELLOW}1. Checking psql...${NC}"
    if ! command -v psql &> /dev/null; then
        echo -e "${RED}Error: psql is not installed${NC}"
        exit 1
    fi
    echo -e "${GREEN}✓ psql is installed${NC}"

    # Check connection
    echo -e "${YELLOW}2. Checking connection...${NC}"
    if [ -z "$CONN_STR" ]; then
        CONN_STR="postgresql://localhost:5432/postgres"
    fi
    
    if ! psql "$CONN_STR" -c "SELECT 1" &>/dev/null; then
        echo -e "${RED}Error: Unable to connect to database${NC}"
        exit 1
    fi
    echo -e "${GREEN}✓ Connection successful${NC}"

    # Check missing indexes
    echo -e "${YELLOW}3. Checking missing indexes...${NC}"
    psql "$CONN_STR" -c "
        SELECT 
            schemaname,
            tablename,
            seq_scan,
            seq_tup_read,
            idx_scan
        FROM pg_stat_user_tables 
        WHERE seq_scan > 100
        ORDER BY seq_tup_read DESC
        LIMIT 10;
    "

    # Check unused indexes
    echo -e "${YELLOW}4. Checking unused indexes...${NC}"
    psql "$CONN_STR" -c "
        SELECT 
            schemaname,
            tablename,
            indexname,
            idx_scan,
            pg_size_pretty(pg_relation_size(indexrelid)) as size
        FROM pg_stat_user_indexes 
        WHERE idx_scan = 0
        ORDER BY pg_relation_size(indexrelid) DESC
        LIMIT 10;
    "

# SQLite/D1 validation
elif [ "$DB_TYPE" = "sqlite" ] || [ "$DB_TYPE" = "d1" ]; then
    echo -e "${YELLOW}1. Checking sqlite3/wrangler...${NC}"
    
    if [ "$DB_TYPE" = "d1" ]; then
        if ! command -v wrangler &> /dev/null; then
            echo -e "${RED}Error: wrangler is not installed${NC}"
            exit 1
        fi
        echo -e "${GREEN}✓ wrangler is installed${NC}"
    else
        if ! command -v sqlite3 &> /dev/null; then
            echo -e "${RED}Error: sqlite3 is not installed${NC}"
            exit 1
        fi
        echo -e "${GREEN}✓ sqlite3 is installed${NC}"
    fi

    # Check indexes
    echo -e "${YELLOW}2. Checking indexes...${NC}"
    if [ "$DB_TYPE" = "d1" ]; then
        DB_NAME=${CONN_STR:-"production"}
        wrangler d1 execute "$DB_NAME" --command "SELECT name, tbl_name FROM sqlite_master WHERE type='index' AND sql IS NOT NULL"
    else
        sqlite3 "$CONN_STR" "SELECT name, tbl_name FROM sqlite_master WHERE type='index' AND sql IS NOT NULL"
    fi

    # Check table info
    echo -e "${YELLOW}3. Checking table info...${NC}"
    if [ "$DB_TYPE" = "d1" ]; then
        wrangler d1 execute "$DB_NAME" --command "SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%'"
    else
        sqlite3 "$CONN_STR" "SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%'"
    fi
fi

# Generate recommendations
echo ""
echo -e "${YELLOW}4. Optimization recommendations:${NC}"

if [ "$DB_TYPE" = "postgres" ]; then
    echo "- Check seq_scan in pg_stat_user_tables"
    echo "- Add indexes for tables with frequent full table scans"
    echo "- Remove unused indexes where idx_scan = 0"
    echo "- Run ANALYZE regularly to update statistics"
elif [ "$DB_TYPE" = "d1" ]; then
    echo "- Ensure foreign key fields have indexes"
    echo "- Use EXPLAIN QUERY PLAN to analyze queries"
    echo "- Avoid SCAN TABLE (full table scan)"
    echo "- Use correlated subqueries instead of JOIN + GROUP BY"
else
    echo "- Check indexes in sqlite_master"
    echo "- Use EXPLAIN QUERY PLAN to analyze queries"
    echo "- Run ANALYZE regularly to update statistics"
fi

echo ""
echo "=== Validation Complete ==="
