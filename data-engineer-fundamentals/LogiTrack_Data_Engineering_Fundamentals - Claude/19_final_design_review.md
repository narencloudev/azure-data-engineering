# Step 19 – Final Design Review

Goal: review the whole design and document table specifications **before implementation**.
No `CREATE TABLE` is run here. These are design documents only.

---

## Part A – Tables: what, why, types (recap)
| Question | Answer |
|---|---|
| What is a table? | Rows and columns storing one kind of thing |
| Why tables? | Organise, query, secure, and relate data |
| Table types used | Raw (bronze), cleansed entity (silver), dimension, fact, aggregate, reference, quarantine, control |
| Schema | Group of tables: `bronze`, `silver`, `gold`, `ref`, `ops` |
| Grain | What one row means (declared for every table) |

## Part B – Naming and design standards
| Standard | Rule |
|---|---|
| Catalog | `logitrack_<env>` (dev/test/uat/prod) |
| Schemas | `bronze`, `silver`, `gold`, `ref`, `ops` |
| Table names | snake_case; prefixes `brz_`, `slv_`, `dim_`, `fact_`, `agg_`, `ref_`, `rej_` |
| Column suffixes | `_id` business key, `_sk` surrogate, `_ts` timestamp, `_date`, `_flag`, `_amt`, `_kg` |
| Timestamps | UTC stored; IST for display |
| Money | DECIMAL(12,2), currency INR |
| Metadata columns | `ingest_ts`, `source_system`, `batch_id`, `record_hash` |

---

## Part C – Table specifications

Legend: **PK** primary key, **FK** foreign key, **BK** business key, **SK** surrogate key, **N** nullable, **Y** required.

### C1. Bronze layer (raw, as received)
| Table | Grain | Source | Load | Partition | Notes |
|---|---|---|---|---|---|
| brz_oms_orders | One change record per order change | OMS CDC | Append | ingest_date | Keeps op type (I/U/D) |
| brz_oms_customers | One change per customer | OMS CDC | Append | ingest_date | Contains PII |
| brz_tms_shipments | One change per shipment | TMS CDC | Append | ingest_date | |
| brz_wms_pick_pack | One scan per pick/pack | WMS | Append | ingest_date | |
| brz_carrier_events | One API event | Carrier API | Append | event_date | Raw JSON kept |
| brz_carrier_daily_file | One row per file line | SFTP CSV | Append | file_date | `source_file` stored |
| brz_vehicle_gps | One GPS ping | Kafka | Streaming append | ping_date | High volume |
| brz_finance_invoices | One invoice line | ERP | Incremental | ingest_date | |
| brz_crm_tickets | One ticket change | CRM API | Incremental | ingest_date | |
| brz_master_files | One row per master file line | Excel/CSV | Full | load_date | Carriers, hubs |

Bronze common columns: all source columns as strings/raw + `ingest_ts`, `source_system`, `source_file`, `batch_id`, `raw_payload`.

### C2. Silver layer (cleansed, conformed)

**slv_customers** — grain: one row per customer (current)
| Column | Type | Key | Null | Rule |
|---|---|---|---|---|
| customer_id | STRING | PK / BK | Y | Trim, upper |
| customer_name | STRING | | Y | Title case |
| customer_type | STRING | | Y | B2B / B2C |
| phone_hash | STRING | | N | Hash of phone (PII) |
| email_hash | STRING | | N | Hash of email |
| city | STRING | | N | Standard city list |
| state | STRING | | N | Standard state list |
| pincode | STRING | | N | 6 digits |
| created_ts | TIMESTAMP | | Y | UTC |
| updated_ts | TIMESTAMP | | Y | UTC |
| is_deleted | BOOLEAN | | Y | Soft delete |

**slv_orders** — grain: one row per order
| Column | Type | Key | Null | Rule |
|---|---|---|---|---|
| order_id | STRING | PK / BK | Y | |
| order_number | STRING | AK | Y | Business reference |
| customer_id | STRING | FK → slv_customers | Y | |
| order_ts | TIMESTAMP | | Y | UTC |
| order_status | STRING | | Y | Standard list |
| order_amt | DECIMAL(12,2) | | Y | ≥ 0 |
| currency_code | STRING | | Y | Default INR |
| promised_delivery_ts | TIMESTAMP | | N | SLA basis |
| is_cancelled | BOOLEAN | | Y | |

**slv_order_items** — grain: one row per order line
| Column | Type | Key | Null | Rule |
|---|---|---|---|---|
| order_id | STRING | PK (part), FK | Y | |
| line_no | INT | PK (part) | Y | ≥ 1 |
| product_id | STRING | FK → slv_products | Y | |
| quantity | INT | | Y | > 0 |
| unit_price_amt | DECIMAL(12,2) | | Y | ≥ 0 |

**slv_products** — grain: one row per product (SKU)
| Column | Type | Key | Null | Rule |
|---|---|---|---|---|
| product_id | STRING | PK / BK (SKU) | Y | |
| product_name | STRING | | Y | |
| category | STRING | | N | |
| weight_kg | DECIMAL(8,2) | | N | > 0 |
| is_fragile | BOOLEAN | | Y | |

**slv_warehouses** — grain: one row per warehouse
| Column | Type | Key | Null | Rule |
|---|---|---|---|---|
| warehouse_id | STRING | PK / BK | Y | |
| warehouse_name | STRING | | Y | |
| city, state | STRING | | Y | |
| latitude, longitude | DOUBLE | | N | |
| is_active | BOOLEAN | | Y | |

**slv_carriers** — grain: one row per carrier
| Column | Type | Key | Null | Rule |
|---|---|---|---|---|
| carrier_id | STRING | PK / BK | Y | |
| carrier_name | STRING | | Y | |
| carrier_type | STRING | | Y | Partner / Own fleet |
| service_levels | ARRAY<STRING> | | N | Express, Standard |
| contract_start_date | DATE | | N | |
| is_active | BOOLEAN | | Y | |

**slv_shipments** — grain: one row per shipment (current state)
| Column | Type | Key | Null | Rule |
|---|---|---|---|---|
| shipment_id | STRING | PK / BK | Y | |
| awb_number | STRING | AK (unique) | Y | Carrier tracking no. |
| order_id | STRING | FK → slv_orders | Y | Via crosswalk |
| warehouse_id | STRING | FK → slv_warehouses | Y | |
| carrier_id | STRING | FK → slv_carriers | Y | |
| service_level | STRING | | Y | |
| origin_pincode, dest_pincode | STRING | | Y | 6 digits |
| weight_kg | DECIMAL(8,2) | | N | 0.01–5000 |
| packed_ts | TIMESTAMP | | N | |
| picked_up_ts | TIMESTAMP | | N | ≥ packed_ts |
| shipped_ts | TIMESTAMP | | N | |
| promised_ts | TIMESTAMP | | Y | |
| delivered_ts | TIMESTAMP | | N | ≥ shipped_ts |
| current_status | STRING | | Y | Standard list |
| freight_cost_amt | DECIMAL(12,2) | | N | ≥ 0 |
| updated_ts | TIMESTAMP | | Y | |

**slv_tracking_events** — grain: one row per tracking event
| Column | Type | Key | Null | Rule |
|---|---|---|---|---|
| event_id | STRING | PK / BK | Y | Dedup key |
| shipment_id | STRING | FK → slv_shipments | Y | |
| event_ts | TIMESTAMP | | Y | UTC |
| event_status | STRING | | Y | Mapped via ref_status_codes |
| location_code | STRING | FK → slv_hubs | N | |
| source_system | STRING | | Y | |
| received_ts | TIMESTAMP | | Y | For late-data analysis |

**slv_delivery_attempts** — grain: one row per attempt
| Column | Type | Key | Null | Rule |
|---|---|---|---|---|
| shipment_id | STRING | PK (part), FK | Y | |
| attempt_no | INT | PK (part) | Y | ≥ 1 |
| attempt_ts | TIMESTAMP | | Y | |
| outcome | STRING | | Y | Delivered / Failed |
| failure_reason | STRING | | N | Reason code |
| agent_id | STRING | | N | |
| pod_reference | STRING | | N | |

**slv_hubs**, **slv_vehicles**, **slv_drivers**, **slv_returns**, **slv_invoices** — follow the same pattern (PK = business key, FK to parents, audit timestamps).

| Table | Grain | PK | Main FKs |
|---|---|---|---|
| slv_hubs | One per hub | hub_id | – |
| slv_vehicles | One per vehicle | vehicle_id | carrier_id |
| slv_drivers | One per driver | driver_id | carrier_id |
| slv_returns | One per return | return_id | shipment_id |
| slv_invoices | One per invoice line | invoice_id + line_no | carrier_id / customer_id |
| slv_vehicle_gps | One ping | vehicle_id + ping_ts | vehicle_id |

### C3. Gold layer – dimensions
| Table | Grain | SK | BK | SCD | Key attributes |
|---|---|---|---|---|---|
| dim_date | One per calendar date | date_sk (yyyymmdd) | date | 0 | day, week, month, quarter, year, weekday, is_weekend, is_festival |
| dim_customer | One per customer version | customer_sk | customer_id | 2 | name, type, city, state, effective_from/to, is_current |
| dim_carrier | One per carrier version | carrier_sk | carrier_id | 2 | name, type, service levels |
| dim_warehouse | One per warehouse | warehouse_sk | warehouse_id | 1 | name, city, state, region |
| dim_location | One per pincode | location_sk | pincode | 1 | city, state, region, zone |
| dim_product | One per product | product_sk | product_id | 1 | name, category, is_fragile |
| dim_status | One per status | status_sk | status_code | 0 | status name, is_final, is_success |
| dim_service_level | One per service level | service_level_sk | code | 0 | name, SLA hours |

All dimensions include an **Unknown member** (SK = −1) for missing values.

### C4. Gold layer – facts
**fact_shipment_delivery** — grain: one row per shipment (accumulating snapshot)
| Column group | Columns |
|---|---|
| Keys (SK, FK) | order_date_sk, ship_date_sk, promised_date_sk, delivery_date_sk, customer_sk, carrier_sk, warehouse_sk, origin_location_sk, destination_location_sk, status_sk, service_level_sk |
| Degenerate | shipment_id (PK), order_number, awb_number |
| Measures | weight_kg, freight_cost_amt, delivery_hours, dispatch_delay_hours, attempt_count |
| Flags | is_late, is_delivered, is_returned, is_first_attempt_success |
| Audit | etl_loaded_ts, batch_id |

**fact_tracking_event** — grain: one event; keys: date_sk, carrier_sk, location_sk, status_sk, shipment_id; measure: hours_since_previous_event.

**fact_delivery_attempt** — grain: one attempt; keys: date_sk, carrier_sk, location_sk; measures: attempt_no, success_flag; degenerate: shipment_id.

**fact_warehouse_daily** — grain: warehouse × day (periodic snapshot); measures: orders_received, orders_packed, orders_dispatched, avg_pack_minutes.

**fact_invoice_line** — grain: one invoice line; measures: base_amt, tax_amt, total_amt.

### C5. Gold layer – aggregates
| Table | Grain | Measures |
|---|---|---|
| agg_daily_carrier_kpi | carrier × day | shipments, delivered, late, on_time_pct, avg_delivery_hours, cost_per_delivery |
| agg_daily_warehouse_kpi | warehouse × day | dispatched, avg_dispatch_delay |
| agg_monthly_route_kpi | route × month | volume, avg_transit_hours, late_pct |
| agg_return_reason | product category × month | returns, return_rate |

### C6. Reference tables (ref schema)
| Table | Purpose | Key |
|---|---|---|
| ref_status_codes | Source code → standard status | source_system + source_code |
| ref_failure_reasons | Failure reason standardisation | reason_code |
| ref_carrier_crosswalk | Carrier IDs across systems | source_system + source_carrier_id |
| ref_order_shipment_crosswalk | OMS order ↔ TMS shipment IDs | order_id + shipment_id |
| ref_pincode_master | Pincode → city/state/zone | pincode |
| ref_sla_rules | Service level → promised hours | service_level |

### C7. Quarantine and control tables (ops schema)
| Table | Grain | Key columns |
|---|---|---|
| rej_records | One rejected record | batch_id, source_table, record_key, rule_name, reason, rejected_ts, raw_record |
| ops_pipeline_run_log | One task run | run_id, pipeline, task, start_ts, end_ts, status, rows_in, rows_out, rows_rejected |
| ops_watermark | One per source | source_name, last_processed_ts / offset |
| ops_dq_results | One rule result per run | run_id, rule_id, table, result, failed_count |
| ops_file_log | One per ingested file | file_name, file_size, row_count, status, loaded_ts |

---

## Part D – Relationship summary (ER overview)
| Parent | Child | Cardinality | FK |
|---|---|---|---|
| customers | orders | 1 : N | orders.customer_id |
| orders | order_items | 1 : N | order_items.order_id |
| products | order_items | 1 : N | order_items.product_id |
| orders | shipments | 1 : N | shipments.order_id |
| warehouses | shipments | 1 : N | shipments.warehouse_id |
| carriers | shipments | 1 : N | shipments.carrier_id |
| shipments | tracking_events | 1 : N | tracking_events.shipment_id |
| shipments | delivery_attempts | 1 : N | delivery_attempts.shipment_id |
| shipments | returns | 1 : 0..1 | returns.shipment_id |
| carriers | vehicles / drivers | 1 : N | carrier_id |
| orders ↔ products | – | M : N | resolved by order_items |

---

## Part E – Final review checklists

### E1. Business alignment
| Check | Status |
|---|---|
| Every business problem has a requirement | ☐ |
| Every requirement has a KPI or data need | ☐ |
| Every KPI has defined formula and owner | ☐ |
| Stakeholders signed off glossary | ☐ |

### E2. Data and modelling
| Check | Status |
|---|---|
| All sources inventoried and owned | ☐ |
| Profiling issues logged with actions | ☐ |
| Source-to-target mapping complete | ☐ |
| Every table has grain, PK, BK, FKs | ☐ |
| Normalised to 3NF in Silver | ☐ |
| Star schema validated with bus matrix | ☐ |
| SCD types decided per dimension | ☐ |
| Data types and constraints specified | ☐ |
| Unknown member rows planned | ☐ |

### E3. Architecture and pipeline
| Check | Status |
|---|---|
| Medallion layers defined | ☐ |
| Load type per source decided | ☐ |
| Idempotency approach defined | ☐ |
| Retry, alert, quarantine designed | ☐ |
| Orchestration schedule meets 07:00 SLA | ☐ |
| Late-data / watermark handling set | ☐ |

### E4. Governance, quality and security
| Check | Status |
|---|---|
| PII columns classified and masked | ☐ |
| Roles and privileges mapped | ☐ |
| Retention periods defined | ☐ |
| Lineage and catalog plan ready | ☐ |
| DQ rules mapped to layers with severity | ☐ |
| Reconciliation checks defined | ☐ |
| Test strategy and acceptance criteria agreed | ☐ |

### E5. Operations and value
| Check | Status |
|---|---|
| Environments and CI/CD planned | ☐ |
| Monitoring, logging, alerts designed | ☐ |
| Runbooks and support model defined | ☐ |
| RTO/RPO agreed | ☐ |
| Performance and cost targets set | ☐ |
| Success metrics and baseline recorded | ☐ |

---

## Part F – Risks and open items
| Risk | Impact | Mitigation |
|---|---|---|
| No shared order–shipment ID | Wrong joins | Crosswalk table + matching rules |
| Carrier changes JSON format | Pipeline break | Schema checks, flexible Bronze |
| Late scans change KPIs | Moving numbers | Reprocessing window, communicate cut-off |
| PII exposure | Legal and trust | Masking, RBAC, audit |
| Scope creep | Delay | MoSCoW and change control |
| Source downtime | Stale data | Retries, alerts, SLAs with owners |
| Cost overrun | Budget | Autoscale, auto-terminate, monitoring |

## Part G – Review outcome and approval
| Decision | Meaning |
|---|---|
| Approved | Proceed to implementation |
| Approved with conditions | Fix listed items first |
| Rejected | Redesign needed |

| Sign-off role | Name | Date |
|---|---|---|
| Business owner | | |
| Data architect | | |
| Data engineering lead | | |
| Security/Governance | | |
| QA lead | | |

## Part H – Scope boundary reached
**Design complete.** Next phase (outside this course): implementation – creating physical tables, building pipelines, running tests.
