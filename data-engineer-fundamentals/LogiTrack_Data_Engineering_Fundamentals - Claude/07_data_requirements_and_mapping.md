# Step 7 – Data Requirements and Mapping

Goal: decide exactly which fields are needed and how each travels from source to target.

## 7.1 Key terms
| Term | Meaning | Example | ⭐ |
|---|---|---|---|
| Data element | One piece of data | `delivered_ts` | ⭐⭐⭐ |
| Data dictionary | Catalogue of fields and meanings | `weight_kg`: parcel weight in kg | ⭐⭐⭐ |
| Business glossary | Business term definitions | "Late" = delivered after promised date | ⭐⭐⭐ |
| Source-to-target mapping (STTM) | Field-level link source → target | TMS.`ref_no` → `shipment_id` | ⭐⭐⭐ |
| Transformation rule | How value changes | Upper-case status | ⭐⭐⭐ |
| Business key | ID the business uses | `awb_number` | ⭐⭐⭐ |
| Surrogate key | System-made ID | `shipment_sk = 1001` | ⭐⭐⭐ |
| Reference/lookup data | Fixed code lists | Status codes | ⭐⭐ |
| Master data | Core shared entities | Customers, carriers | ⭐⭐⭐ |
| Transactional data | Event records | Each scan | ⭐⭐⭐ |
| Metadata | Data about data | Column type, owner | ⭐⭐⭐ |
| Crosswalk | Maps IDs between systems | OMS id ↔ TMS id | ⭐⭐ |

## 7.2 Data requirement identification (by KPI)
| KPI | Fields required | Source |
|---|---|---|
| On-Time % | promised_ts, delivered_ts, shipment_id, carrier_id | TMS, carrier API |
| Dispatch Delay | packed_ts, picked_up_ts, warehouse_id | WMS, TMS |
| Cost per Delivery | freight_cost, shipment_id | Finance |
| Return Rate | return_flag, reason, order_id | OMS, CRM |
| Carrier Score | on-time, damage, cost | Combined |

## 7.3 Mapping template
| Source system | Source field | Source type | Target field | Target type | Transformation | Rule/notes | Nullable |
|---|---|---|---|---|---|---|---|
| TMS | ref_no | string | shipment_id | string | trim, upper | Business key | No |
| Carrier API | scan_time | string (ISO) | event_ts | timestamp | convert to IST | Required | No |
| TMS | wt | string | weight_kg | decimal(8,2) | cast; if >5000 flag | Outlier rule | Yes |
| OMS | cust_nm | string | customer_name | string | title case | PII | No |
| Carrier file | status_cd | string | delivery_status | string | map via status lookup | Unknown → "UNMAPPED" | No |
| Finance | amt | string | freight_cost_inr | decimal(12,2) | remove ₹ and commas | INR only | No |

## 7.4 Transformation types
| Type | Meaning | Example | ⭐ |
|---|---|---|---|
| Direct move | Copy as is | order_id | ⭐⭐⭐ |
| Type conversion | Change data type | "123" → 123 | ⭐⭐⭐ |
| Rename | Business-friendly name | `wt` → `weight_kg` | ⭐⭐⭐ |
| Cleansing | Fix bad data | Trim spaces | ⭐⭐⭐ |
| Standardisation | Common format | Dates → UTC | ⭐⭐⭐ |
| Derivation | Calculate | `delivery_days` | ⭐⭐⭐ |
| Lookup/enrichment | Join reference | Carrier name from ID | ⭐⭐⭐ |
| Aggregation | Summarise | Daily count per carrier | ⭐⭐⭐ |
| Filtering | Keep subset | Exclude test orders | ⭐⭐ |
| Splitting | Break one into many | Address → city, state | ⭐⭐ |
| Merging/concatenation | Combine | first + last name | ⭐⭐ |
| Flattening | Unnest JSON | scan.events[] → rows | ⭐⭐⭐ |
| Pivot/unpivot | Rotate | Status columns → rows | ⭐ |
| Deduplication | Remove repeats | Latest event wins | ⭐⭐⭐ |
| Masking/hashing | Protect | Hash phone | ⭐⭐⭐ |
| Default handling | Fill missing | Null → "Unknown" | ⭐⭐ |
| Conditional logic | If/else | If delivered_ts > promised → Late | ⭐⭐⭐ |
| Key generation | Make surrogate keys | Hash of business key | ⭐⭐ |

## 7.5 Derived field examples
| Derived field | Rule |
|---|---|
| is_late | `delivered_ts > promised_ts` |
| delivery_hours | `delivered_ts − shipped_ts` in hours |
| dispatch_delay_hours | `picked_up_ts − packed_ts` |
| order_date | date part of `order_ts` |
| is_first_attempt_success | `attempt_no = 1 AND status='Delivered'` |

## 7.6 Standard rules to document
| Rule | Example |
|---|---|
| Null handling | Missing city → "Unknown" |
| Default values | Currency = INR |
| Date/time standard | Store UTC, show IST |
| Naming convention | snake_case, lower-case |
| Code mapping | `DLV`→Delivered, `OFD`→Out for delivery |
| Precision | Money 2 decimals |
| History handling | Keep every status change |
| Reject rule | Missing shipment_id → quarantine |

## 7.7 Status code lookup (reference data example)
| Source code | Standard status |
|---|---|
| DLV, DELIVERED, Delivered | DELIVERED |
| OFD, OUT_FOR_DEL | OUT_FOR_DELIVERY |
| RTO | RETURN_TO_ORIGIN |
| FAIL, UNDELIVERED | ATTEMPT_FAILED |

## 7.8 Data dictionary entry (template)
| Attribute | Value |
|---|---|
| Name | delivered_ts |
| Business definition | Time delivery was completed with POD |
| Technical type | timestamp |
| Format | UTC, ISO-8601 |
| Source | Carrier API `delivered_at` |
| Allowed values | ≥ shipped_ts |
| Nullable | Yes until delivered |
| Sensitive | No |
| Owner | Ops data steward |
| Example | 2026-05-12T09:40:00Z |

## 7.9 Mapping quality checks
- Every target field has a source or a rule.
- Every source field is used or intentionally ignored.
- Every KPI traces back to source fields (traceability).
- Business and technical teams sign off.

## 7.10 Output of this step
- Data dictionary
- Source-to-target mapping sheet
- Lookup/reference lists
- Transformation rule catalogue
