# Step 5 – Source System Analysis

Goal: find where data lives, in what form, who owns it, and how to get it.

## 5.1 LogiTrack source inventory
| Source | Type | Format | Owner | Holds | Frequency | ⭐ |
|---|---|---|---|---|---|---|
| OMS (Order Mgmt System) | OLTP database (PostgreSQL) | Tables | Sales IT | Orders, customers | Continuous | ⭐⭐⭐ |
| WMS (Warehouse Mgmt) | OLTP database (SQL Server) | Tables | Warehouse IT | Stock, pick/pack | Continuous | ⭐⭐⭐ |
| TMS (Transport Mgmt) | Application DB | Tables | Logistics IT | Shipments, routes | Continuous | ⭐⭐⭐ |
| Carrier tracking API | REST API | JSON | Carrier | Scan events | Every few minutes | ⭐⭐⭐ |
| Carrier daily files | Flat files via SFTP | CSV | Carrier | Delivery status | Daily | ⭐⭐ |
| Vehicle GPS | IoT stream | JSON via Kafka | Fleet team | Location pings | Every 30 s | ⭐⭐ |
| Finance/ERP | ERP DB | Tables/Excel | Finance | Invoices, rates | Daily | ⭐⭐ |
| Support system (CRM) | SaaS API | JSON | Support | Tickets | Hourly | ⭐ |
| Master data sheets | Spreadsheets | XLSX | Ops | Carrier list, hubs | Ad hoc | ⭐ |
| Weather API (optional) | Public API | JSON | Third party | Weather | Hourly | ⭐ |

## 5.2 Source types
| Type | Meaning | Example | ⭐ |
|---|---|---|---|
| Operational DB (OLTP) | Live app database | OMS PostgreSQL | ⭐⭐⭐ |
| File | Exported file | Carrier CSV | ⭐⭐⭐ |
| API | Request/response service | Tracking REST API | ⭐⭐⭐ |
| Stream | Continuous events | GPS via Kafka | ⭐⭐⭐ |
| SaaS application | Cloud app | CRM tickets | ⭐⭐ |
| Message queue | Buffer of messages | RabbitMQ order events | ⭐⭐ |
| Logs | Machine text records | App logs | ⭐ |
| Spreadsheet | Manual file | Carrier master list | ⭐⭐ |
| Legacy / mainframe | Old system | Old billing system | ⭐ |
| Third-party data | External provider | Pincode database | ⭐ |

## 5.3 Data formats
| Format | Structure type | Strength | Weakness | Example |
|---|---|---|---|---|
| CSV | Structured text | Simple, universal | No types, delimiter issues | Carrier file |
| JSON | Semi-structured | Nested, flexible | Schema drift | API response |
| XML | Semi-structured | Self-describing | Verbose | Old carrier feed |
| Parquet | Columnar binary | Fast analytics, compressed | Not human-readable | Landing optimised |
| Avro | Row binary | Schema evolution, streaming | Slower for analytics | Kafka messages |
| ORC | Columnar binary | Good for Hive | Less used in Databricks | Legacy lake |
| Excel (XLSX) | Spreadsheet | Familiar | Manual errors | Hub list |
| Delta | Table format on Parquet | ACID, time travel | Needs Delta-aware tools | Silver tables |
| Text/log | Unstructured | Simple | Hard to parse | Server logs |
| Image/PDF | Unstructured | Evidence | Needs OCR | POD photo |

## 5.4 Data structure types
| Type | Meaning | Example |
|---|---|---|
| Structured | Fixed rows/columns | Orders table |
| Semi-structured | Tags/keys, flexible | JSON scan events |
| Unstructured | No schema | POD images, emails |

## 5.5 Source questions checklist
| Question | Why | Example |
|---|---|---|
| Who owns it? | Approvals and support | Sales IT |
| What system version? | Compatibility | PostgreSQL 14 |
| How to access? | Connection method | JDBC / API key / SFTP |
| Is it production? | Avoid load impact | Use read replica |
| Volume? | Sizing | 2 M rows/day |
| Frequency? | Schedule | Every 10 min |
| Change tracking? | Incremental load | `updated_at` column |
| Deletes captured? | Accuracy | Soft delete flag |
| Primary key present? | Dedup and merge | `order_id` |
| Schema stability? | Break risk | Carrier changes JSON |
| Documentation? | Understanding | Data dictionary |
| SLA of source? | Dependency | Files by 6 AM |
| Sensitive data? | Security | Phone, address |
| Time zone? | Consistency | UTC vs IST |
| Cost/licensing? | Budget | API call limits |

## 5.6 Access / extraction methods
| Method | Meaning | Example | ⭐ |
|---|---|---|---|
| JDBC/ODBC pull | Query DB directly | Read OMS orders | ⭐⭐⭐ |
| Database replica | Read copy of prod | Avoid slowing OMS | ⭐⭐ |
| CDC (log-based) | Read DB change log | Debezium on OMS | ⭐⭐⭐ |
| File drop (SFTP) | Files placed for pickup | Carrier CSV | ⭐⭐⭐ |
| API pull | Call endpoint | Tracking API | ⭐⭐⭐ |
| Webhook (push) | Source calls you | Carrier pushes events | ⭐⭐ |
| Streaming subscribe | Consume topic | Kafka GPS | ⭐⭐⭐ |
| Export/dump | Manual extract | One-time history | ⭐⭐ |
| Cloud storage share | Shared bucket | Finance exports | ⭐⭐ |

## 5.7 Source data challenges
| Challenge | Example | Handling idea |
|---|---|---|
| Different IDs | OMS `order_id` vs TMS `ref_no` | Mapping/crosswalk |
| Different formats | Dates `12/05/26` vs `2026-05-12` | Standardise |
| Late-arriving data | Scan arrives hours later | Reprocessing window |
| Duplicates | Same event sent twice | Dedup by event_id |
| Schema drift | New JSON field appears | Flexible landing, schema checks |
| API limits | 1000 calls/hour | Batching, backoff |
| Source downtime | WMS maintenance | Retry, alerts |
| Data silos | Each team owns a piece | Central platform |
| Missing keys | No shared shipment ID | Build matching rule |

## 5.8 Source-to-ownership map (RACI idea)
| Role | Meaning | Example |
|---|---|---|
| Data owner | Accountable for data | Ops head owns shipments |
| Data steward | Guards quality | Ops analyst |
| Data custodian | Technical keeper | Source DBA |
| Data consumer | Uses data | BI team |

## 5.9 Source-to-use matrix
| Business need | Source needed |
|---|---|
| On-time % | TMS + carrier events |
| Dispatch delay | WMS + TMS |
| Cost per delivery | Finance + TMS |
| Return rate | OMS + support |
| Live tracking | GPS + carrier API |

## 5.10 Output of this step
- Source inventory
- Connection and access plan
- Data owner list
- Initial risk list
