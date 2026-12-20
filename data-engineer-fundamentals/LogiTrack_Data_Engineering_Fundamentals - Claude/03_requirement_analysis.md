# Step 3 – Requirement Analysis

Goal: turn vague needs into **measurable data requirements**.

## 3.1 The conversion chain
`Business problem → Business question → KPI/Metric → Data elements → Data requirement`

| Level | LogiTrack example |
|---|---|
| Problem | Late deliveries are rising |
| Question | Which carrier/route causes most delays? |
| KPI | On-Time Delivery % |
| Data elements | promised_date, delivered_date, carrier, route |
| Data requirement | Daily load of shipment events, ≤ 1 h old, 99.9% complete |

## 3.2 Metric vocabulary
| Term | Meaning | Example | ⭐ |
|---|---|---|---|
| Measure | Number you can aggregate | delivery_cost | ⭐⭐⭐ |
| Dimension | Context to slice by | carrier, city, date | ⭐⭐⭐ |
| Metric | Calculated measure | late_rate | ⭐⭐⭐ |
| KPI | Metric tied to a goal | On-time % target 95% | ⭐⭐⭐ |
| Target | Desired value | 95% | ⭐⭐ |
| Threshold | Alert limit | < 90% = red | ⭐⭐ |
| Baseline | Starting value | Today 82% | ⭐⭐ |
| Granularity | Detail level | Per shipment vs per day | ⭐⭐⭐ |
| Time grain | Time detail | Hourly, daily | ⭐⭐ |

## 3.3 Core LogiTrack KPIs with formulas
| KPI | Formula | ⭐ |
|---|---|---|
| On-Time Delivery % | on-time deliveries ÷ total deliveries × 100 | ⭐⭐⭐ |
| Late Delivery % | late deliveries ÷ total × 100 | ⭐⭐⭐ |
| Average Delivery Time | avg(delivered_ts − shipped_ts) | ⭐⭐⭐ |
| First Attempt Success % | delivered on attempt 1 ÷ total | ⭐⭐ |
| Dispatch Delay | picked_up_ts − packed_ts | ⭐⭐ |
| Order Cycle Time | delivered_ts − order_ts | ⭐⭐⭐ |
| Return Rate % | returned ÷ delivered × 100 | ⭐⭐ |
| Cost per Delivery | total freight cost ÷ deliveries | ⭐⭐ |
| Damage Rate % | damaged ÷ delivered | ⭐ |
| Warehouse Throughput | orders packed per hour | ⭐⭐ |
| Carrier Score | weighted on-time, damage, cost | ⭐⭐ |

## 3.4 Business rules (must be agreed)
| Rule | Example | ⭐ |
|---|---|---|
| Definition | "Delivered" = POD captured | ⭐⭐⭐ |
| Calculation | Late = delivered_ts > promised_ts | ⭐⭐⭐ |
| Inclusion | Exclude cancelled orders | ⭐⭐ |
| Time zone | All times in IST | ⭐⭐ |
| Currency | INR only | ⭐ |
| Rounding | 2 decimals | ⭐ |
| Ownership | Ops owns "delivered" definition | ⭐⭐ |

## 3.5 Requirement dimensions to specify
| Dimension | Question to ask | Example answer |
|---|---|---|
| Scope | Which entities? | Orders, shipments, carriers |
| Volume | How much? | 200k/day |
| Velocity | How fast arrives? | Events every minute |
| Variety | Which formats? | DB, CSV, JSON API |
| Freshness | How current? | ≤ 15 min |
| History | How far back? | 2 years |
| Retention | Keep how long? | 7 years |
| Quality | How accurate? | 99.9% complete |
| Access | Who sees? | Ops, Finance |
| Frequency | How often used? | Daily |

## 3.6 Measurable data requirement template
| Field | Example |
|---|---|
| ID | DR-07 |
| Statement | Shipment delivery events available for analysis |
| Source | Carrier API |
| Freshness | ≤ 15 min |
| Completeness | ≥ 99.9% |
| History | 24 months |
| Owner | Ops data steward |
| Priority | Must |
| Acceptance test | Count matches source ±0.1% |

## 3.7 Analysis techniques
| Technique | Use | Example | ⭐ |
|---|---|---|---|
| Gap analysis | Find missing data | No "promised date" captured | ⭐⭐⭐ |
| Root cause analysis | Find why | Late due to hub backlog | ⭐⭐ |
| Fit-gap | Compare need vs available | Need GPS, only have scans | ⭐⭐ |
| SWOT | Strengths/weaknesses | Strong ops, weak data | ⭐ |
| Use case modelling | Describe interactions | "Ops views late list" | ⭐⭐ |
| User stories | Short need statement | "As ops manager, I want…" | ⭐⭐ |
| Acceptance criteria | Done conditions | "Shows data by 7 AM" | ⭐⭐⭐ |
| Impact analysis | Effect of change | Add carrier → add mapping | ⭐ |

## 3.8 User story example
- **As** Carrier Manager, **I want** monthly carrier scorecards, **so that** I can negotiate contracts.
- **Acceptance:** Scorecard shows on-time %, damage %, cost; refreshed by 8 AM on 1st.

## 3.9 Output of this step
- KPI catalogue
- Business glossary (definitions)
- Prioritised data requirements
- Acceptance criteria
