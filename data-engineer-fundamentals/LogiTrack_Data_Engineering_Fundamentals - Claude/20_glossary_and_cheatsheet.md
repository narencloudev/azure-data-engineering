# Glossary and Cheat Sheet

## A. Glossary (A–Z)
| Term | Short meaning | LogiTrack example |
|---|---|---|
| ACID | Atomic, Consistent, Isolated, Durable transactions | Load fully succeeds or fully fails |
| Accumulating snapshot | Fact row updated as lifecycle progresses | Shipment milestones |
| Aggregate | Summarised data | Daily on-time % |
| Alternate key | Candidate key not chosen as PK | awb_number |
| API | Interface to request data | Carrier tracking API |
| Atomic value | Cannot split further (1NF) | One phone per cell |
| Audit trail | History of actions | Who edited status |
| Auto Loader | Incremental file ingestion | New carrier CSVs |
| Backfill | Reprocess past data | Reload April |
| Batch | Process in chunks | Nightly load |
| BI | Business intelligence | Dashboards |
| Bridge table | Resolves many-to-many | order_items |
| Bronze | Raw layer | Raw carrier JSON |
| Business key | Business-recognised ID | order_number |
| Candidate key | Minimal unique key | shipment_id |
| Cardinality | Relationship count (1:N) | Customer 1:N Orders |
| CDC | Change data capture | OMS changes |
| Checkpoint | Saved progress | Stream offset |
| Composite key | Multi-column key | order_id + line_no |
| Conformed dimension | Shared dimension | dim_date |
| Constraint | Rule on data | CHECK weight > 0 |
| Crosswalk | ID mapping | OMS ↔ TMS |
| Data catalog | Searchable data inventory | Unity Catalog |
| Data contract | Agreement on data shape | Carrier JSON fields |
| Data dictionary | Field definitions | delivered_ts |
| Data lake | Raw file storage | Landing zone |
| Data lineage | Data origin and flow | Source → KPI |
| Data mart | Subject subset | Carrier mart |
| Data mesh | Domain-owned data products | Ops-owned shipments |
| Data product | Curated, owned dataset | Carrier scorecard |
| Data steward | Quality/meaning guardian | Ops analyst |
| Data swamp | Ungoverned lake | Unknown files |
| Data warehouse | Curated analytical store | Gold star schema |
| Dead-letter | Parked failed records | Quarantine |
| Degenerate dimension | Key in fact, no dimension | awb_number |
| Denormalisation | Adding redundancy for speed | Carrier name in gold |
| Delta Lake | ACID table format | Silver tables |
| Dimension | Descriptive context | dim_carrier |
| ELT | Load then transform | Databricks |
| ETL | Transform before load | Legacy |
| Entity | Thing of interest | Shipment |
| ERD | Entity relationship diagram | Crow's foot |
| Event time | When it happened | Scan time |
| Fact | Measurable events | fact_shipment_delivery |
| Foreign key | Link to another table | carrier_id |
| Full load | Reload all | Carrier master |
| Functional dependency | A determines B | shipment_id → status |
| Gold | Business-ready layer | KPI tables |
| Grain | Meaning of one row | One per shipment |
| Hash key | Hash of business key | MD5(awb) |
| High-water mark | Last processed value | last_updated_ts |
| Idempotency | Safe re-run | Rerun, no duplicates |
| Incremental load | Load only new/changed | updated_at > last |
| Index | Lookup accelerator (OLTP) | Index on awb_number |
| Junk dimension | Combined flags | is_cod, is_fragile |
| KPI | Key performance indicator | On-time % |
| Lakehouse | Lake + warehouse | Databricks |
| Late-arriving data | Arrives after its time | Offline scan |
| Master data | Core shared entities | Carriers |
| Measure | Numeric value in fact | freight_cost |
| Medallion | Bronze/Silver/Gold | Layers |
| Metadata | Data about data | Column types |
| Natural key | Real-world identifier | AWB |
| Normalisation | Reduce redundancy | 3NF |
| OLAP / OLTP | Analytics / transactions | KPI vs order entry |
| Orchestration | Task scheduling | Workflows |
| Partition | Data segmentation | event_date |
| PII | Personal identifiable info | Phone |
| Primary key | Chosen unique identifier | shipment_id |
| Reconciliation | Compare source and target | Row counts |
| Referential integrity | FK matches parent | carrier exists |
| Role-playing dimension | Same dimension, many roles | dim_date ×3 |
| SCD | Slowly changing dimension | Customer city change |
| Schema | Structure / group of tables | `silver` |
| Schema drift | Source structure changes | New JSON field |
| Semantic layer | Business-friendly metrics | "On-time %" |
| Snowflake schema | Normalised dimensions | dim_carrier → dim_country |
| Source-to-target mapping | Field lineage sheet | STTM |
| Star schema | Fact with flat dimensions | Gold model |
| Super key | Any unique column set | shipment_id + status |
| Surrogate key | System-generated ID | carrier_sk |
| Time travel | Query older version | Yesterday's table |
| Unity Catalog | Databricks governance | Access control |
| Upsert | Update or insert | MERGE |
| Watermark | Late-data tolerance | 15 min |

## B. Key families – one-page summary
| Key | One-line meaning | Example |
|---|---|---|
| Super | Any unique set | {shipment_id, status} |
| Candidate | Minimal unique | shipment_id, awb_number |
| Primary | Chosen candidate | shipment_id |
| Alternate | Unchosen candidate | awb_number |
| Unique | Unique constraint | email |
| Foreign | Points to parent PK | carrier_id |
| Composite | PK of several columns | order_id + line_no |
| Compound | Composite of FKs | order_id + product_id |
| Natural | Business value | AWB |
| Surrogate | System number | shipment_sk |
| Business | Business-used ID | order_number |
| Partial | Weak entity discriminator | line_no |
| Partition | Data split column | event_date |
| Sort/Cluster | Physical ordering | event_ts |
| Hash | Hashed key | MD5(awb) |
| Degenerate | Dimension ID in fact | order_number |
| Durable | Never-changing ID | customer_durable_id |

## C. Most important concepts (priority list ⭐⭐⭐)
1. Business problem → KPI → data requirement chain
2. Functional vs non-functional requirements
3. Source systems, formats, ownership, access method
4. Data profiling and quality dimensions
5. Source-to-target mapping and transformation rules
6. Primary key, foreign key, natural vs surrogate key, candidate key
7. Normalisation (1NF–3NF) and anomalies
8. OLTP vs OLAP, fact vs dimension, grain
9. Star schema, SCD Type 1 and Type 2
10. Medallion architecture, ELT, lakehouse
11. Batch vs streaming, full vs incremental, CDC
12. Idempotency, watermarks, retries, late data
13. RBAC, PII masking, lineage, retention
14. DQ rules, reconciliation, acceptance criteria
15. Partitioning, file formats, small-file problem, shuffle/skew
16. Environments, CI/CD, monitoring, alerting, RTO/RPO
17. Business outcomes: baseline, KPIs, ROI

## D. Quick comparison cheat sheet
| Topic | Option A | Option B |
|---|---|---|
| FR vs NFR | What system does | How well |
| Data lake vs warehouse | Raw, flexible | Curated, structured |
| ETL vs ELT | Transform first | Load first |
| Batch vs streaming | Scheduled chunks | Continuous events |
| Full vs incremental | Everything | Only changes |
| Star vs snowflake | Flat dims | Normalised dims |
| Normalised vs denormalised | Write-optimised | Read-optimised |
| SCD1 vs SCD2 | Overwrite | Keep history |
| Natural vs surrogate | Business meaning | System number |
| Managed vs external table | Platform owns data | You own files |
| View vs materialised view | Query only | Stored result |
| Row vs columnar | OLTP | Analytics |
| Delta vs Parquet | ACID, updates | Plain files |
| Dev vs Prod | Build and test | Real operations |

## E. Interview question bank (design-level)
| # | Question | Hint |
|---|---|---|
| 1 | How do you convert a business need into data requirements? | Problem → question → KPI → fields → rule |
| 2 | Difference between super, candidate, primary key? | Unique set → minimal → chosen |
| 3 | When use surrogate key? | Dimensions, history, unstable business keys |
| 4 | What is grain and why first? | Defines row meaning; prevents mixed facts |
| 5 | Star vs snowflake? | Speed vs redundancy |
| 6 | Explain medallion layers | Raw → clean → business |
| 7 | How make a pipeline idempotent? | MERGE, partition overwrite, dedupe |
| 8 | How handle late-arriving data? | Watermarks, reprocessing window |
| 9 | Full vs incremental vs CDC? | Cost, deletes, source impact |
| 10 | How to handle PII? | Classify, mask, RBAC, audit |
| 11 | How verify a load is correct? | Row counts, sums, keys, DQ rules |
| 12 | Why partition and what to avoid? | Pruning; avoid high cardinality |
| 13 | Small-file problem? | Compaction/OPTIMIZE |
| 14 | SCD Type 2 how? | New row, effective dates, current flag |
| 15 | How measure project success? | Baseline, KPIs, adoption, ROI |

## F. End-to-end summary (one paragraph per phase)
| Phase | Summary |
|---|---|
| Understand | Know LogiTrack's order-to-delivery process and pain points |
| Require | Capture FR/NFR, stakeholders, measurable KPIs |
| Analyse | Map processes, sources, quality issues |
| Map | Define fields, mappings, rules |
| Model | Entities, keys, normalisation → star schema with declared grain |
| Architect | Lakehouse, ELT, medallion on Databricks |
| Design | Ingestion, transformation, orchestration, serving |
| Govern & Secure | RBAC, masking, lineage, retention, audit |
| Validate | DQ rules, reconciliation, UAT, acceptance criteria |
| Optimise | Partitioning, formats, query tuning, cost control |
| Operate | CI/CD, monitoring, alerts, runbooks, DR |
| Evaluate | Compare with baseline, track KPIs, ROI |
| Review | Final checklist and sign-off – then implementation starts |
