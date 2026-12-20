# Step 15 – Testing and Validation Strategy

Goal: prove the data and pipelines are correct before anyone relies on them.

## 15.1 Why testing differs for data
| Software test | Data test |
|---|---|
| Code behaves right | Code **and data** are right |
| Fixed inputs | Inputs change daily |
| Example | Function returns correct late flag | Today's file has duplicates |

## 15.2 Test levels
| Level | Scope | LogiTrack example | ⭐ |
|---|---|---|---|
| Unit test | One function/transformation | `is_late()` logic | ⭐⭐⭐ |
| Component test | One pipeline stage | Bronze → Silver notebook | ⭐⭐ |
| Integration test | Stages/systems together | OMS → Bronze → Silver | ⭐⭐⭐ |
| End-to-end test | Source to dashboard | Order to KPI | ⭐⭐⭐ |
| System test | Whole solution vs requirements | Full daily run | ⭐⭐ |
| UAT (User Acceptance) | Business confirms | Ops verifies late list | ⭐⭐⭐ |
| Regression test | Old things still work | After new carrier added | ⭐⭐⭐ |
| Smoke test | Quick "is it alive" | Job runs, tables exist | ⭐⭐ |
| Sanity test | Quick logic check | Totals reasonable | ⭐ |
| Performance/Load test | Speed and volume | 5× volume | ⭐⭐ |
| Security test | Access works as designed | Analyst cannot see phone | ⭐⭐⭐ |
| Recovery/DR test | Restore works | Rebuild Silver from Bronze | ⭐⭐ |
| Contract test | Source shape agreed | Carrier JSON fields | ⭐⭐ |
| Schema test | Columns/types as expected | New column detection | ⭐⭐⭐ |
| Idempotency test | Rerun gives same result | Run twice, same count | ⭐⭐⭐ |

## 15.3 Data quality rule types
| Rule type | Check | Example | ⭐ |
|---|---|---|---|
| Not null | Required values | shipment_id not null | ⭐⭐⭐ |
| Uniqueness | No duplicates | shipment_id unique in Silver | ⭐⭐⭐ |
| Domain/Allowed values | Value in list | status in standard list | ⭐⭐⭐ |
| Range | Numeric limits | weight 0.01–5000 | ⭐⭐⭐ |
| Format/pattern | Shape | pincode 6 digits | ⭐⭐⭐ |
| Referential integrity | FK exists | carrier_id in dim_carrier | ⭐⭐⭐ |
| Cross-field | Logic between columns | delivered_ts ≥ shipped_ts | ⭐⭐⭐ |
| Cross-table | Totals agree | Sum item amount = order total | ⭐⭐ |
| Timeliness/Freshness | Data age | Latest event < 30 min old | ⭐⭐⭐ |
| Volume | Row count in expected band | ±20% of last week | ⭐⭐⭐ |
| Distribution | Pattern unchanged | Status mix stable | ⭐⭐ |
| Schema | Structure unchanged | Columns match | ⭐⭐⭐ |
| Anomaly | Unusual jump | Cost per delivery doubles | ⭐⭐ |
| Business rule | Domain logic | Return only after delivery | ⭐⭐⭐ |

## 15.4 Severity of rule failure
| Severity | Action | Example |
|---|---|---|
| Critical (fail) | Stop pipeline | Missing shipment_id column |
| Error (quarantine) | Reject rows, continue | Invalid carrier |
| Warning | Log and alert | 3% nulls in optional field |
| Info | Record only | New code seen |

## 15.5 Reconciliation
| Type | Compare | Example | ⭐ |
|---|---|---|---|
| Row count | Source vs target counts | 1,000,000 vs 1,000,000 | ⭐⭐⭐ |
| Sum/Checksum | Totals of key numbers | Sum freight_cost equal | ⭐⭐⭐ |
| Hash comparison | Row-level fingerprints | Detect altered rows | ⭐⭐ |
| Key comparison | Missing/extra keys | Shipments in source not in target | ⭐⭐⭐ |
| Layer-to-layer | Bronze vs Silver vs Gold | Counts reconcile + rejects | ⭐⭐⭐ |
| Business reconciliation | Compare to finance/ops numbers | Deliveries match carrier report | ⭐⭐⭐ |
| Period reconciliation | Daily/monthly totals | Month total = sum of days | ⭐⭐ |

**Reconciliation equation:** `Source rows = Loaded rows + Rejected rows + Intentionally filtered rows`

## 15.6 Test design techniques
| Technique | Meaning | Example |
|---|---|---|
| Positive test | Valid input works | Normal delivered shipment |
| Negative test | Invalid input handled | Delivery before shipping |
| Boundary test | Edges | Weight 0, 0.01, 5000, 5001 |
| Equivalence classes | Representative groups | One per status |
| Edge cases | Rare situations | Midnight deliveries, leap day |
| Null/empty test | Missing data | Empty address |
| Duplicate test | Repeated input | Same event twice |
| Late/out-of-order test | Timing issues | Event arrives next day |
| Volume test | Large input | 10M rows |
| Time zone/DST test | Time handling | UTC vs IST boundary |

## 15.7 Test data
| Type | Meaning | Example | ⭐ |
|---|---|---|---|
| Synthetic | Made-up | Fake shipments | ⭐⭐⭐ |
| Masked production copy | Real shape, protected | Phones masked | ⭐⭐⭐ |
| Sampled production | Subset | 1% | ⭐⭐ |
| Golden dataset | Known inputs + expected outputs | 50 hand-verified shipments | ⭐⭐⭐ |
| Edge-case set | Tricky records | Duplicates, nulls | ⭐⭐⭐ |

## 15.8 Test artifacts
| Artifact | Purpose |
|---|---|
| Test strategy | Overall approach |
| Test plan | Scope, schedule, owners |
| Test case | Steps, input, expected result |
| Test data set | Inputs |
| Defect log | Issues found |
| Traceability matrix | Requirement ↔ test |
| Test report | Results summary |
| Sign-off | Approval |

## 15.9 Test case template
| Field | Example |
|---|---|
| ID | TC-021 |
| Requirement | DR-07 delivered events complete |
| Input | Carrier file with 1,000 rows (5 duplicates) |
| Steps | Run Bronze → Silver |
| Expected | 995 rows in Silver; 5 in quarantine/dedup log |
| Actual / Status | Pass/Fail |

## 15.10 Acceptance criteria (examples)
| Requirement | Acceptance criterion |
|---|---|
| Daily KPI refresh | Gold KPI tables ready by 07:00 for 30 consecutive days |
| Accuracy | On-time % matches carrier reports within ±0.5% |
| Completeness | ≥ 99.9% of shipments have delivery status |
| Security | Analysts cannot view phone numbers |
| Performance | Dashboard loads in < 5 s with 12 months data |
| Recoverability | Gold rebuilt from Bronze within 4 hours |

## 15.11 Quality metrics to track
| Metric | Formula |
|---|---|
| Pass rate | passed rules ÷ total rules |
| Rejection rate | rejected rows ÷ total rows |
| Completeness % | non-null ÷ total |
| Defect density | defects ÷ rules/records |
| Mean time to detect/resolve | Time to find/fix issues |
| Freshness lag | now − latest event time |

## 15.12 Where to run checks
| Point | Check |
|---|---|
| Pre-load | File name, size, schema |
| Post-Bronze | Counts vs source |
| Post-Silver | DQ rules, dedupe results |
| Post-Gold | Integrity, KPI sanity |
| Pre-publish | Reconciliation, UAT figures |
| Continuous | Freshness, volume, anomaly monitors |

## 15.13 Test environments
| Environment | Used for |
|---|---|
| Dev | Developer unit tests |
| Test/QA | Integration, regression |
| UAT/Staging | Business acceptance |
| Prod | Monitoring checks only |

## 15.14 Exit criteria
- All Critical/High defects fixed.
- All acceptance criteria met.
- Reconciliation within tolerance.
- Business sign-off recorded.
