# LogiTrack – Data Engineering Fundamentals (Business → Data Solution)

Pure theory. Job-ready. One continuous case study: **LogiTrack**.

## Case study: LogiTrack
LogiTrack is a logistics company. It receives customer orders, packs them in warehouses, hands them to carriers, delivers to customers, and handles returns.

| Item | Detail |
|---|---|
| Business | Order-to-delivery logistics |
| Customers | Retailers (B2B) and individuals (B2C) |
| Warehouses | 12 across India |
| Carriers | 8 partner carriers + own fleet |
| Volume | ~200,000 shipments/day |
| Pain | No single view of delivery performance; late deliveries unexplained; reports built manually in Excel |
| Goal | Trusted, near-real-time delivery analytics on Databricks |

## Importance legend
| Mark | Meaning |
|---|---|
| ⭐⭐⭐ | Must know (asked in interviews, used daily) |
| ⭐⭐ | Important (used often) |
| ⭐ | Good to know (rare, but complete the picture) |

## Course map (sequence matters)
| Step | File | Topic |
|---|---|---|
| 1 | 01_business_understanding.md | What the business does, where data fits |
| 2 | 02_business_requirements.md | FR, NFR, stakeholders, problems |
| 3 | 03_requirement_analysis.md | Business need → measurable data requirement |
| 4 | 04_business_process_analysis.md | Order, shipment, warehouse, carrier, delivery |
| 5 | 05_source_system_analysis.md | Sources, formats, owners |
| 6 | 06_data_profiling.md | Structure, quality, nulls, duplicates |
| 7 | 07_data_requirements_and_mapping.md | Fields, source-to-target, transformations |
| 8 | 08_data_modelling_fundamentals.md | Entities, keys, relationships, normalization |
| 9 | 09_analytical_data_modelling.md | OLTP/OLAP, facts, dimensions, schemas, grain |
| 10 | 10_data_architecture.md | Lake, warehouse, lakehouse, ETL/ELT, medallion |
| 11 | 11_solution_design.md | Ingestion → consumption layers |
| 12 | 12_technology_selection.md | Python, SQL, PySpark, Spark, Delta, Databricks |
| 13 | 13_data_pipeline_design.md | Batch/stream, loads, CDC, retries, idempotency |
| 14 | 14_governance_and_security.md | Access, PII, lineage, retention, audit |
| 15 | 15_testing_and_validation.md | DQ rules, reconciliation, tests, acceptance |
| 16 | 16_performance_and_scalability.md | Partitioning, formats, optimisation |
| 17 | 17_deployment_and_operations.md | Environments, CI/CD, monitoring |
| 18 | 18_evaluation_and_business_outcomes.md | KPIs, value, ROI |
| 19 | 19_final_design_review.md | Full review + table specifications |
| – | 20_glossary_and_cheatsheet.md | A–Z terms, key types, interview Q&A |

## Scope boundary
| Included | Not included |
|---|---|
| What tables are, table types, schemas, columns, data types, keys, constraints, relationships, grain | Running `CREATE TABLE` |
| Designing and documenting proposed LogiTrack tables | Creating physical tables |
| Table specifications (design documents) | Any implementation |

**We stop right before the first physical table is created.**

## How every file is written
- Short bullets. One simple LogiTrack example each.
- Comparisons in tables.
- Grouped by category.
- ⭐ marks show importance.
