# Step 6 – Data Profiling

Goal: look at the real data (read-only) to learn its shape and quality before designing.

## 6.1 What profiling is
- Examining data to summarise structure, content and quality.
- Done on a **sample or copy**, never changing the source.
- Example: scan 100k `shipments` rows to see how many have no `delivered_ts`.

## 6.2 Types of profiling
| Type | Looks at | Example | ⭐ |
|---|---|---|---|
| Structure profiling | Columns, types, formats | `delivered_ts` is a string | ⭐⭐⭐ |
| Content profiling | Values and patterns | Pincode must be 6 digits | ⭐⭐⭐ |
| Relationship profiling | Links between tables | Every shipment has an order? | ⭐⭐⭐ |
| Column profiling | One column's stats | % nulls in `carrier_id` | ⭐⭐⭐ |
| Cross-column profiling | Rules across columns | `delivered_ts ≥ shipped_ts` | ⭐⭐ |
| Cross-table profiling | Rules across tables | Order total = sum of items | ⭐⭐ |
| Time profiling | Patterns over time | Volume spikes at festivals | ⭐⭐ |

## 6.3 Column statistics to collect
| Statistic | Meaning | Example | ⭐ |
|---|---|---|---|
| Row count | Total records | 1,250,000 | ⭐⭐⭐ |
| Null count/% | Missing values | 4% null phone | ⭐⭐⭐ |
| Distinct count | Unique values | 8 carriers | ⭐⭐⭐ |
| Min / Max | Range | Earliest 2024-01-01 | ⭐⭐⭐ |
| Mean / Median | Centre | Avg weight 2.3 kg | ⭐⭐ |
| Standard deviation | Spread | High → outliers | ⭐ |
| Mode | Most frequent | Status = Delivered | ⭐⭐ |
| Length (min/max) | String size | Pincode length 6 | ⭐⭐ |
| Pattern/format | Shape | `SH-\d{6}` | ⭐⭐⭐ |
| Cardinality | Uniqueness level | `shipment_id` very high | ⭐⭐ |
| Value distribution | Frequency list | 70% Delivered | ⭐⭐ |
| Data type inferred | Real type | "123" stored as text | ⭐⭐⭐ |

## 6.4 Data quality dimensions
| Dimension | Question | LogiTrack example | ⭐ |
|---|---|---|---|
| Completeness | Is anything missing? | Missing `delivered_ts` for delivered shipments | ⭐⭐⭐ |
| Uniqueness | Any duplicates? | Same event twice | ⭐⭐⭐ |
| Validity | Follows format/rules? | Status "Deliverd" typo | ⭐⭐⭐ |
| Accuracy | Matches reality? | Weight 0 kg | ⭐⭐⭐ |
| Consistency | Same across systems? | City "Hyd" vs "Hyderabad" | ⭐⭐⭐ |
| Timeliness | Fresh enough? | Carrier file arrives at noon, not 6 AM | ⭐⭐⭐ |
| Integrity | Links valid? | Shipment points to missing carrier | ⭐⭐⭐ |
| Conformity | Standard format? | Dates all `YYYY-MM-DD` | ⭐⭐ |
| Precision | Right detail? | Cost rounded to ₹ not paise | ⭐ |
| Reasonableness | Makes sense? | Delivery in −2 hours | ⭐⭐ |
| Lineage/Traceability | Can trace origin? | Know source file | ⭐ |

## 6.5 Typical problems found
| Problem | Example | ⭐ |
|---|---|---|
| Nulls | No pincode | ⭐⭐⭐ |
| Blanks vs null | `''` vs `NULL` | ⭐⭐ |
| Placeholder values | `N/A`, `9999-12-31`, `-1` | ⭐⭐ |
| Exact duplicates | Row repeated | ⭐⭐⭐ |
| Near duplicates | "Ravi Kumar" / "Ravi Kumr" | ⭐⭐ |
| Inconsistent case/spacing | " delivered " vs "DELIVERED" | ⭐⭐⭐ |
| Wrong data type | Amount "₹1,200" as text | ⭐⭐⭐ |
| Mixed date formats | `05/12/26` vs `2026-12-05` | ⭐⭐⭐ |
| Time zone mismatch | UTC vs IST | ⭐⭐⭐ |
| Outliers | Weight 9,000 kg | ⭐⭐ |
| Orphan records | Shipment w/o order | ⭐⭐⭐ |
| Out-of-sequence events | Delivered before shipped | ⭐⭐⭐ |
| Invalid codes | Carrier code "ZZ" | ⭐⭐ |
| Encoding issues | "Å›" garbled characters | ⭐ |
| Truncated values | Address cut at 50 chars | ⭐ |
| Schema drift | New column appears | ⭐⭐ |
| Late/missing files | No file on Sunday | ⭐⭐ |

## 6.6 Profiling techniques
| Technique | Example | ⭐ |
|---|---|---|
| SQL summary queries | `COUNT`, `COUNT DISTINCT`, `MIN/MAX` | ⭐⭐⭐ |
| Pattern matching (regex) | Validate shipment ID | ⭐⭐ |
| Frequency analysis | Count per status | ⭐⭐⭐ |
| Sampling | Random 1% | ⭐⭐ |
| Visual profiling | Histogram of delivery time | ⭐ |
| Automated profilers | Spark `describe`, Databricks data profile | ⭐⭐ |
| Rule-based validation | Delivered ≥ Shipped | ⭐⭐⭐ |
| Comparison with source totals | Row count vs source | ⭐⭐ |

## 6.7 Profile result example (LogiTrack `shipments`)
| Column | Type found | Null % | Distinct | Issue | Action idea |
|---|---|---|---|---|---|
| shipment_id | text | 0 | 1,249,800 | 200 duplicates | Deduplicate |
| carrier_id | int | 2 | 9 | 1 invalid code | Map/flag |
| shipped_ts | text | 0 | – | Mixed formats | Standardise |
| delivered_ts | text | 31 | – | Some < shipped_ts | Flag error |
| weight_kg | decimal | 1 | – | Max 9,000 | Outlier rule |
| status | text | 0 | 14 | Spelling variants | Standard list |

## 6.8 Data cleansing actions (decided later, noted now)
| Action | Meaning | Example |
|---|---|---|
| Standardise | Same format | "Hyd" → "Hyderabad" |
| Deduplicate | Remove repeats | Keep latest event |
| Impute | Fill missing | Default status |
| Flag | Mark, keep | `is_invalid_date = true` |
| Reject/quarantine | Send to error table | Orphan shipment |
| Convert type | Fix type | Text → timestamp |
| Trim/clean | Remove spaces | " delivered" |
| Derive | Compute | `delivery_days` |
| Enrich | Add info | Add city from pincode |

## 6.9 Profiling output
- Data quality report
- Issue log with severity
- Draft quality rules
- Data dictionary (first version)
- Go/no-go on each source
