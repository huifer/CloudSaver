# CloudSaver

<div align="center">

![License](https://img.shields.io/badge/license-Apache%202.0-blue.svg)
![Status](https://img.shields.io/badge/status-active-brightgreen.svg)
![Skills](https://img.shields.io/badge/skills-9-orange.svg)
![References](https://img.shields.io/badge/references-47-purple.svg)
![Cloud Services](https://img.shields.io/badge/cloud%20services-10+-cyan.svg)

**在云账单爆炸之前阻止它**

[English](README.md) | [中文](#问题背景)

</div>

---

## 问题背景

> "我们一直在免费层。然后某天早上醒来，发现账单多了 12000 美元。"

这种事每天都在发生：

- 一个缺失的索引让 Cloudflare D1 上的简单查询产生了 **10 亿次 Row Reads**
- N+1 查询模式一夜之间烧光 Supabase 的计算额度
- 一个没有索引的表上跑 `SELECT *` 的定时任务，一个周末花了 **8000 美元**
- 没有设置 TTL 的 Redis 实例悄悄塞满内存，触发超额收费

**免费层很慷慨。但一条烂查询的成本可能比一年的付费托管还贵。**

CloudSaver 在问题击中你的账单之前就抓住它们。

## 为什么 Web 开发需要这个

在日常 Web 开发中，开发者关注的是功能实现 — 而不是代码的成本影响。一条在开发环境（100 行数据）下运行良好的查询，到了生产环境（100 万行数据）可能变成 **5000 美元的意外账单**。

常见的"漏网之鱼"：

- **ORM 生成的查询**看起来没问题，但暗藏 N+1 模式
- **"先上线，以后再加索引"** — 但"以后"永远不会来，账单却先到了
- **原型代码**带着满屏的 `SELECT *` 直接上了生产
- **定时任务**在小数据量下跑得好好的，某天突然爆炸
- **第三方集成**悄悄增加了 API 调用成本

CloudSaver 充当开发流程中的 **成本风控层**：

| 阶段 | 风险 | CloudSaver 的动作 |
|------|------|-------------------|
| 开发 | 新表缺索引 | 部署前检测 |
| 代码审查 | API 中的 N+1 查询 | 标记并给出修复建议 |
| 预发布 | 高负载下的慢查询 | 基准测试并优化 |
| 生产 | 突发成本飙升 | 告警并自动修复 |

**这不只是省钱 — 这是在财务事故发生之前阻止它。**

## 它能做什么

CloudSaver 是一组优化技能，自动检测并修复云服务中的高成本模式：

| 能抓到的问题 | 示例 | 潜在节省 |
|-------------|------|----------|
| 缺失索引 | 百万行全表扫描 | 99.9% Row Reads |
| N+1 查询 | 循环里跑 100 条查询 | 90%+ 降低 |
| 深度分页 | `OFFSET 10000` | 99.8% Row Reads |
| SELECT * | 取 20 列只用 3 列 | 90% 带宽 |
| 未缓存查询 | 同一查询每天跑 1 万次 | 99.9% 降低 |
| 内存泄漏 | Redis 没设 TTL | 70% 内存 |

## 快速开始

```bash
git clone https://github.com/huifer/CloudSaver.git
cp -r CloudSaver/skills/* your-project/.claude/skills/
```

## 支持的服务

| 服务 | 优化重点 |
|------|----------|
| **Cloudflare D1** | Row Reads、索引、查询重写、反范式化 |
| **Cloudflare Workers/KV/R2** | 调用次数、缓存策略、存储优化 |
| **Supabase** | 数据库性能、存储、Auth MAU、Edge Functions |
| **Redis** | 内存使用、连接管理、热 Key、命令优化 |
| **PostgreSQL/SQLite** | 索引优化、查询重写 |
| **Vercel** | 函数调用、带宽、构建时间 |
| **Netlify** | 函数调用、带宽、表单提交 |

## 真实案例

### 优化前

```sql
-- 这条查询消耗 1,000,000,000 次 Row Reads
SELECT c.*, COUNT(o.id) as offer_count
FROM campaigns c
LEFT JOIN offers o ON o.campaign_id = c.id
GROUP BY c.id
ORDER BY c.created_at DESC;
```

### 优化后

```sql
-- 这条查询只消耗 20 次 Row Reads
SELECT c.*, 
       (SELECT COUNT(*) FROM offers o WHERE o.campaign_id = c.id) as offer_count
FROM campaigns c
ORDER BY c.created_at DESC
LIMIT 20;
```

**降低了 99.999998%。**

## 检测的反模式

| 反模式 | 服务 | 影响 |
|--------|------|------|
| 缺失索引 | D1, Supabase | 99%+ Row Reads 降低 |
| 深度 OFFSET | D1, Supabase | 99.8% 提升 |
| SELECT * | 所有 SQL | 90% 数据传输减少 |
| N+1 查询 | 所有 SQL | 90%+ 查询减少 |
| LIKE '%xxx%' | 所有 SQL | 99.5% 提升 |
| 全表扫描 | 所有 SQL | 99%+ 提升 |
| OR 跨列 | 所有 SQL | 99.998% 提升 |
| 类型不匹配 | 所有 SQL | 99.999% 提升 |
| 未缓存结果 | 所有 | 99.9% 提升 |
| 缺失 TTL | Redis, KV | 70%+ 内存节省 |

## 技能列表

| 技能 | 服务 | 参考案例 |
|------|------|----------|
| `d1-cost-optimizer` | Cloudflare D1 | 16 |
| `supabase-audit` | Supabase | 8 |
| `cloudflare-audit` | Cloudflare | 3 |
| `redis-audit` | Redis | 3 |
| `index-optimizer` | PostgreSQL/SQLite | 6 |
| `query-rewriter` | SQL | 6 |
| `cost-monitor` | 全部 | 2 |
| `spend-cap-manager` | 全部 | 2 |
| `cost-audit-master` | 全部 | 1 |

## CLI 工具

```bash
# 检查 Supabase 健康状态
./tools/clis/supabase.sh db-size
./tools/clis/supabase.sh slow-queries

# 检查 Cloudflare 使用情况
./tools/clis/cloudflare.sh workers
./tools/clis/cloudflare.sh d1

# 检查 Redis 状态
./tools/clis/redis.sh memory
./tools/clis/redis.sh large-keys
```

## 即将支持

- AWS (S3, Lambda, RDS, DynamoDB)
- Google Cloud (Functions, Storage, Firestore, BigQuery)
- Azure (Functions, Blob Storage, Cosmos DB)
- PlanetScale, Neon, Turso, MongoDB Atlas
- 多渠道告警 (Slack, Discord, PagerDuty)
- 成本预测和异常检测

## 贡献

详见 [CONTRIBUTING.md](CONTRIBUTING.md)

## 许可证

Apache License 2.0 - 详见 [LICENSE](LICENSE)

---

<div align="center>

**不再担心意外的云账单**

[报告问题](https://github.com/huifer/CloudSaver/issues) · [功能建议](https://github.com/huifer/CloudSaver/issues)

</div>
