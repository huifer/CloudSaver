# Vercel

Frontend cloud platform for static sites, serverless functions, and edge computing.

## Capabilities

| Integration | Available | Notes |
|-------------|-----------|-------|
| REST API | ✓ | Comprehensive API |
| CLI | ✓ | `vercel` CLI |
| SDK | ✓ | Vercel SDK |

## Authentication

- **Type**: API Token
- **Header**: `Authorization: Bearer <token>`
- **Team**: Team ID for team-scoped operations

## Common Agent Operations

### Get Usage

```bash
GET https://api.vercel.com/v1/usage
Authorization: Bearer <token>
```

### List Projects

```bash
GET https://api.vercel.com/v9/projects
Authorization: Bearer <token>
```

### Get Deployment

```bash
GET https://api.vercel.com/v13/deployments/<id>
Authorization: Bearer <token>
```

## CLI Commands

```bash
# Login
vercel login

# Deploy
vercel deploy

# Check usage
vercel usage

# Link project
vercel link
```

## Environment Variables

```bash
VERCEL_API_TOKEN=<token>
VERCEL_ORG_ID=<org_id>
VERCEL_PROJECT_ID=<project_id>
```

## Cost Optimization Tips

1. **Optimize Builds**: Reduce build minutes
2. **Edge Functions**: Use edge for low-latency
3. **Image Optimization**: Use Vercel Image Optimization
4. **Caching**: Configure cache headers
5. **Monitor Bandwidth**: Track bandwidth usage

## Free Tier Limits

| Resource | Free Limit |
|----------|------------|
| Bandwidth | 100GB/month |
| Build Minutes | 6000 minutes/month |
| Serverless Functions | 100GB-hours |
| Edge Functions | 500K invocations |

## Related Skills

- `cost-monitor`: Usage monitoring
- `spend-cap-manager`: Budget management
