#!/bin/bash
# Query rewrite validation script
# Usage: ./validate.sh <database-type> <connection-string> <query-file>

set -e

# Color definitions
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check arguments
if [ -z "$1" ]; then
    echo -e "${RED}Error: Please provide a database type${NC}"
    echo "Usage: $0 <postgres|sqlite|d1> [connection-string] [query-file]"
    exit 1
fi

DB_TYPE=$1
CONN_STR=${2:-}
QUERY_FILE=${3:-}

echo "=== Query Rewrite Validation ==="
echo "Database type: $DB_TYPE"
echo "Time: $(date)"
echo ""

# Check query file
if [ -z "$QUERY_FILE" ]; then
    echo -e "${YELLOW}No query file provided, will analyze common problem patterns${NC}"
fi

# PostgreSQL validation
if [ "$DB_TYPE" = "postgres" ]; then
    echo -e "${YELLOW}1. Checking SELECT * queries...${NC}"
    if [ ! -z "$QUERY_FILE" ]; then
        SELECT_STAR=$(grep -c "SELECT \*" "$QUERY_FILE" || true)
        echo "Found $SELECT_STAR SELECT * queries"
    fi

    echo -e "${YELLOW}2. Checking N+1 query patterns...${NC}"
    if [ ! -z "$QUERY_FILE" ]; then
        N_PLUS_1=$(grep -c "WHERE.*=.*id" "$QUERY_FILE" || true)
        echo "Found $N_PLUS_1 possible N+1 queries"
    fi

    echo -e "${YELLOW}3. Checking deep pagination...${NC}"
    if [ ! -z "$QUERY_FILE" ]; then
        DEEP_PAGING=$(grep -c "OFFSET" "$QUERY_FILE" || true)
        echo "Found $DEEP_PAGING OFFSET queries"
    fi

# SQLite/D1 validation
elif [ "$DB_TYPE" = "sqlite" ] || [ "$DB_TYPE" = "d1" ]; then
    echo -e "${YELLOW}1. Checking query plans...${NC}"
    if [ ! -z "$QUERY_FILE" ] && [ ! -z "$CONN_STR" ]; then
        while IFS= read -r query; do
            if [ ! -z "$query" ]; then
                echo "Query: $query"
                if [ "$DB_TYPE" = "d1" ]; then
                    wrangler d1 execute "$CONN_STR" --command "EXPLAIN QUERY PLAN $query"
                else
                    sqlite3 "$CONN_STR" "EXPLAIN QUERY PLAN $query"
                fi
            fi
        done < "$QUERY_FILE"
    fi
fi

# Generate recommendations
echo ""
echo -e "${YELLOW}4. Optimization recommendations:${NC}"

echo "SELECT * optimization:"
echo "  - Only select needed fields"
echo "  - Avoid SELECT DISTINCT (unless necessary)"

echo "N+1 query optimization:"
echo "  - Use IN/ANY for batch queries"
echo "  - Use JOIN instead of loops"

echo "Subquery optimization:"
echo "  - IN → EXISTS (existence check)"
echo "  - Correlated subquery → JOIN"
echo "  - Scalar subquery → Window function"

echo "Deep pagination optimization:"
echo "  - Use cursor-based pagination"
echo "  - Use keyset pagination"
echo "  - Avoid OFFSET for deep pagination"

echo ""
echo "=== Validation Complete ==="
