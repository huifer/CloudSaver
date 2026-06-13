# CloudSaver Skills

Cloud cost optimization skills. Automatically detect and fix expensive cloud service patterns.

## Skills Overview

| Skill | Service | Focus | Trigger Keywords |
|-------|---------|-------|------------------|
| d1-cost-optimizer | Cloudflare D1 | Row Reads optimization | D1, Row Reads, query optimization |
| supabase-audit | Supabase | Database & storage | Supabase, database, Edge Functions |
| cloudflare-audit | Cloudflare | Workers, KV, R2 | Cloudflare, Workers, KV, R2 |
| redis-audit | Redis | Memory & connections | Redis, memory, cache |
| index-optimizer | PostgreSQL/SQLite | Index optimization | index, query performance |
| query-rewriter | SQL | Query rewriting | SELECT *, N+1, OR conditions |
| cost-monitor | All | Monitoring & alerts | alerts, trends, forecasting |
| spend-cap-manager | All | Budget control | spend cap, budget, limits |
| cost-audit-master | All | Comprehensive audit | full audit, cost review |

## Project Structure

Each skill follows this structure:

```
<skill-name>/
├── SKILL.md              # Main instructions
├── references/           # Reference materials and cases
│   ├── case-1.md
│   ├── case-2.md
│   └── ...
└── evals/                # Evaluation criteria
    └── evals.json
```

## Usage

### Auto-Trigger

Skills are automatically activated based on conversation context.

### Manual Invocation

```
@cloudsaver Run a D1 cost audit
@cloudsaver Optimize my Supabase queries
@cloudsaver Set up cost monitoring
```

## Adding New Skills

To add a new skill:

1. Create directory: `skills/<skill-name>/`
2. Create `SKILL.md` with frontmatter
3. Add reference materials in `references/`
4. Create `evals/evals.json` for testing

### SKILL.md Template

```markdown
---
name: <skill-name>
description: <description with trigger keywords>
when_to_use: |
  - <use case 1>
  - <use case 2>
allowed-tools: <tools>
---

# <Skill Title>

## Core Principles
...

## Audit Workflow
...

## Reference Materials
See `references/` directory.
```

### evals.json Template

```json
{
  "skill": "<skill-name>",
  "version": "1.0.0",
  "evals": [
    {
      "id": "<eval-id>",
      "name": "<eval-name>",
      "description": "<what this eval tests>",
      "input": "<example user input>",
      "expected": {
        "should_contain": ["<expected keywords>"],
        "should_reference": "references/<file>.md"
      }
    }
  ]
}
```

## Contributing

See [CONTRIBUTING.md](../CONTRIBUTING.md) for guidelines.

## License

Apache License 2.0 - See [LICENSE](../LICENSE)
