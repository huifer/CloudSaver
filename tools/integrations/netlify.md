# Netlify

Web development platform for static sites, serverless functions, and form handling.

## Capabilities

| Integration | Available | Notes |
|-------------|-----------|-------|
| REST API | ✓ | Comprehensive API |
| CLI | ✓ | `netlify` CLI |
| SDK | ✓ | Netlify SDK |

## Authentication

- **Type**: Personal Access Token
- **Header**: `Authorization: Bearer <token>`
- **Site**: Site ID for site-scoped operations

## Common Agent Operations

### Get Account Usage

```bash
GET https://api.netlify.com/api/v1/accounts/<account_id>/usage
Authorization: Bearer <token>
```

### List Sites

```bash
GET https://api.netlify.com/api/v1/sites
Authorization: Bearer <token>
```

### Get Deploy

```bash
GET https://api.netlify.com/api/v1/deploys/<id>
Authorization: Bearer <token>
```

## CLI Commands

```bash
# Login
netlify login

# Deploy
netlify deploy --prod

# Check status
netlify status

# Link site
netlify link
```

## Environment Variables

```bash
NETLIFY_AUTH_TOKEN=<token>
NETLIFY_SITE_ID=<site_id>
```

## Cost Optimization Tips

1. **Optimize Builds**: Reduce build minutes
2. **Edge Functions**: Use for dynamic content
3. **Forms**: Monitor form submissions
4. **Bandwidth**: Track bandwidth usage
5. **Caching**: Configure cache headers

## Free Tier Limits

| Resource | Free Limit |
|----------|------------|
| Bandwidth | 100GB/month |
| Build Minutes | 300 minutes/month |
| Serverless Functions | 125K invocations |
| Form Submissions | 100 submissions |

## Related Skills

- `cost-monitor`: Usage monitoring
- `spend-cap-manager`: Budget management
