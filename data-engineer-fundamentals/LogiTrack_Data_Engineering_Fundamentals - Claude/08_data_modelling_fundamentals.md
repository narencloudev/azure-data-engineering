# Step 8 – Data Modelling Fundamentals

Goal: design how data is structured so it is correct, consistent and usable.

## 8.1 What and why
| Question | Answer |
|---|---|
| What is a data model? | A blueprint of data: things, details, rules, links |
| Why needed? | Avoid duplicates, keep data correct, enable queries |
| Example | LogiTrack model says one Order has many Shipments |

## 8.2 Three levels of modelling
| Level | Audience | Shows | LogiTrack example | ⭐ |
|---|---|---|---|---|
| Conceptual | Business | Entities and relationships only | Customer–Order–Shipment | ⭐⭐⭐ |
| Logical | Analysts, architects | + attributes, keys, normalisation | Shipment(shipment_id, status…) | ⭐⭐⭐ |
| Physical | Engineers | + data types, indexes, partitions, storage | `shipment_id STRING`, partition by date | ⭐⭐⭐ |

*(We design conceptual + logical fully, and physical **specifications** only. No creation.)*

## 8.3 Basic building blocks
| Term | Meaning | LogiTrack example | ⭐ |
|---|---|---|---|
| Entity | Thing of interest | Shipment | ⭐⭐⭐ |
| Entity instance | One real example | Shipment SH-9001 | ⭐⭐ |
| Attribute | Fact about entity | weight_kg | ⭐⭐⭐ |
| Relationship | Link between entities | Order *has* Shipments | ⭐⭐⭐ |
| Table (relation) | Rows and columns for an entity | `shipments` | ⭐⭐⭐ |
| Row (record/tuple) | One instance | One shipment | ⭐⭐⭐ |
| Column (field) | One attribute | `status` | ⭐⭐⭐ |
| Schema | Organised collection of tables/objects | `logistics` schema | ⭐⭐⭐ |
| Domain | Allowed values of an attribute | status ∈ {Packed, Delivered…} | ⭐⭐ |
| Degree | Number of columns | 12 | ⭐ |
| Cardinality (of table) | Number of rows | 1.2 M | ⭐ |

## 8.4 Entity types
| Type | Meaning | Example | ⭐ |
|---|---|---|---|
| Strong entity | Exists independently | Customer | ⭐⭐⭐ |
| Weak entity | Depends on another | Order line (needs Order) | ⭐⭐ |
| Associative entity | Resolves many-to-many | Order_Item (Order ↔ Product) | ⭐⭐⭐ |
| Supertype / Subtype | Generalisation | Vehicle → Truck, Van, Bike | ⭐ |
| Reference entity | Fixed list | Status | ⭐⭐ |
| Event entity | Something that happened | Tracking_Event | ⭐⭐⭐ |
| Master entity | Core long-lived | Carrier | ⭐⭐⭐ |

## 8.5 Attribute types
| Type | Meaning | Example | ⭐ |
|---|---|---|---|
| Simple | Cannot split | weight_kg | ⭐⭐ |
| Composite | Can split | Address → street, city, pincode | ⭐⭐ |
| Single-valued | One value | status | ⭐⭐ |
| Multi-valued | Many values | Customer phones | ⭐⭐ |
| Derived | Calculated | delivery_hours | ⭐⭐⭐ |
| Stored | Kept as is | order_ts | ⭐⭐ |
| Mandatory | Required | shipment_id | ⭐⭐ |
| Optional | May be empty | delivered_ts | ⭐⭐ |
| Identifying | Part of key | shipment_id | ⭐⭐ |
| Descriptive | Non-key detail | remarks | ⭐⭐ |

## 8.6 Table types (by purpose)
| Table type | Meaning | LogiTrack example | ⭐ |
|---|---|---|---|
| Master/Entity table | Long-lived entities | `customers`, `carriers` | ⭐⭐⭐ |
| Transaction table | Business events | `orders`, `shipments` | ⭐⭐⭐ |
| Event/Log table | Append-only events | `tracking_events` | ⭐⭐⭐ |
| Reference/Lookup table | Code lists | `status_codes` | ⭐⭐⭐ |
| Bridge/Junction table | Many-to-many link | `order_items` | ⭐⭐⭐ |
| Fact table | Measurements for analysis | `fact_delivery` | ⭐⭐⭐ |
| Dimension table | Context for facts | `dim_carrier` | ⭐⭐⭐ |
| Staging table | Temporary landing | `stg_carrier_file` | ⭐⭐⭐ |
| Audit table | Change history | `shipment_audit` | ⭐⭐ |
| Aggregate/Summary table | Pre-computed totals | `agg_daily_carrier` | ⭐⭐ |
| Quarantine/Reject table | Bad records | `rej_shipments` | ⭐⭐ |
| Control/Metadata table | Pipeline tracking | `etl_run_log` | ⭐⭐ |
| Snapshot table | State at a time | `inventory_snapshot` | ⭐⭐ |
| Temporary table | Short-lived | Session work | ⭐ |

## 8.7 Table object types (storage view)
| Object | Meaning | Example | ⭐ |
|---|---|---|---|
| Managed table | Platform owns data and metadata | Delta table in catalog | ⭐⭐⭐ |
| External table | Data lives outside; metadata only | Table over cloud files | ⭐⭐ |
| View | Saved query, no storage | `v_late_shipments` | ⭐⭐⭐ |
| Materialized view | Saved query, stored result | Daily KPI summary | ⭐⭐ |
| Temp view | Session-only view | Notebook exploration | ⭐ |

## 8.8 Keys — complete family
| Key | Meaning | LogiTrack example | ⭐ |
|---|---|---|---|
| **Super key** | Any column set that uniquely identifies a row (may contain extra columns) | {shipment_id}, {shipment_id, status}, {awb_number, carrier_id} | ⭐⭐ |
| **Candidate key** | Minimal super key (no extra column) | shipment_id; awb_number | ⭐⭐⭐ |
| **Primary key (PK)** | Chosen candidate key; unique, not null | shipment_id | ⭐⭐⭐ |
| **Alternate key** | Candidate keys not chosen as PK | awb_number | ⭐⭐ |
| **Unique key** | Unique but may allow one null | customer_email | ⭐⭐ |
| **Foreign key (FK)** | Column pointing to another table's PK | shipments.carrier_id → carriers.carrier_id | ⭐⭐⭐ |
| **Composite key** | PK of 2+ columns | (order_id, line_no) | ⭐⭐⭐ |
| **Compound key** | Composite where parts are also FKs | (order_id, product_id) in order_items | ⭐ |
| **Natural key** | Real-world business value as key | awb_number, SKU code | ⭐⭐⭐ |
| **Business key** | Identifier business uses to recognise a record | order_number | ⭐⭐⭐ |
| **Surrogate key** | System-generated, no business meaning | shipment_sk = 1001 | ⭐⭐⭐ |
| **Artificial key** | Another name for surrogate key | auto-number id | ⭐ |
| **Smart key** | Key that encodes meaning | "HYD-2026-0001" | ⭐ |
| **Partial key (discriminator)** | Identifies weak entity within its owner | line_no within an order | ⭐ |
| **Self-referencing FK** | FK to same table | employee.manager_id → employee_id | ⭐ |
| **Secondary key** | Column used for lookup, not unique | city | ⭐ |
| **Sort/Cluster key** | Controls physical order | order by event_ts | ⭐⭐ |
| **Partition key** | Splits data into folders/segments | shipment_date | ⭐⭐⭐ |
| **Hash key** | Hash of business key columns | MD5(awb_number) | ⭐⭐ |
| **Degenerate key (dimension)** | Identifier kept in fact with no dimension table | order_number in fact | ⭐⭐ |
| **Durable key** | Never changes even if business key changes | customer_durable_id | ⭐ |
| **Foreign key (non-enforced)** | FK documented but not checked | Delta/Databricks informational FK | ⭐⭐ |

### Super key → Candidate → Primary (flow)
Table `shipments` columns: shipment_id, awb_number, status, weight

| Set | Super key? | Candidate? | Why |
|---|---|---|---|
| {shipment_id} | Yes | Yes | Unique, minimal |
| {awb_number} | Yes | Yes | Unique, minimal |
| {shipment_id, status} | Yes | No | `status` is extra |
| {status} | No | No | Repeats |
| PK chosen | {shipment_id} | – | Alternate key = awb_number |

### Natural vs Surrogate
| Aspect | Natural | Surrogate |
|---|---|---|
| Source | Business | System |
| Meaning | Has meaning | None |
| Stable? | May change (AWB reissued) | Never changes |
| Size | Can be long text | Small integer/hash |
| Example | AWB `AWB778812` | `shipment_sk = 55` |
| Best for | Source tables, matching | Warehouse dimensions, history |

### PK vs Unique vs FK
| Aspect | Primary | Unique | Foreign |
|---|---|---|---|
| Duplicates | No | No | Yes |
| Null | No | One allowed (varies) | Yes |
| Count per table | One | Many | Many |
| Purpose | Identify row | Prevent repeats | Link tables |

## 8.9 Constraints
| Constraint | Meaning | Example | ⭐ |
|---|---|---|---|
| NOT NULL | Value required | shipment_id | ⭐⭐⭐ |
| UNIQUE | No repeats | awb_number | ⭐⭐⭐ |
| PRIMARY KEY | Unique + not null | shipment_id | ⭐⭐⭐ |
| FOREIGN KEY | Must exist in parent | carrier_id in carriers | ⭐⭐⭐ |
| CHECK | Rule on value | weight_kg > 0 | ⭐⭐⭐ |
| DEFAULT | Value if none given | currency = 'INR' | ⭐⭐ |
| Referential actions | Parent change effect (CASCADE, SET NULL, RESTRICT) | Delete order → block if shipments | ⭐⭐ |
| Domain constraint | Allowed set | status list | ⭐⭐ |
| Entity integrity | PK never null | – | ⭐⭐ |
| Referential integrity | FK must match parent | – | ⭐⭐⭐ |
| Business rule constraint | Custom rule | delivered_ts ≥ shipped_ts | ⭐⭐ |

## 8.10 Data types (design view)
| Category | Types | LogiTrack example | ⭐ |
|---|---|---|---|
| Integer | TINYINT, SMALLINT, INT, BIGINT | attempt_no INT | ⭐⭐⭐ |
| Exact decimal | DECIMAL(p,s) | freight_cost DECIMAL(12,2) | ⭐⭐⭐ |
| Approximate | FLOAT, DOUBLE | latitude DOUBLE | ⭐⭐ |
| String | CHAR, VARCHAR, STRING | status STRING | ⭐⭐⭐ |
| Boolean | BOOLEAN | is_late | ⭐⭐⭐ |
| Date | DATE | order_date | ⭐⭐⭐ |
| Time | TIME | slot_start | ⭐ |
| Timestamp | TIMESTAMP, TIMESTAMP_NTZ | event_ts | ⭐⭐⭐ |
| Interval | INTERVAL | transit duration | ⭐ |
| Binary | BINARY | signature image bytes | ⭐ |
| Array | ARRAY<T> | list of phone numbers | ⭐⭐ |
| Struct | STRUCT | address {city, pincode} | ⭐⭐ |
| Map | MAP<K,V> | extra attributes | ⭐ |
| JSON/semi-structured | STRING/VARIANT | raw payload | ⭐⭐ |

### Choosing types
| Rule | Reason | Example |
|---|---|---|
| Money → DECIMAL, never FLOAT | Avoid rounding errors | ₹1,199.99 exact |
| IDs → STRING/BIGINT, not math types | No arithmetic on IDs | Pincode as STRING (leading zero) |
| Time → TIMESTAMP, not text | Enables date math | Delivery duration |
| Smallest suitable size | Storage and speed | Status code as short string |
| Flags → BOOLEAN | Clear meaning | is_returned |

## 8.11 Relationships
| Type | Meaning | LogiTrack example | ⭐ |
|---|---|---|---|
| One-to-One (1:1) | One A ↔ one B | Shipment ↔ Proof of delivery | ⭐⭐⭐ |
| One-to-Many (1:N) | One A ↔ many B | Customer → Orders | ⭐⭐⭐ |
| Many-to-One (N:1) | Reverse of above | Shipments → Carrier | ⭐⭐⭐ |
| Many-to-Many (M:N) | Many A ↔ many B | Orders ↔ Products (via order_items) | ⭐⭐⭐ |
| Self-referencing / Recursive | Entity links to itself | Hub → parent hub | ⭐ |
| Identifying relationship | Child key includes parent key | Order → Order_Line | ⭐⭐ |
| Non-identifying | Child has own key plus FK | Shipment → Carrier | ⭐⭐ |
| Optional vs mandatory | May/must exist | Shipment must have carrier | ⭐⭐⭐ |
| Ternary | Three-way link | Carrier–Route–Vehicle | ⭐ |

### Cardinality and modality (min–max)
| Notation | Meaning | Example |
|---|---|---|
| 0..1 | Zero or one | Shipment has 0..1 return |
| 1..1 | Exactly one | Order has exactly 1 customer |
| 0..N | Zero or many | Customer has 0..N orders |
| 1..N | One or many | Order has 1..N items |

### Resolving many-to-many
`Orders (M) ↔ Products (N)` → create `order_items(order_id FK, product_id FK, qty)`

## 8.12 ER diagram notations
| Notation | Feature | ⭐ |
|---|---|---|
| Chen | Diamonds for relationships; academic | ⭐ |
| Crow's foot | Lines with fork symbols; most common | ⭐⭐⭐ |
| UML class | Class boxes | ⭐ |
| IDEF1X | Formal, US government style | ⭐ |
| Barker | Oracle style | ⭐ |

## 8.13 Normalization
**Purpose:** remove redundancy and update problems.

| Anomaly | Meaning | Example (one wide table) |
|---|---|---|
| Insertion | Cannot add data without other data | Cannot add new carrier until it has a shipment |
| Update | Change in many places | Carrier name stored on 1M rows |
| Deletion | Delete loses other facts | Delete last shipment → lose carrier info |

### Dependencies (needed to understand normal forms)
| Term | Meaning | Example |
|---|---|---|
| Functional dependency | A decides B | shipment_id → status |
| Full dependency | Depends on whole key | (order_id, line_no) → qty |
| Partial dependency | Depends on part of key | (order_id, line_no) → customer_id |
| Transitive dependency | A → B → C | shipment → carrier_id → carrier_name |
| Multi-valued dependency | One key, independent lists | Customer → phones, Customer → emails |
| Join dependency | Table rebuilt only via joins | Rare, 5NF |
| Determinant | Left side of dependency | shipment_id |

### Normal forms
| Form | Rule | Violation example | Fix | ⭐ |
|---|---|---|---|---|
| 1NF | Atomic values, no repeating groups | `phones = "999,888"` | One phone per row | ⭐⭐⭐ |
| 2NF | 1NF + no partial dependency | customer_name in order_items | Move to orders/customers | ⭐⭐⭐ |
| 3NF | 2NF + no transitive dependency | carrier_name in shipments | Move to carriers | ⭐⭐⭐ |
| BCNF | Every determinant is a candidate key | Non-key column decides a key column | Split table | ⭐⭐ |
| 4NF | No multi-valued dependency | Customer phones + emails in one table | Separate tables | ⭐ |
| 5NF | No join dependency | Rare 3-way splits | Decompose | ⭐ |
| 6NF | Temporal—each fact separate with time | History per attribute | Rare | ⭐ |

### LogiTrack normalisation walk-through
| Stage | Table shape |
|---|---|
| Unnormalised | `orders(order_id, customer_name, phones, items_list, carrier_name)` |
| 1NF | Split `phones` and `items_list` into rows |
| 2NF | `order_items(order_id, product_id, qty)`; product name moves to `products` |
| 3NF | carrier_name moves to `carriers`; `shipments.carrier_id` FK |

### Normalization vs Denormalization
| Aspect | Normalised (OLTP) | Denormalised (OLAP) |
|---|---|---|
| Redundancy | Low | Higher by design |
| Joins | Many | Few |
| Write speed | Fast | Slower |
| Read speed | Slower | Fast |
| Use | Operational systems | Reporting, analytics |
| Example | carriers table + FK | carrier_name inside dim/gold table |

## 8.14 Modelling techniques compared
| Technique | Best for | Key idea | ⭐ |
|---|---|---|---|
| ER / Relational (3NF) | OLTP, integration layer | Normalised entities | ⭐⭐⭐ |
| Dimensional (Kimball) | Analytics, BI | Facts + dimensions | ⭐⭐⭐ |
| Data Vault | Enterprise history and auditing | Hubs, Links, Satellites | ⭐⭐ |
| Wide/Flat table | Quick ML/BI | One denormalised table | ⭐⭐ |
| Anchor modelling | Highly changing schemas | 6NF style | ⭐ |
| Document model | JSON apps | Nested documents | ⭐ |
| Key-value / Graph | Special cases | Lookups / relationships | ⭐ |

## 8.15 Data Vault in brief
| Part | Holds | LogiTrack example |
|---|---|---|
| Hub | Business keys | hub_shipment(awb_number) |
| Link | Relationships | link_shipment_carrier |
| Satellite | Descriptive history | sat_shipment_status |

## 8.16 Design process (steps)
1. List business entities.
2. List attributes.
3. Choose business keys.
4. Define relationships and cardinality.
5. Assign PKs/FKs.
6. Normalise to 3NF.
7. Add constraints and data types.
8. Review with business.

## 8.17 LogiTrack proposed entities (conceptual)
| Entity | Description | Key relationships |
|---|---|---|
| Customer | Buyer | 1 → N Orders |
| Order | Purchase request | 1 → N Order Items; 1 → N Shipments |
| Product | Item sold | N ↔ N Orders |
| Order Item | Order line | Order × Product |
| Warehouse | Storage site | 1 → N Shipments |
| Carrier | Transport partner | 1 → N Shipments |
| Shipment | Movement of goods | 1 → N Tracking Events |
| Tracking Event | Status scan | N → 1 Shipment |
| Delivery Attempt | Try at door | N → 1 Shipment |
| Route / Hub | Path/node | Used by Shipment |
| Vehicle / Driver | Transport resources | Assigned to Route |
| Return | Goods returned | 0..1 per Shipment |
| Invoice | Billing | N → 1 Customer/Carrier |
| Address / Location | Place | Customers, hubs |

## 8.18 Naming conventions
| Rule | Example |
|---|---|
| snake_case | delivered_ts |
| Singular or plural – pick one | `shipments` |
| Suffix by type | `_id`, `_ts`, `_date`, `_flag`, `_cnt`, `_amt` |
| Prefix by layer/type | `dim_`, `fact_`, `stg_`, `ref_` |
| No spaces/reserved words | not `order` as column |
