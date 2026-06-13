# Supabase

Open source Firebase alternative with PostgreSQL database, Auth, Storage, and Edge Functions.

## Capabilities

| Integration | Available | Notes |
|-------------|-----------|-------|
| REST API | ✓ | Management API for project management |
| GraphQL | ✓ | Via pg_graphql extension |
| CLI | ✓ | `supabase` CLI for local development |
| SDK | ✓ | Official SDKs for JS, Python, Dart, etc. |

## Authentication

- **Type**: API Key / Access Token
- **Header**: `Authorization: Bearer <access_token>`
- **Keys**: `anon` (public), `service_role` (server), Management API token

## Common Agent Operations

### Get Project Usage

```bash
GET https://api.supabase.com/v1/projects/{ref}/usage
Authorization: Bearer <access_token>
```

Response includes:
- `db_size_bytes`: Database size
- `egress_bytes`: Egress traffic
- `auth_mau`: Monthly active users
- `storage_size_bytes`: Storage size
- `edge_function_invocations`: Function calls

### List Projects

```bash
GET https://api.supabase.com/v1/projects
Authorization: Bearer <access_token>
```

### Get Database Health

```sql
-- Check database size
SELECT pg_database_size(current_database());

-- Check active connections
SELECT count(*) FROM pg_stat_activity;

-- Check slow queries
SELECT query, calls, total_exec_time 
FROM pg_stat_statements 
ORDER BY total_exec_time DESC LIMIT 10;
```

## CLI Commands

```bash
# Login
supabase login

# Link project
supabase link --project-ref <ref>

# Run migrations
supabase db push

# Start local development
supabase start
```

## Environment Variables

```bash
SUPABASE_URL=https://<ref>.supabase.co
SUPABASE_ANON_KEY=<anon_key>
SUPABASE_SERVICE_ROLE_KEY=<service_role_key>
SUPABASE_ACCESS_TOKEN=<management_api_token>
```

## Cost Optimization Tips

1. **Enable Spend Cap**: Dashboard → Organization → Billing
2. **Use Connection Pooling**: Port 6543 (Transaction mode)
3. **Optimize Queries**: Use `EXPLAIN ANALYZE`
4. **Monitor Auth MAU**: Track monthly active users
5. **Clean Storage**: Remove unused files

## Related Skills

- `supabase-audit`: Comprehensive Supabase cost audit
- `index-optimizer`: Database index optimization
- `query-rewriter`: SQL query optimization
