# Step 10 – Data Architecture

Goal: choose the overall structure that stores, moves and serves data.

## 10.1 Storage architectures compared
| Aspect | Data lake | Data warehouse | Lakehouse |
|---|---|---|---|
| Data types | All (raw files) | Structured | All |
| Schema | On read | On write | Both |
| Cost | Low | Higher | Low–medium |
| ACID transactions | No | Yes | Yes (Delta) |
| BI speed | Slow without tuning | Fast | Fast |
| ML support | Good | Limited | Good |
| Governance | Weak | Strong | Strong (Unity Catalog) |
| LogiTrack example | Raw carrier JSON files | Finance KPI marts | One platform for all on Databricks |

## 10.2 Related stores
| Store | Meaning | Example | ⭐ |
|---|---|---|---|
| Data lake | Cheap raw storage | Cloud storage folders | ⭐⭐⭐ |
| Data warehouse | Curated, modelled | Star schema | ⭐⭐⭐ |
| Lakehouse | Lake + warehouse features | Delta tables | ⭐⭐⭐ |
| Data mart | Subject subset | Carrier mart | ⭐⭐⭐ |
| ODS | Current operational copy | Live shipments | ⭐⭐ |
| Data hub | Exchange/integration point | Shared master data | ⭐ |
| Data mesh | Domain-owned data products | Ops team owns shipment data | ⭐⭐ |
| Data fabric | Metadata-driven integration | Unified access layer | ⭐ |
| Feature store | ML-ready features | Delay-risk features | ⭐ |
| Data swamp | Lake without governance (anti-pattern) | Unknown files | ⭐⭐ |

## 10.3 ETL vs ELT
| Aspect | ETL | ELT |
|---|---|---|
| Order | Extract → Transform → Load | Extract → Load → Transform |
| Transform where | Separate engine | Inside target platform |
| Raw data kept? | Often no | Yes |
| Scale | Limited by ETL server | Uses platform power |
| Flexibility | Lower | Higher (re-transform anytime) |
| Fits | Legacy warehouses | Cloud / lakehouse |
| LogiTrack choice | – | **ELT on Databricks** |

## 10.4 Medallion architecture
| Layer | Also called | Content | Quality | Example | Users |
|---|---|---|---|---|---|
| Landing/Raw files | – | Files as received | None | carrier_2026-05-12.csv | Engineers |
| Bronze | Raw | Raw data + load metadata | As-is | `bronze_carrier_events` | Engineers |
| Silver | Cleansed | Deduplicated, typed, conformed | Validated | `silver_shipments` | Engineers, analysts, DS |
| Gold | Curated | Business models, KPIs | Trusted | `gold_fact_shipment_delivery` | BI, executives |

### Layer responsibilities
| Layer | Do | Don't |
|---|---|---|
| Bronze | Append raw, keep source columns, add `ingest_ts`, `source_file` | Fix or filter data |
| Silver | Cast types, dedup, standardise, join, validate, quarantine | Business KPIs |
| Gold | Star schema, aggregates, KPI tables | Raw detail without purpose |

## 10.5 Other layered patterns
| Pattern | Layers | ⭐ |
|---|---|---|
| Medallion | Bronze → Silver → Gold | ⭐⭐⭐ |
| Classic DW | Staging → Core → Mart | ⭐⭐⭐ |
| Lambda | Batch + speed layer + serving | ⭐⭐ |
| Kappa | Stream only | ⭐⭐ |
| Data Vault | Raw vault → Business vault → Marts | ⭐ |

## 10.6 Lambda vs Kappa
| Aspect | Lambda | Kappa |
|---|---|---|
| Paths | Two (batch + stream) | One (stream) |
| Complexity | High | Lower |
| Reprocessing | Batch rerun | Replay stream |
| Example | Daily KPIs + live map | GPS stream only |

## 10.7 Architecture components
| Component | Role | LogiTrack example |
|---|---|---|
| Sources | Origin | OMS, TMS, APIs |
| Ingestion | Bring data in | Auto Loader, JDBC, Kafka |
| Storage | Keep data | Cloud object storage + Delta |
| Processing | Transform | Spark |
| Orchestration | Schedule and order tasks | Databricks Workflows |
| Catalog/Governance | Discover and secure | Unity Catalog |
| Serving | Deliver to users | SQL Warehouse |
| Consumption | Use data | Power BI dashboards |
| Monitoring | Watch health | Alerts, logs |

## 10.8 Cloud and deployment models
| Model | Meaning | Example | ⭐ |
|---|---|---|---|
| IaaS / PaaS / SaaS | Levels of cloud service | Databricks = PaaS | ⭐⭐ |
| Public cloud | Shared provider | AWS, Azure, GCP | ⭐⭐⭐ |
| Private cloud | Dedicated | In-house | ⭐ |
| Hybrid | Mix on-prem + cloud | OMS on-prem, analytics in cloud | ⭐⭐ |
| Multi-cloud | Several providers | Rare | ⭐ |
| On-premises | Own servers | Legacy | ⭐ |

## 10.9 Compute / storage separation
- Storage and compute scale independently.
- Example: store 5 years cheaply; spin up compute only during report hours.

## 10.10 Architecture principles
| Principle | Meaning | Example |
|---|---|---|
| Separation of concerns | Each layer has one job | Bronze only stores |
| Single source of truth | One trusted version | Gold KPI definitions |
| Loose coupling | Change one part safely | Swap source, keep Silver |
| Scalability | Grow without redesign | Add carriers |
| Reproducibility | Rebuild from raw | Replay Bronze |
| Fit for purpose | Right tool per need | Stream only where needed |
| Security by design | Built-in protection | Mask PII at Silver |
| Cost awareness | Control spend | Auto-terminate clusters |

## 10.11 LogiTrack architecture (chosen)
`Sources → Ingestion → Bronze → Silver → Gold → SQL Warehouse → BI / ML`
with Unity Catalog governance, Workflows orchestration, and monitoring across all layers.
