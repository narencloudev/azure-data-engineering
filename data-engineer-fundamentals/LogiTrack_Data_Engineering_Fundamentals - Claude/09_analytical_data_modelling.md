# Step 9 – Analytical Data Modelling

Goal: shape data for fast, easy analysis and reporting.

## 9.1 OLTP vs OLAP
| Aspect | OLTP | OLAP |
|---|---|---|
| Purpose | Run daily operations | Analyse and report |
| Typical action | Insert/update one record | Scan millions, aggregate |
| Users | Staff, apps | Analysts, executives |
| Data | Current | Historical |
| Design | Normalised (3NF) | Dimensional/denormalised |
| Query | Short, simple | Long, complex |
| Size | GB–TB | TB–PB |
| Speed focus | Transaction speed | Query speed |
| Example | OMS saves a new order | "On-time % by carrier by month" |

## 9.2 Other workload terms
| Term | Meaning | Example | ⭐ |
|---|---|---|---|
| OLTP | Online Transaction Processing | WMS scan | ⭐⭐⭐ |
| OLAP | Online Analytical Processing | KPI dashboard | ⭐⭐⭐ |
| HTAP | Hybrid transactional + analytical | Live ops + analytics | ⭐ |
| Operational data store (ODS) | Current integrated operational copy | Today's shipments | ⭐⭐ |
| Data mart | Subject-area subset of warehouse | Carrier performance mart | ⭐⭐⭐ |
| Enterprise data warehouse | Central integrated store | LogiTrack DW | ⭐⭐⭐ |
| Semantic layer | Business-friendly definitions | "On-time %" metric defined once | ⭐⭐ |

## 9.3 Dimensional modelling building blocks
| Term | Meaning | LogiTrack example | ⭐ |
|---|---|---|---|
| Fact table | Measurements of events | `fact_shipment_delivery` | ⭐⭐⭐ |
| Dimension table | Descriptive context | `dim_carrier`, `dim_date` | ⭐⭐⭐ |
| Measure | Numeric fact | freight_cost, delivery_hours | ⭐⭐⭐ |
| Grain | What one fact row represents | One row per shipment | ⭐⭐⭐ |
| Dimension attribute | Descriptor | carrier_name, city | ⭐⭐⭐ |
| Hierarchy | Levels in a dimension | City → State → Region | ⭐⭐⭐ |
| Surrogate key | Warehouse-made key | carrier_sk | ⭐⭐⭐ |
| Foreign key in fact | Link to dimension | carrier_sk | ⭐⭐⭐ |
| Degenerate dimension | ID in fact, no table | order_number | ⭐⭐ |

## 9.4 Grain (most important decision)
| Item | Detail |
|---|---|
| Definition | The exact meaning of one row in the fact table |
| Rule | Declare grain **first**, then pick dimensions and measures |
| Rule | Never mix grains in one fact table |
| Finer grain | More flexible, more rows |
| Coarser grain | Smaller, less detail |

| Candidate grain | Example question it answers |
|---|---|
| One row per tracking event | "How long did each parcel sit at each hub?" |
| One row per shipment | "On-time % by carrier" |
| One row per delivery attempt | "Why do first attempts fail?" |
| One row per shipment per day | "How many parcels were in transit each day?" |
| One row per carrier per day | "Daily carrier summary" |

## 9.5 Fact table types
| Type | Meaning | Example | ⭐ |
|---|---|---|---|
| Transaction fact | One row per event | Each delivery attempt | ⭐⭐⭐ |
| Periodic snapshot | One row per period | Daily warehouse stock | ⭐⭐⭐ |
| Accumulating snapshot | One row per lifecycle; updated as stages pass | Shipment with packed, picked, delivered timestamps | ⭐⭐⭐ |
| Factless fact | Events with no measure | Shipment-assigned-to-driver | ⭐⭐ |
| Aggregate fact | Pre-summarised | Daily carrier KPIs | ⭐⭐ |
| Consolidated fact | Merged from several sources | Planned vs actual | ⭐ |

## 9.6 Measure (additivity) types
| Type | Meaning | Example | ⭐ |
|---|---|---|---|
| Additive | Sum across all dimensions | freight_cost | ⭐⭐⭐ |
| Semi-additive | Sum across some, not time | stock_quantity (not across days) | ⭐⭐⭐ |
| Non-additive | Cannot sum | on_time_percent (recompute from counts) | ⭐⭐⭐ |

## 9.7 Dimension types
| Type | Meaning | Example | ⭐ |
|---|---|---|---|
| Conformed | Shared across facts, same meaning | dim_date, dim_carrier | ⭐⭐⭐ |
| Role-playing | One dimension used several ways | dim_date as order_date, ship_date, delivery_date | ⭐⭐⭐ |
| Junk | Combine small flags | is_fragile, is_cod, is_express | ⭐⭐ |
| Degenerate | Key in fact only | tracking_number | ⭐⭐ |
| Mini-dimension | Split fast-changing attributes | customer risk band | ⭐ |
| Outrigger | Dimension linked to a dimension | carrier → country | ⭐ |
| Shrunken | Subset of dimension | dim_month from dim_date | ⭐ |
| Bridge | Handles many-to-many | shipment ↔ multiple tags | ⭐⭐ |
| Reference/Static | Rarely changes | Status | ⭐⭐ |
| Date/Time dimension | Calendar details | Weekday, festival flag | ⭐⭐⭐ |
| Swappable | Alternate versions | Different hierarchies | ⭐ |

## 9.8 Slowly Changing Dimensions (SCD)
| Type | Behaviour | History kept? | LogiTrack example | ⭐ |
|---|---|---|---|---|
| Type 0 | Never change | Original only | Original sign-up date | ⭐ |
| Type 1 | Overwrite | No | Fix typo in carrier name | ⭐⭐⭐ |
| Type 2 | New row with validity dates | Full | Customer moves city; keep old rows | ⭐⭐⭐ |
| Type 3 | Add "previous value" column | One level | previous_region | ⭐⭐ |
| Type 4 | Separate history table | Full, separate | customer_history | ⭐ |
| Type 6 | Hybrid 1+2+3 | Full + current flag | Current and historical region | ⭐ |
| Type 7 | Dual keys (surrogate + durable) | Full | Query as-was or as-is | ⭐ |

### SCD2 columns
`customer_sk | customer_id | city | effective_from | effective_to | is_current`

## 9.9 Schema designs
| Schema | Structure | Pros | Cons | ⭐ |
|---|---|---|---|---|
| Star | Fact in centre; flat dimensions around | Simple, fastest, BI friendly | Some redundancy | ⭐⭐⭐ |
| Snowflake | Dimensions normalised into sub-tables | Less redundancy | More joins, harder | ⭐⭐⭐ |
| Galaxy / Fact constellation | Many facts share dimensions | Cross-process analysis | Complex | ⭐⭐ |
| Data Vault | Hubs/Links/Satellites | Auditable, flexible | Needs presentation layer | ⭐⭐ |
| One Big Table (OBT) | Everything flat | Simplest queries | Large, redundant | ⭐⭐ |

### Star vs Snowflake
| Aspect | Star | Snowflake |
|---|---|---|
| Dimension | Denormalised | Normalised |
| Joins | Fewer | More |
| Query speed | Faster | Slower |
| Storage | More | Less |
| Maintenance | Easy | Harder |
| Example | `dim_carrier` holds country | `dim_carrier` → `dim_country` |

## 9.10 LogiTrack star schema (design)
**Fact:** `fact_shipment_delivery` — grain: one row per shipment

| Part | Items |
|---|---|
| Keys to dimensions | order_date_sk, ship_date_sk, promised_date_sk, delivery_date_sk, customer_sk, carrier_sk, origin_warehouse_sk, destination_location_sk, product_category_sk, status_sk |
| Degenerate | shipment_id, order_number, awb_number |
| Measures | freight_cost, weight_kg, delivery_hours, dispatch_delay_hours, attempt_count |
| Flags | is_late, is_returned, is_first_attempt_success |

**Dimensions:** `dim_date`, `dim_customer` (SCD2), `dim_carrier`, `dim_warehouse`, `dim_location`, `dim_product`, `dim_status`, `dim_service_level`

**Other facts:** `fact_tracking_event` (grain: event), `fact_delivery_attempt` (grain: attempt), `fact_warehouse_daily_snapshot` (grain: warehouse × day), `fact_invoice_line`

## 9.11 Kimball design steps (4-step)
| Step | Decision | LogiTrack answer |
|---|---|---|
| 1 | Pick business process | Shipment delivery |
| 2 | Declare grain | One row per shipment |
| 3 | Identify dimensions | Date, carrier, customer, location… |
| 4 | Identify facts/measures | Cost, hours, flags |

## 9.12 Bus matrix (processes × dimensions)
| Process | Date | Customer | Carrier | Warehouse | Product | Location |
|---|---|---|---|---|---|---|
| Orders | ✔ | ✔ | | | ✔ | ✔ |
| Shipment delivery | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| Tracking events | ✔ | | ✔ | | | ✔ |
| Warehouse stock | ✔ | | | ✔ | ✔ | |
| Invoicing | ✔ | ✔ | ✔ | | | |

## 9.13 Kimball vs Inmon
| Aspect | Kimball | Inmon |
|---|---|---|
| Approach | Bottom-up, marts first | Top-down, enterprise DW first |
| Model | Dimensional | 3NF warehouse, then marts |
| Speed to value | Faster | Slower |
| Best when | Quick BI needs | Strong enterprise integration |

## 9.14 Handling common design situations
| Situation | Technique | Example |
|---|---|---|
| Late-arriving fact | Reprocess window | Scan arrives 6 h late |
| Late-arriving dimension | Inferred/placeholder member | Unknown carrier row |
| Unknown value | "Unknown" dimension row (key −1) | Missing carrier |
| Many-to-many | Bridge table | Shipment ↔ multiple tags |
| Multiple currencies | Store original + converted | INR and USD |
| Time of day | Separate `dim_time` | Hour of delivery |
| Hierarchies | Flatten (star) or normalise (snowflake) | City → State → Region |
| Multi-valued attributes | Bridge or array column | Delivery tags |

## 9.15 Modelling for lakehouse layers
| Layer | Model style |
|---|---|
| Bronze | Raw as-is, minimal structure |
| Silver | Cleaned, 3NF-like entities, deduplicated |
| Gold | Star schema / aggregates / feature tables |
