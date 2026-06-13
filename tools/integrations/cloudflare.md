# Cloudflare

Edge computing platform with Workers, D1, KV, R2, Vectorize, Queues, Durable Objects, and more.

## Capabilities

| Integration | Available | Notes |
|-------------|-----------|-------|
| REST API | ✓ | Comprehensive API |
| GraphQL | ✓ | Analytics API |
| CLI | ✓ | `wrangler` CLI |
| SDK | ✓ | Workers SDK |

## Authentication

- **Type**: API Token
- **Header**: `Authorization: Bearer <api_token>`
- **Zone**: Zone ID for domain-specific operations

---

## Services Overview

| Service | Type | Free Tier | Billing Metric |
|---------|------|-----------|----------------|
| Workers | Compute | 100K req/day | Invocations |
| D1 | Database | 5M reads/day | Row Reads |
| KV | Key-Value | 100K reads/day | Operations |
| R2 | Object Storage | 10GB | Storage + Operations |
| Vectorize | Vector DB | 30M dimensions | Dimensions queried |
| Queues | Message Queue | 1M messages/day | Messages |
| Durable Objects | Stateful | 1M requests/day | Requests + Storage |
| Durable Objects SQLite | SQLite Storage | 5GB | Storage + Reads |
| Pages | Hosting | 500 builds/month | Builds |
| Hyperdrive | DB Proxy | 100K queries/day | Queries |
| AI | ML Inference | 10K neurons/day | Neurons |
| Browser Rendering | Headless Browser | 1000 requests/day | Requests |
| Workers for Platforms | Multi-tenant | 100K req/day | Invocations |

---

## Workers

Serverless compute at the edge.

### CLI Commands

```bash
# Deploy worker
wrangler deploy

# Tail logs
wrangler tail

# Start dev server
wrangler dev

# List workers
wrangler workers list
```

### Cost Optimization

1. **Use Cache API**: Cache responses at the edge
2. **Smart Placement**: Optimize Worker placement
3. **Bundle Size**: Keep under 1MB compressed
4. **CPU Time**: Stay under 10ms (free) or 50ms (paid)

---

## D1

Serverless SQLite database at the edge.

### CLI Commands

```bash
# List databases
wrangler d1 list

# Create database
wrangler d1 create <name>

# Execute query
wrangler d1 execute <database> --command "SELECT * FROM users LIMIT 10"

# Execute SQL file
wrangler d1 execute <database> --file=./schema.sql

# Get database info
wrangler d1 info <database>

# Backup database
wrangler d1 backup create <database>
```

### Query Analysis

```sql
-- Check query plan
EXPLAIN QUERY PLAN SELECT * FROM users WHERE email = 'test@example.com';

-- List tables
SELECT name FROM sqlite_master WHERE type='table';

-- List indexes
SELECT name, sql FROM sqlite_master WHERE type='index' AND sql IS NOT NULL;
```

### Cost Optimization

1. **Add Indexes**: Avoid full table scans
2. **Use LIMIT**: Always paginate results
3. **Correlated Subqueries**: Replace JOINs for counts
4. **Denormalization**: Use triggers for aggregate data
5. **Worker Cache**: Cache query results

### Row Reads Reference

| Operation | Row Reads | Notes |
|-----------|-----------|-------|
| Full table scan | N (all rows) | Avoid with indexes |
| Index lookup | ~1-10 | Optimal |
| COUNT(*) | N (all rows) | Use denormalization |
| JOIN without index | N × M | Cost bomb |
| JOIN with index | N + M | Much better |

---

## KV

Global key-value store.

### CLI Commands

```bash
# List namespaces
wrangler kv:namespace list

# Create namespace
wrangler kv:namespace create <name>

# Get value
wrangler kv:key get --binding=<NAMESPACE> <key>

# Put value
wrangler kv:key put --binding=<NAMESPACE> <key> <value>

# List keys
wrangler kv:key list --binding=<NAMESPACE>

# Delete key
wrangler kv:key delete --binding=<NAMESPACE> <key>

# Bulk put
wrangler kv:bulk put --binding=<NAMESPACE> --path=./data.json
```

### Cost Optimization

1. **Set TTLs**: Always set expiration
2. **Batch Operations**: Use bulk API
3. **Use Metadata**: Filter with metadata
4. **Compress Values**: Reduce storage size

### API Example

```javascript
// Worker code
export default {
  async fetch(request, env) {
    // Get
    const value = await env.MY_KV.get('key');
    
    // Put with TTL
    await env.MY_KV.put('key', 'value', { expirationTtl: 3600 });
    
    // List with prefix
    const keys = await env.MY_KV.list({ prefix: 'user:' });
    
    return new Response(value);
  }
};
```

---

## R2

Object storage with zero egress fees.

### CLI Commands

```bash
# List buckets
wrangler r2 bucket list

# Create bucket
wrangler r2 bucket create <name>

# List objects
wrangler r2 object list <bucket>

# Get object
wrangler r2 object get <bucket>/<key>

# Put object
wrangler r2 object put <bucket>/<key> --file=./file.txt

# Delete object
wrangler r2 object delete <bucket>/<key>
```

### Cost Optimization

1. **Lifecycle Rules**: Auto-delete old objects
2. **Presigned URLs**: Direct client uploads
3. **Cache**: Use Cache API for frequently accessed files
4. **Storage Classes**: Use Infrequent Access for cold data

### API Example

```javascript
// Worker code
export default {
  async fetch(request, env) {
    // Get object
    const object = await env.MY_BUCKET.get('image.jpg');
    
    // Put object
    await env.MY_BUCKET.put('image.jpg', request.body);
    
    // List objects
    const listed = await env.MY_BUCKET.list({ prefix: 'images/' });
    
    return new Response(object.body);
  }
};
```

---

## Vectorize

Vector database for AI/ML applications.

### CLI Commands

```bash
# List indexes
wrangler vectorize list

# Create index
wrangler vectorize create <name> --dimensions=1538 --metric=cosine

# Get index info
wrangler vectorize info <name>

# Query vectors
wrangler vectorize query <name> --vector="[0.1, 0.2, ...]"

# Insert vectors
wrangler vectorize insert <name> --vectors=./vectors.json
```

### API Example

```javascript
// Worker code with Vectorize
export default {
  async fetch(request, env) {
    // Query similar vectors
    const matches = await env.VECTORIZE.query({
      vector: [0.1, 0.2, ...],
      topK: 10,
      returnMetadata: true
    });
    
    // Insert vectors
    await env.VECTORIZE.insert([
      { id: 'vec1', values: [0.1, 0.2, ...], metadata: { type: 'image' } }
    ]);
    
    return Response.json(matches);
  }
};
```

### Cost Optimization

1. **Dimension Reduction**: Use smaller dimensions when possible
2. **Metadata Filtering**: Filter before vector search
3. **Batch Operations**: Insert vectors in batches
4. **Index Type**: Choose appropriate metric (cosine, euclidean, dot product)

---

## Queues

Message queue for async processing.

### CLI Commands

```bash
# List queues
wrangler queues list

# Create queue
wrangler queues create <name>

# Get queue info
wrangler queues info <name>
```

### Producer (Send Messages)

```javascript
export default {
  async fetch(request, env) {
    await env.MY_QUEUE.send({
      type: 'process-order',
      orderId: '123',
      timestamp: Date.now()
    });
    
    // Batch send
    await env.MY_QUEUE.sendBatch([
      { body: { type: 'task1' } },
      { body: { type: 'task2' } }
    ]);
    
    return new Response('Sent');
  }
};
```

### Consumer (Process Messages)

```javascript
export default {
  async queue(batch, env) {
    for (const message of batch.messages) {
      // Process each message
      console.log(message.body);
      message.ack();
    }
  }
};
```

### Cost Optimization

1. **Batch Messages**: Reduce per-message overhead
2. **Retry Strategy**: Configure appropriate retry delays
3. **Dead Letter Queue**: Handle failed messages
4. **Concurrency**: Set appropriate concurrency limits

---

## Durable Objects

Stateful, single-instance coordination.

### CLI Commands

```bash
# List durable objects
wrangler durable objects list

# Get object info
wrangler durable objects info <class-name> <object-id>
```

### Durable Object Class

```javascript
export class Counter {
  constructor(state, env) {
    this.state = state;
  }
  
  async fetch(request) {
    let count = await this.state.storage.get('count') || 0;
    count++;
    await this.state.storage.put('count', count);
    return new Response(count.toString());
  }
}
```

### Durable Object with SQLite

```javascript
export class Database {
  constructor(state, env) {
    this.state = state;
    this.sql = state.storage.sql;
  }
  
  async fetch(request) {
    // Create table
    this.sql.exec(`CREATE TABLE IF NOT EXISTS users (id INTEGER PRIMARY KEY, name TEXT)`);
    
    // Insert
    this.sql.exec(`INSERT INTO users (name) VALUES (?)`, ['John']);
    
    // Query
    const results = this.sql.exec(`SELECT * FROM users`).toArray();
    
    return Response.json(results);
  }
}
```

### Cost Optimization

1. **Storage**: Minimize stored data
2. **Alarms**: Use alarms for scheduled tasks
3. **Hibernation**: Use WebSocket hibernation
4. **Stub Caching**: Cache stubs for reuse

---

## Hyperdrive

Connection pooling for databases.

### CLI Commands

```bash
# List configs
wrangler hyperdrive list

# Create config
wrangler hyperdrive create <name> --connection-string="postgresql://..."

# Get config
wrangler hyperdrive info <name>
```

### API Example

```javascript
export default {
  async fetch(request, env) {
    const connection = env.HYPERDRIVE;
    
    // Use with any Postgres client
    const client = new Client({ connectionString: connection.connectionString });
    await client.connect();
    
    const result = await client.query('SELECT * FROM users LIMIT 10');
    
    await client.end();
    return Response.json(result.rows);
  }
};
```

---

## AI

ML inference at the edge.

### API Example

```javascript
export default {
  async fetch(request, env) {
    // Run AI model
    const response = await env.AI.run('@cf/meta/llama-2-7b-chat-int8', {
      messages: [
        { role: 'system', content: 'You are a helpful assistant' },
        { role: 'user', content: 'Hello' }
      ]
    });
    
    return Response.json(response);
  }
};
```

### Cost Optimization

1. **Model Selection**: Choose appropriate model size
2. **Caching**: Cache inference results
3. **Batching**: Batch multiple requests
4. **Streaming**: Use streaming for long responses

---

## Browser Rendering

Headless browser at the edge.

### API Example

```javascript
import { BrowserWorker } from '@cloudflare/puppeteer';

export default {
  async fetch(request, env) {
    const browser = await env.BROWSER.launch();
    const page = await browser.newPage();
    
    await page.goto('https://example.com');
    const title = await page.title();
    const screenshot = await page.screenshot();
    
    await browser.close();
    
    return new Response(screenshot, {
      headers: { 'Content-Type': 'image/png' }
    });
  }
};
```

---

## Environment Variables

```bash
CLOUDFLARE_API_TOKEN=<api_token>
CLOUDFLARE_ACCOUNT_ID=<account_id>
CLOUDFLARE_ZONE_ID=<zone_id>
```

## Related Skills

- `cloudflare-audit`: Cloudflare platform audit
- `d1-cost-optimizer`: D1-specific optimization
- `cost-monitor`: Usage monitoring
