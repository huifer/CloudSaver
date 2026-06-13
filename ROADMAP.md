# CloudSaver Roadmap

> Cloud cost optimization roadmap for modern development

[English](#roadmap) | [中文](#中文路线图)

## Roadmap

### Phase 1: Core Optimization ✅

**Status: Completed**

Core audit and optimization skills for major cloud services.

#### Supabase
- [x] Database query analysis (EXPLAIN ANALYZE)
- [x] Index optimization recommendations
- [x] Spend Cap management
- [x] Storage audit
- [x] Auth MAU monitoring
- [x] Edge Function analysis

#### Cloudflare D1
- [x] Row Reads analysis
- [x] Index optimization
- [x] Query rewriting (JOIN → correlated subquery)
- [x] Denormalization with triggers
- [x] Worker Cache integration

#### Cloudflare Workers/KV/R2
- [x] Request count monitoring
- [x] Cache strategy optimization
- [x] KV usage analysis
- [x] R2 storage audit

#### Redis
- [x] Memory usage analysis
- [x] Connection monitoring
- [x] Key analysis (large keys, hot keys)
- [x] Command statistics

---

### Phase 2: Cloud Platform Data Monitoring 📊

**Status: In Progress**

Deep integration with cloud platform APIs for real-time data monitoring.

#### Supabase Monitoring Integration
- [ ] **Management API Integration**
  - Project usage endpoint: `/v1/projects/{ref}/usage`
  - Database metrics: size, connections, query performance
  - Auth metrics: MAU, sign-in methods
  - Storage metrics: bucket size, object count
  - Edge Functions: invocation count, execution time

- [ ] **Real-time Metrics Dashboard**
  - Database size trend (daily/weekly/monthly)
  - Egress traffic monitoring
  - Auth MAU growth tracking
  - Storage usage alerts

- [ ] **Automated Alerts**
  - Database size > 75% threshold
  - Egress > 80% threshold
  - Auth MAU > 90% threshold
  - Spend Cap status changes

#### Cloudflare Monitoring Integration
- [ ] **GraphQL Analytics API**
  - HTTP requests analytics
  - Workers invocation metrics
  - D1 query performance
  - KV operation statistics

- [ ] **D1 Monitoring**
  - Row Reads per query
  - Query execution time
  - Database size tracking
  - Index usage statistics

- [ ] **Workers Monitoring**
  - Request count (daily/hourly)
  - CPU time per request
  - Error rate tracking
  - Cache hit rate

- [ ] **KV Monitoring**
  - Read/Write operations
  - Storage size
  - Key count
  - Hot key detection

- [ ] **R2 Monitoring**
  - Storage size
  - Operation count
  - Egress traffic
  - Object lifecycle

#### Redis Monitoring Integration
- [ ] **INFO Command Integration**
  - Memory usage (used_memory, used_memory_peak)
  - Client connections
  - Command statistics
  - Slow query log

- [ ] **Key Analysis**
  - Large key detection (> 1MB)
  - Hot key detection (high frequency)
  - TTL analysis
  - Memory fragmentation

- [ ] **Performance Monitoring**
  - Latency tracking
  - Hit rate analysis
  - Connection pool status

#### Vercel Monitoring Integration
- [ ] **Usage API Integration**
  - Function invocations
  - Bandwidth usage
  - Build minutes
  - Edge Function calls

- [ ] **Cost Analysis**
  - Per-project breakdown
  - Team usage aggregation
  - Overage detection

#### Netlify Monitoring Integration
- [ ] **Usage API Integration**
  - Function invocations
  - Bandwidth usage
  - Build minutes
  - Form submissions

- [ ] **Cost Analysis**
  - Plan usage tracking
  - Overage detection
  - Team breakdown

---

### Phase 3: Extended Cloud Services 🌐

**Status: Planned**

Expand support to more cloud platforms and services.

#### AWS Services
- [ ] **S3 Storage**
  - Bucket size monitoring
  - Request count analysis
  - Lifecycle policy optimization
  - Storage class recommendations (Standard/IA/Glacier)

- [ ] **Lambda Functions**
  - Invocation count tracking
  - Duration optimization
  - Memory allocation tuning
  - Cold start analysis

- [ ] **RDS/DynamoDB**
  - Read/Write capacity monitoring
  - Index optimization
  - Connection pooling
  - Reserved instance recommendations

- [ ] **CloudFront CDN**
  - Cache hit ratio analysis
  - Bandwidth monitoring
  - Price class optimization

- [ ] **SQS/SNS**
  - Message count tracking
  - Queue depth monitoring
  - Batch processing optimization

#### Google Cloud Services
- [ ] **Cloud Functions**
  - Invocation monitoring
  - Execution time optimization
  - Memory allocation tuning

- [ ] **Cloud Storage**
  - Storage size tracking
  - Request analysis
  - Lifecycle management

- [ ] **Firestore**
  - Document read/write tracking
  - Index optimization
  - Query cost analysis

- [ ] **BigQuery**
  - Query slot monitoring
  - Bytes processed tracking
  - Partition/clustering optimization

- [ ] **Cloud Run**
  - Instance count monitoring
  - Request latency tracking
  - Concurrency optimization

#### Azure Services
- [ ] **Azure Functions**
  - Execution count monitoring
  - Duration optimization
  - Consumption plan analysis

- [ ] **Blob Storage**
  - Storage size tracking
  - Access tier optimization
  - Lifecycle management

- [ ] **Cosmos DB**
  - RU (Request Unit) monitoring
  - Partition key optimization
  - Throughput analysis

#### Serverless Databases
- [ ] **PlanetScale**
  - Rows read/written tracking
  - Branch-based cost analysis
  - Index recommendations

- [ ] **Neon (Serverless Postgres)**
  - Compute time monitoring
  - Storage size tracking
  - Branch management optimization

- [ ] **Turso (Edge SQLite)**
  - Row Reads analysis (similar to D1)
  - Edge replica optimization
  - Embedded replica configuration

- [ ] **MongoDB Atlas**
  - Atlas Search costs
  - Data transfer monitoring
  - Cluster tier optimization

#### Edge & Serverless Platforms
- [ ] **Fly.io**
  - Machine count monitoring
  - Bandwidth tracking
  - Volume storage optimization

- [ ] **Railway**
  - Usage-based billing monitoring
  - Service resource optimization
  - Team usage tracking

- [ ] **Render**
  - Instance hours monitoring
  - Bandwidth tracking
  - Build minute optimization

#### Specialized Services
- [ ] **Upstash (Serverless Redis/Kafka)**
  - Command count tracking
  - Bandwidth monitoring
  - Topic/partition optimization

- [ ] **Inngest (Background Jobs)**
  - Function invocation tracking
  - Step execution monitoring
  - Concurrency optimization

- [ ] **Pinecone (Vector Database)**
  - Read/write unit tracking
  - Pod optimization
  - Index size monitoring

- [ ] **Tinybird (ClickHouse)**
  - Rows processed tracking
  - Storage monitoring
  - Query optimization

---

### Phase 4: Alert System 🚨

**Status: Planned**

Multi-channel alerting system for cost anomalies.

#### Alert Channels
- [ ] **Slack Integration**
  - Webhook-based notifications
  - Rich message formatting
  - Channel routing by severity

- [ ] **Email Notifications**
  - Daily/weekly digest
  - Immediate alerts for critical issues
  - HTML formatted reports

- [ ] **Webhook Integration**
  - Custom webhook endpoints
  - JSON payload format
  - Retry mechanism

- [ ] **Discord Integration**
  - Webhook notifications
  - Embed formatting
  - Role-based mentions

- [ ] **PagerDuty Integration**
  - Incident creation
  - Escalation policies
  - On-call routing

- [ ] **Microsoft Teams Integration**
  - Webhook notifications
  - Adaptive cards
  - Channel routing

#### Alert Rules
- [ ] **Threshold Alerts**
  - Usage percentage thresholds
  - Absolute value thresholds
  - Rate of change alerts

- [ ] **Anomaly Detection**
  - Statistical anomaly detection
  - Seasonal pattern recognition
  - Unusual spike detection

- [ ] **Predictive Alerts**
  - Usage trend prediction
  - Overage forecasting
  - Budget depletion alerts

#### Alert Management
- [ ] **Alert History**
  - Log all alerts
  - Search and filter
  - Acknowledgment tracking

- [ ] **Alert Rules Configuration**
  - YAML-based configuration
  - Per-service rules
  - Severity levels

---

### Phase 5: Advanced Analytics 📈

**Status: Planned**

Advanced analytics and reporting capabilities.

#### Cost Analytics
- [ ] **Cost Breakdown**
  - Per-service breakdown
  - Per-project breakdown
  - Per-team breakdown

- [ ] **Trend Analysis**
  - Historical cost trends
  - Seasonal patterns
  - Growth rate analysis

- [ ] **Forecasting**
  - Linear regression models
  - Seasonal decomposition
  - Confidence intervals

- [ ] **Multi-Cloud Comparison**
  - Cross-provider cost comparison
  - Migration cost analysis
  - Provider benchmarking

#### Performance Analytics
- [ ] **Query Performance**
  - Slow query identification
  - Query pattern analysis
  - Optimization impact tracking

- [ ] **Resource Utilization**
  - CPU usage patterns
  - Memory usage patterns
  - Storage growth patterns

#### Reporting
- [ ] **Automated Reports**
  - Daily summary
  - Weekly digest
  - Monthly comprehensive report

- [ ] **Custom Reports**
  - Date range selection
  - Service filtering
  - Export to PDF/CSV

- [ ] **Executive Dashboards**
  - C-level summary views
  - ROI calculations
  - Budget vs actual

---

### Phase 6: Multi-Project Management 🏢

**Status: Planned**

Manage costs across multiple projects and teams.

#### Project Management
- [ ] **Project Registry**
  - Add/remove projects
  - Project metadata
  - Service connections

- [ ] **Team Management**
  - Team creation
  - Role-based access
  - Project assignment

#### Cross-Project Analytics
- [ ] **Aggregated Dashboard**
  - Total cost across projects
  - Service-wise breakdown
  - Team-wise breakdown

- [ ] **Comparison Reports**
  - Project-to-project comparison
  - Time period comparison
  - Benchmark comparison

#### Policy Management
- [ ] **Budget Policies**
  - Per-project budgets
  - Team budgets
  - Service budgets

- [ ] **Optimization Policies**
  - Auto-optimization rules
  - Approval workflows
  - Rollback capabilities

---

### Phase 7: Enterprise Features 🏛️

**Status: Planned**

Enterprise-grade features for large organizations.

#### Security
- [ ] **SSO Integration**
  - SAML 2.0
  - OIDC
  - Azure AD
  - Okta

- [ ] **Audit Logs**
  - All actions logged
  - User attribution
  - Export capabilities

- [ ] **Compliance**
  - SOC 2 compliance
  - GDPR compliance
  - Data retention policies

#### API & Integration
- [ ] **REST API**
  - Full CRUD operations
  - Authentication
  - Rate limiting

- [ ] **Webhook API**
  - Event subscriptions
  - Payload customization
  - Retry policies

- [ ] **CLI Tool**
  - Command-line interface
  - Scriptable operations
  - CI/CD integration

- [ ] **Terraform Provider**
  - Infrastructure as code
  - Resource management
  - State tracking

#### Advanced Features
- [ ] **Custom Dashboards**
  - Drag-and-drop builder
  - Custom metrics
  - Sharing capabilities

- [ ] **Anomaly Detection**
  - ML-based detection
  - Custom algorithms
  - Feedback loop

- [ ] **Cost Allocation**
  - Tag-based allocation
  - Shared resource splitting
  - Chargeback reports

- [ ] **FinOps Integration**
  - Showback/Chargeback
  - Unit economics
  - Cloud financial management

---

## Cloud Platform Monitoring Details

### Supabase Monitoring API

```javascript
// Get project usage
const usage = await fetch('https://api.supabase.com/v1/projects/{ref}/usage', {
  headers: {
    'Authorization': `Bearer ${SUPABASE_ACCESS_TOKEN}`,
    'Content-Type': 'application/json'
  }
});

// Response includes:
// - db_size_bytes: Database size
// - egress_bytes: Egress traffic
// - auth_mau: Monthly active users
// - storage_size_bytes: Storage size
// - edge_function_invocations: Function calls
```

### Cloudflare GraphQL Analytics

```graphql
query {
  viewer {
    zones(filter: { zoneTag: $zoneTag }) {
      httpRequests1dGroups(limit: 1, filter: { date: $date }) {
        sum {
          requests
          bytes
          threats
        }
      }
    }
  }
}
```

### Redis INFO Monitoring

```bash
# Memory info
redis-cli INFO memory

# Key statistics
redis-cli INFO keyspace

# Slow queries
redis-cli SLOWLOG GET 10
```

### Vercel Usage API

```javascript
const usage = await fetch('https://api.vercel.com/v1/usage', {
  headers: {
    'Authorization': `Bearer ${VERCEL_TOKEN}`
  }
});
```

### Netlify Usage API

```javascript
const usage = await fetch('https://api.netlify.com/api/v1/accounts/{account_id}/usage', {
  headers: {
    'Authorization': `Bearer ${NETLIFY_TOKEN}`
  }
});
```

### AWS Cost Explorer

```javascript
const costs = await costExplorer.getCostAndUsage({
  TimePeriod: {
    Start: '2025-01-01',
    End: '2025-01-31'
  },
  Granularity: 'MONTHLY',
  Metrics: ['UnblendedCost']
}).promise();
```

### Google Cloud Billing

```javascript
const billing = await billing.billingAccounts.get({
  name: 'billingAccounts/{account_id}'
});
```

### PlanetScale API

```javascript
const usage = await fetch('https://api.planetscale.com/v1/organizations/{org}/databases/{db}/usage', {
  headers: {
    'Authorization': `Bearer ${PLANETSCALE_TOKEN}`
  }
});
```

---

## Contributing

We welcome contributions to any phase of the roadmap. Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

## Priorities

Priorities may shift based on:
- Community feedback
- Cloud platform changes
- Market demand
- Resource availability

## Feedback

Have suggestions for the roadmap? Open an issue or start a discussion on GitHub.

---

## 中文路线图

### 第一阶段：核心优化 ✅

**状态：已完成**

主要云服务的核心审计和优化 skills。

#### Supabase
- [x] 数据库查询分析（EXPLAIN ANALYZE）
- [x] 索引优化建议
- [x] Spend Cap 管理
- [x] 存储审计
- [x] Auth MAU 监控
- [x] Edge Function 分析

#### Cloudflare D1
- [x] Row Reads 分析
- [x] 索引优化
- [x] 查询重写（JOIN → 相关子查询）
- [x] 反范式化 + 触发器
- [x] Worker Cache 集成

#### Cloudflare Workers/KV/R2
- [x] 请求次数监控
- [x] 缓存策略优化
- [x] KV 使用分析
- [x] R2 存储审计

#### Redis
- [x] 内存使用分析
- [x] 连接监控
- [x] Key 分析（大 key、热 key）
- [x] 命令统计

---

### 第二阶段：云平台数据监控 📊

**状态：进行中**

深度集成云平台 API，实现实时数据监控。

#### Supabase 监控集成
- [ ] **Management API 集成**
  - 项目使用端点：`/v1/projects/{ref}/usage`
  - 数据库指标：大小、连接数、查询性能
  - Auth 指标：MAU、登录方式
  - 存储指标：存储桶大小、对象数量
  - Edge Functions：调用次数、执行时间

- [ ] **实时指标仪表板**
  - 数据库大小趋势（日/周/月）
  - 出站流量监控
  - Auth MAU 增长跟踪
  - 存储使用告警

- [ ] **自动化告警**
  - 数据库大小 > 75% 阈值
  - 出站流量 > 80% 阈值
  - Auth MAU > 90% 阈值
  - Spend Cap 状态变化

#### Cloudflare 监控集成
- [ ] **GraphQL Analytics API**
  - HTTP 请求分析
  - Workers 调用指标
  - D1 查询性能
  - KV 操作统计

- [ ] **D1 监控**
  - 每次查询的 Row Reads
  - 查询执行时间
  - 数据库大小跟踪
  - 索引使用统计

- [ ] **Workers 监控**
  - 请求次数（日/小时）
  - 每次请求的 CPU 时间
  - 错误率跟踪
  - 缓存命中率

- [ ] **KV 监控**
  - 读/写操作
  - 存储大小
  - Key 数量
  - 热 key 检测

- [ ] **R2 监控**
  - 存储大小
  - 操作次数
  - 出站流量
  - 对象生命周期

#### Redis 监控集成
- [ ] **INFO 命令集成**
  - 内存使用（used_memory、used_memory_peak）
  - 客户端连接
  - 命令统计
  - 慢查询日志

- [ ] **Key 分析**
  - 大 key 检测（> 1MB）
  - 热 key 检测（高频访问）
  - TTL 分析
  - 内存碎片

- [ ] **性能监控**
  - 延迟跟踪
  - 命中率分析
  - 连接池状态

#### Vercel 监控集成
- [ ] **Usage API 集成**
  - Function 调用次数
  - 带宽使用
  - 构建时间
  - Edge Function 调用

- [ ] **成本分析**
  - 按项目分解
  - 团队使用汇总
  - 超限检测

#### Netlify 监控集成
- [ ] **Usage API 集成**
  - Function 调用次数
  - 带宽使用
  - 构建时间
  - 表单提交

- [ ] **成本分析**
  - 计划使用跟踪
  - 超限检测
  - 团队分解

---

### 第三阶段：扩展云服务 🌐

**状态：规划中**

扩展支持更多云平台和服务。

#### AWS 服务
- [ ] **S3 存储**
  - 存储桶大小监控
  - 请求次数分析
  - 生命周期策略优化
  - 存储类型建议（Standard/IA/Glacier）

- [ ] **Lambda 函数**
  - 调用次数跟踪
  - 执行时间优化
  - 内存分配调优
  - 冷启动分析

- [ ] **RDS/DynamoDB**
  - 读写容量监控
  - 索引优化
  - 连接池管理
  - 预留实例建议

- [ ] **CloudFront CDN**
  - 缓存命中率分析
  - 带宽监控
  - 价格等级优化

- [ ] **SQS/SNS**
  - 消息数量跟踪
  - 队列深度监控
  - 批处理优化

#### Google Cloud 服务
- [ ] **Cloud Functions**
  - 调用监控
  - 执行时间优化
  - 内存分配调优

- [ ] **Cloud Storage**
  - 存储大小跟踪
  - 请求分析
  - 生命周期管理

- [ ] **Firestore**
  - 文档读写跟踪
  - 索引优化
  - 查询成本分析

- [ ] **BigQuery**
  - 查询槽位监控
  - 处理字节跟踪
  - 分区/聚类优化

- [ ] **Cloud Run**
  - 实例数监控
  - 请求延迟跟踪
  - 并发优化

#### Azure 服务
- [ ] **Azure Functions**
  - 执行次数监控
  - 执行时间优化
  - 消耗计划分析

- [ ] **Blob Storage**
  - 存储大小跟踪
  - 访问层优化
  - 生命周期管理

- [ ] **Cosmos DB**
  - RU（请求单元）监控
  - 分区键优化
  - 吞吐量分析

#### Serverless 数据库
- [ ] **PlanetScale**
  - 行读写跟踪
  - 基于分支的成本分析
  - 索引建议

- [ ] **Neon（Serverless Postgres）**
  - 计算时间监控
  - 存储大小跟踪
  - 分支管理优化

- [ ] **Turso（Edge SQLite）**
  - Row Reads 分析（类似 D1）
  - Edge 副本优化
  - 嵌入式副本配置

- [ ] **MongoDB Atlas**
  - Atlas Search 成本
  - 数据传输监控
  - 集群层级优化

#### Edge 和 Serverless 平台
- [ ] **Fly.io**
  - 实例数监控
  - 带宽跟踪
  - 卷存储优化

- [ ] **Railway**
  - 基于使用的计费监控
  - 服务资源优化
  - 团队使用跟踪

- [ ] **Render**
  - 实例时长监控
  - 带宽跟踪
  - 构建时间优化

#### 专业服务
- [ ] **Upstash（Serverless Redis/Kafka）**
  - 命令数跟踪
  - 带宽监控
  - Topic/分区优化

- [ ] **Inngest（后台任务）**
  - 函数调用跟踪
  - 步骤执行监控
  - 并发优化

- [ ] **Pinecone（向量数据库）**
  - 读写单元跟踪
  - Pod 优化
  - 索引大小监控

- [ ] **Tinybird（ClickHouse）**
  - 处理行数跟踪
  - 存储监控
  - 查询优化

---

### 第四阶段：告警系统 🚨

**状态：规划中**

多渠道告警系统，用于成本异常检测。

#### 告警渠道
- [ ] **Slack 集成**
  - Webhook 通知
  - 富文本消息格式
  - 按严重级别路由

- [ ] **邮件通知**
  - 每日/每周摘要
  - 关键问题即时告警
  - HTML 格式报告

- [ ] **Webhook 集成**
  - 自定义 Webhook 端点
  - JSON 载荷格式
  - 重试机制

- [ ] **Discord 集成**
  - Webhook 通知
  - Embed 格式
  - 角色提及

- [ ] **PagerDuty 集成**
  - 事件创建
  - 升级策略
  - 值班路由

- [ ] **Microsoft Teams 集成**
  - Webhook 通知
  - 自适应卡片
  - 频道路由

#### 告警规则
- [ ] **阈值告警**
  - 使用百分比阈值
  - 绝对值阈值
  - 变化率告警

- [ ] **异常检测**
  - 统计异常检测
  - 季节性模式识别
  - 异常峰值检测

- [ ] **预测性告警**
  - 使用趋势预测
  - 超限预测
  - 预算耗尽告警

#### 告警管理
- [ ] **告警历史**
  - 记录所有告警
  - 搜索和过滤
  - 确认跟踪

- [ ] **告警规则配置**
  - YAML 配置
  - 按服务规则
  - 严重级别

---

### 第五阶段：高级分析 📈

**状态：规划中**

高级分析和报告功能。

#### 成本分析
- [ ] **成本分解**
  - 按服务分解
  - 按项目分解
  - 按团队分解

- [ ] **趋势分析**
  - 历史成本趋势
  - 季节性模式
  - 增长率分析

- [ ] **预测**
  - 线性回归模型
  - 季节性分解
  - 置信区间

- [ ] **多云对比**
  - 跨供应商成本对比
  - 迁移成本分析
  - 供应商基准测试

#### 性能分析
- [ ] **查询性能**
  - 慢查询识别
  - 查询模式分析
  - 优化效果跟踪

- [ ] **资源利用率**
  - CPU 使用模式
  - 内存使用模式
  - 存储增长模式

#### 报告
- [ ] **自动化报告**
  - 每日摘要
  - 每周摘要
  - 每月综合报告

- [ ] **自定义报告**
  - 日期范围选择
  - 服务过滤
  - 导出为 PDF/CSV

- [ ] **管理层仪表板**
  - C-level 摘要视图
  - ROI 计算
  - 预算 vs 实际

---

### 第六阶段：多项目管理 🏢

**状态：规划中**

跨项目和团队的成本管理。

#### 项目管理
- [ ] **项目注册**
  - 添加/删除项目
  - 项目元数据
  - 服务连接

- [ ] **团队管理**
  - 创建团队
  - 基于角色的访问
  - 项目分配

#### 跨项目分析
- [ ] **聚合仪表板**
  - 跨项目总成本
  - 按服务分解
  - 按团队分解

- [ ] **对比报告**
  - 项目间对比
  - 时间段对比
  - 基准对比

#### 策略管理
- [ ] **预算策略**
  - 项目预算
  - 团队预算
  - 服务预算

- [ ] **优化策略**
  - 自动优化规则
  - 审批工作流
  - 回滚能力

---

### 第七阶段：企业功能 🏛️

**状态：规划中**

面向大型组织的企业级功能。

#### 安全
- [ ] **SSO 集成**
  - SAML 2.0
  - OIDC
  - Azure AD
  - Okta

- [ ] **审计日志**
  - 所有操作记录
  - 用户归因
  - 导出能力

- [ ] **合规**
  - SOC 2 合规
  - GDPR 合规
  - 数据保留策略

#### API 和集成
- [ ] **REST API**
  - 完整 CRUD 操作
  - 身份验证
  - 速率限制

- [ ] **Webhook API**
  - 事件订阅
  - 载荷自定义
  - 重试策略

- [ ] **CLI 工具**
  - 命令行界面
  - 可脚本化操作
  - CI/CD 集成

- [ ] **Terraform Provider**
  - 基础设施即代码
  - 资源管理
  - 状态跟踪

#### 高级功能
- [ ] **自定义仪表板**
  - 拖拽式构建器
  - 自定义指标
  - 分享能力

- [ ] **异常检测**
  - 基于 ML 的检测
  - 自定义算法
  - 反馈循环

- [ ] **成本分配**
  - 基于标签的分配
  - 共享资源拆分
  - 回扣报告

- [ ] **FinOps 集成**
  - Showback/Chargeback
  - 单位经济性
  - 云财务管理

---

## 反馈

对路线图有建议？在 GitHub 上提出 issue 或开始讨论。

## 优先级

优先级可能会根据以下因素调整：
- 社区反馈
- 云平台变化
- 市场需求
- 资源可用性
