# Step 11 – Solution Design

Goal: design each layer of the solution on paper before building.

## 11.1 Solution layers overview
| # | Layer | Question answered | LogiTrack example |
|---|---|---|---|
| 1 | Source | Where does data originate? | OMS, WMS, TMS, APIs |
| 2 | Ingestion | How does it arrive? | Auto Loader, JDBC, Kafka |
| 3 | Storage | Where is it kept? | Delta on cloud storage |
| 4 | Transformation | How is it cleaned/modelled? | Spark SQL / PySpark |
| 5 | Orchestration | What runs when? | Workflows |
| 6 | Data quality | How do we trust it? | Rules, expectations |
| 7 | Serving | How is it exposed? | SQL warehouse, views |
| 8 | Consumption | Who uses it? | Dashboards, ML, APIs |
| 9 | Governance & security | Who can see what? | Unity Catalog |
| 10 | Monitoring & operations | Is it healthy? | Alerts, logs |

## 11.2 Ingestion design
| Decision | Options | LogiTrack choice |
|---|---|---|
| Mode | Batch / micro-batch / streaming | Batch hourly + streaming GPS |
| Load type | Full / incremental / CDC | CDC for OMS/TMS; incremental for APIs |
| File handling | Pull / push / auto-detect | Auto Loader on landing folder |
| Landing zone | Folder per source/date | `/landing/carrier/2026/05/12/` |
| Format at bronze | Keep raw / convert to Delta | Delta with raw payload column |
| Metadata added | ingest_ts, source, file name, batch_id | Yes |
| Error handling | Reject, retry, alert | Bad files → quarantine folder |

## 11.3 Ingestion patterns
| Pattern | Meaning | Example | ⭐ |
|---|---|---|---|
| Batch pull | Scheduled extract | Nightly Finance load | ⭐⭐⭐ |
| File arrival | Trigger on new file | Carrier CSV lands | ⭐⭐⭐ |
| API polling | Repeated calls | Tracking API every 10 min | ⭐⭐⭐ |
| Webhook push | Source posts events | Carrier delivery notification | ⭐⭐ |
| CDC stream | Capture DB changes | Orders updates | ⭐⭐⭐ |
| Event streaming | Continuous messages | GPS | ⭐⭐⭐ |
| Replication/Share | Direct sharing | Delta Sharing | ⭐ |
| Manual upload | One-off | Hub master Excel | ⭐ |

## 11.4 Transformation design
| Stage | Activities | Example |
|---|---|---|
| Bronze → Silver | Cast types, trim, dedup, standardise status, flatten JSON, convert to IST, quarantine bad rows | `silver_tracking_events` |
| Silver → Silver (conform) | Join sources through crosswalk | Match OMS order to TMS shipment |
| Silver → Gold | Build dims/facts, derive flags, aggregate | `fact_shipment_delivery` |
| Gold → Serving | Views, KPI tables | `v_carrier_scorecard` |

## 11.5 Transformation approaches
| Approach | Meaning | Example | ⭐ |
|---|---|---|---|
| SQL-based | Declarative queries | Join + group by | ⭐⭐⭐ |
| Code-based (PySpark) | Programmatic | Complex JSON parsing | ⭐⭐⭐ |
| Declarative pipelines | Define outcome, platform runs it | Lakeflow/DLT-style | ⭐⭐ |
| Modular models (dbt-style) | Versioned SQL models | `gold_*` models | ⭐⭐ |
| Low-code/GUI | Drag and drop | Legacy ETL tools | ⭐ |

## 11.6 Orchestration design
| Concept | Meaning | Example | ⭐ |
|---|---|---|---|
| Workflow / DAG | Tasks with dependencies | Bronze → Silver → Gold | ⭐⭐⭐ |
| Task | Unit of work | Load carrier file | ⭐⭐⭐ |
| Dependency | Order rule | Silver after Bronze | ⭐⭐⭐ |
| Schedule (time trigger) | Run at time | 06:00 IST | ⭐⭐⭐ |
| Event trigger | Run on event | File arrives | ⭐⭐ |
| Retry policy | Rerun on failure | 3 tries, 5 min gap | ⭐⭐⭐ |
| Timeout | Stop long runs | 2 h max | ⭐⭐ |
| Parameters | Inputs to runs | `run_date` | ⭐⭐ |
| Notifications | Tell people | Email on failure | ⭐⭐⭐ |
| Backfill | Re-run history | Reload last month | ⭐⭐⭐ |
| SLA | Must finish by | Gold ready 07:00 | ⭐⭐ |

### LogiTrack daily flow (design)
| Time | Task |
|---|---|
| 02:00 | CDC/batch extract from OMS, WMS, TMS |
| 04:00 | Carrier files arrive → Bronze |
| 05:00 | Silver build + DQ checks |
| 06:00 | Gold facts/dims + KPI tables |
| 06:45 | Reconciliation checks |
| 07:00 | Dashboards refreshed |

## 11.7 Serving & consumption design
| Consumer | Need | Delivery |
|---|---|---|
| Executives | Monthly KPIs | BI dashboard on Gold aggregates |
| Ops managers | Daily late list | Dashboard + email |
| Analysts | Ad hoc | SQL warehouse access to Gold |
| Data scientists | Features | Silver/Gold tables, feature tables |
| Customer support | Live status | Near-real-time view/API |
| Finance | Cost reports | Curated cost tables |
| External carriers | Scorecard | Shared extract / Delta Sharing |

## 11.8 Quality design points (where checks sit)
| Point | Check |
|---|---|
| At ingestion | File completeness, schema match |
| Bronze → Silver | Nulls, duplicates, types, domain |
| Silver → Gold | Referential integrity, business rules |
| Before publish | Reconciliation with source totals |

## 11.9 Error and exception design
| Situation | Design response |
|---|---|
| Bad record | Quarantine table with reason |
| Missing file | Alert, retry, proceed with warning |
| Schema change | Capture new column, alert, do not crash |
| Late data | Reprocess recent window |
| Source down | Retry then alert owner |
| Pipeline failure | Retry → alert → manual runbook |

## 11.10 Non-functional design mapping
| NFR | Design feature |
|---|---|
| Freshness | Streaming/micro-batch for tracking |
| Reliability | Retries, idempotent loads |
| Security | Row/column security, masking |
| Scalability | Distributed compute, partitioning |
| Auditability | Lineage, run logs |
| Cost | Autoscaling, auto-terminate |
| Recoverability | Time travel, replay from Bronze |

## 11.11 Design artifacts
- Architecture diagram
- Data flow diagram (DFD)
- Pipeline specification
- Naming standards
- Environment plan
- Risk register

## 11.12 Data flow diagram levels
| Level | Shows |
|---|---|
| Context (Level 0) | System and external parties |
| Level 1 | Main processes and stores |
| Level 2 | Detailed sub-processes |
