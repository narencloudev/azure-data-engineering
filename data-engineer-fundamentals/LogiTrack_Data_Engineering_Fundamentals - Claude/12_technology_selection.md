# Step 12 – Technology Selection

Goal: choose tools for reasons, not for fashion.

## 12.1 Selection criteria
| Criterion | Question | Example |
|---|---|---|
| Fit to requirement | Does it meet needs? | Handles 200k shipments/day |
| Scalability | Grows with data? | 5× volume |
| Skills | Does team know it? | Team knows SQL + Python |
| Cost | Total cost of ownership | Pay per use |
| Integration | Works with sources/BI? | Connects to Power BI |
| Security | Meets policy? | Row-level security |
| Maturity/support | Stable, supported? | Vendor support |
| Openness | Avoids lock-in? | Delta/Parquet open formats |
| Operations effort | Easy to run? | Managed service |

## 12.2 Core technologies compared
| Tech | What it is | Use when | LogiTrack use | ⭐ |
|---|---|---|---|---|
| SQL | Language for querying structured data | Joins, aggregations, KPIs | Gold KPI queries | ⭐⭐⭐ |
| Python | General programming language | API calls, scripting, tests, glue | Call carrier API | ⭐⭐⭐ |
| PySpark | Python API for Spark | Large data transforms in Python | Parse nested JSON at scale | ⭐⭐⭐ |
| Spark SQL | SQL on Spark | Large SQL transformations | Silver → Gold | ⭐⭐⭐ |
| Apache Spark | Distributed processing engine | Data too big for one machine | Process 200k+/day, years of history | ⭐⭐⭐ |
| Delta Lake | Reliable table storage format | ACID, updates, history on lake | All Silver/Gold tables | ⭐⭐⭐ |
| Databricks | Unified lakehouse platform | One place for ingest, transform, serve, ML | LogiTrack platform | ⭐⭐⭐ |
| Pandas | Single-machine dataframes | Small data, prototypes | Profile a 10k sample | ⭐⭐ |
| Scala/Java | JVM languages | Performance-critical Spark | Rare | ⭐ |
| R | Statistics language | Statistical work | Analyst models | ⭐ |

## 12.3 SQL vs Python vs PySpark
| Aspect | SQL | Python (pandas) | PySpark |
|---|---|---|---|
| Style | Declarative | Imperative | Imperative/DataFrame |
| Data size | Any (engine-dependent) | Fits in memory | Very large |
| Best for | Set operations | Logic, APIs | Distributed transforms, complex logic |
| Example | `GROUP BY carrier` | Call API | Flatten JSON on millions of rows |

## 12.4 Spark concepts (selection-level)
| Term | Meaning | Example | ⭐ |
|---|---|---|---|
| Cluster | Group of machines | 8 workers | ⭐⭐⭐ |
| Driver / Executor | Coordinator / workers | Driver plans, executors process | ⭐⭐⭐ |
| DataFrame | Table-like distributed data | shipments_df | ⭐⭐⭐ |
| Transformation | Lazy operation | filter, join | ⭐⭐⭐ |
| Action | Triggers execution | count, write | ⭐⭐⭐ |
| Lazy evaluation | Plan first, run later | Optimised plan | ⭐⭐ |
| Partition | Data chunk | One day of data | ⭐⭐⭐ |
| Shuffle | Data movement across nodes | Join, group by | ⭐⭐⭐ |
| Structured Streaming | Stream processing | GPS stream | ⭐⭐ |
| Catalyst / AQE | Optimisers | Auto-tune joins | ⭐ |

## 12.5 Delta Lake features
| Feature | Meaning | LogiTrack example | ⭐ |
|---|---|---|---|
| ACID transactions | All-or-nothing writes | Failed load leaves no half data | ⭐⭐⭐ |
| Schema enforcement | Rejects wrong schema | Block text in numeric column | ⭐⭐⭐ |
| Schema evolution | Allow safe changes | New carrier column | ⭐⭐ |
| Time travel | Query old versions | Compare yesterday's Gold | ⭐⭐⭐ |
| MERGE (upsert) | Update/insert together | Update shipment status | ⭐⭐⭐ |
| Change Data Feed | Row-level changes | Feed downstream | ⭐⭐ |
| Optimize / compaction | Merge small files | Daily file compaction | ⭐⭐ |
| Z-order / clustering | Co-locate data | Cluster by shipment_id | ⭐⭐ |
| Vacuum | Delete old files | Remove 7+ day old versions | ⭐⭐ |
| Constraints | CHECK, NOT NULL | weight_kg > 0 | ⭐⭐ |
| Unified batch + stream | Same table both ways | GPS table | ⭐⭐ |

## 12.6 Databricks components
| Component | Purpose | Example | ⭐ |
|---|---|---|---|
| Workspace | Working area | Notebooks, jobs | ⭐⭐⭐ |
| Notebooks | Code + docs | Silver transformations | ⭐⭐⭐ |
| Clusters / Compute | Processing power | Job cluster | ⭐⭐⭐ |
| Serverless compute | Managed compute | Quick queries | ⭐⭐ |
| SQL Warehouse | BI/SQL serving compute | Dashboards | ⭐⭐⭐ |
| Jobs / Workflows | Orchestration | Daily pipeline | ⭐⭐⭐ |
| Unity Catalog | Governance, catalog | Access and lineage | ⭐⭐⭐ |
| Auto Loader | Incremental file ingestion | Carrier files | ⭐⭐⭐ |
| Declarative pipelines | Managed pipelines with quality rules | Bronze→Gold | ⭐⭐ |
| Repos / Git | Version control | Code in Git | ⭐⭐ |
| Volumes | Governed file storage | Landing files | ⭐⭐ |
| Delta Sharing | Share data securely | Carrier scorecards | ⭐ |
| MLflow | ML tracking | Delay model | ⭐ |
| Dashboards / Genie | Analytics UI | Ops dashboard | ⭐ |

## 12.7 Surrounding technologies
| Category | Examples | LogiTrack use | ⭐ |
|---|---|---|---|
| Cloud storage | S3, ADLS, GCS | Data lake files | ⭐⭐⭐ |
| Messaging/streaming | Kafka, Event Hubs | GPS events | ⭐⭐⭐ |
| CDC tools | Debezium, cloud CDC | OMS changes | ⭐⭐ |
| Orchestrators | Workflows, Airflow, ADF | Scheduling | ⭐⭐⭐ |
| Transformation frameworks | dbt, SQL models | Gold models | ⭐⭐ |
| BI tools | Power BI, Tableau | Dashboards | ⭐⭐⭐ |
| Data quality tools | Great Expectations, built-in rules | Validation | ⭐⭐ |
| Catalog/lineage | Unity Catalog, Purview | Discovery | ⭐⭐ |
| CI/CD | GitHub Actions, Azure DevOps | Deployments | ⭐⭐ |
| Monitoring | Cloud monitor, Datadog | Alerts | ⭐⭐ |
| Secrets management | Key Vault, secret scopes | API keys | ⭐⭐⭐ |

## 12.8 File formats choice (analytics)
| Format | Pick when |
|---|---|
| Delta | Default for tables with updates |
| Parquet | Static, read-only analytics files |
| CSV | Exchange with others |
| JSON | Raw API landing |
| Avro | Streaming/schema evolution |

## 12.9 Build vs buy, managed vs self-managed
| Choice | Pro | Con | LogiTrack |
|---|---|---|---|
| Build in-house | Custom control | Time, upkeep | Only custom logic |
| Buy/managed | Fast, supported | Cost, less control | Databricks managed |
| Open source self-run | Cheap licence | High ops effort | Avoid |

## 12.10 Decision record (template)
| Field | Example |
|---|---|
| Decision | Use Delta Lake for Silver/Gold |
| Options | Parquet, Delta, Iceberg |
| Reason | ACID, MERGE, time travel, native to Databricks |
| Trade-off | Delta-aware tools needed |
| Owner/date | Architect / 2026-05 |
