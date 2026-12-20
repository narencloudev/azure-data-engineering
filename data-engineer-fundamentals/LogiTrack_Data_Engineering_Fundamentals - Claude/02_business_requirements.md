# Step 2 – Business Requirements

Goal: capture *what the business needs* clearly and completely.

## 2.1 Types of requirements
| Type | Meaning | LogiTrack example | ⭐ |
|---|---|---|---|
| Business requirement | High-level goal | Cut late deliveries by 20% | ⭐⭐⭐ |
| Stakeholder requirement | Need of a person/group | Ops head wants daily late list | ⭐⭐⭐ |
| Functional requirement (FR) | What system must do | Show delivery status per shipment | ⭐⭐⭐ |
| Non-functional requirement (NFR) | How well it must work | Dashboard loads in < 5 s | ⭐⭐⭐ |
| Data requirement | Data needed | Promised date + actual date | ⭐⭐⭐ |
| Transition requirement | Needed to switch from old to new | Migrate 2 years of history | ⭐ |
| Regulatory requirement | Law/policy | Mask customer phone numbers | ⭐⭐ |

## 2.2 Functional requirements (examples)
- FR1: Track every shipment from order to delivery.
- FR2: Calculate on-time delivery % per carrier.
- FR3: Show warehouse dispatch delay.
- FR4: Report return rate per product.
- FR5: Provide daily refresh of KPIs.

## 2.3 Non-functional requirements (NFR) — all categories
| Category | Meaning | LogiTrack example | ⭐ |
|---|---|---|---|
| Performance | Speed | Query < 5 s | ⭐⭐⭐ |
| Scalability | Handle growth | 5× volume in 2 years | ⭐⭐⭐ |
| Availability | Uptime | 99.5% during business hours | ⭐⭐ |
| Reliability | Works correctly | Pipeline retries on failure | ⭐⭐⭐ |
| Data freshness | Data age | ≤ 15 min old for live tracking | ⭐⭐⭐ |
| Accuracy | Correct values | Delivered count matches source | ⭐⭐⭐ |
| Security | Protect data | Role-based access | ⭐⭐⭐ |
| Privacy | Protect personal data | Mask phone, address | ⭐⭐⭐ |
| Auditability | Prove history | Who changed a status | ⭐⭐ |
| Maintainability | Easy to change | Modular notebooks | ⭐⭐ |
| Usability | Easy to use | Business names, not codes | ⭐⭐ |
| Recoverability | Restore after failure | Rebuild from raw in 4 h | ⭐⭐ |
| Cost | Budget limit | ≤ ₹5 L/month cloud | ⭐⭐ |
| Compliance | Follow rules | 7-year invoice retention | ⭐⭐ |
| Portability | Move platforms | Open formats (Parquet/Delta) | ⭐ |
| Interoperability | Work with other tools | BI tool connects via SQL | ⭐ |

## 2.4 FR vs NFR
| Aspect | FR | NFR |
|---|---|---|
| Question | What? | How well? |
| Example | Show late shipments | Show them within 5 s |
| Testing | Feature tests | Load, security tests |

## 2.5 Stakeholders
| Stakeholder | Interest | Example need | ⭐ |
|---|---|---|---|
| Executive (CEO/COO) | Strategy, profit | Monthly KPI summary | ⭐⭐ |
| Operations manager | Daily performance | Late shipments by hub | ⭐⭐⭐ |
| Warehouse manager | Dispatch speed | Orders waiting > 4 h | ⭐⭐ |
| Carrier manager | Carrier quality | Carrier scorecard | ⭐⭐⭐ |
| Customer support | Answer queries | Live parcel status | ⭐⭐ |
| Finance | Billing, cost | Cost per delivery | ⭐⭐ |
| Data/IT team | Build and run | Stable pipelines | ⭐⭐⭐ |
| Security/Compliance | Protect data | PII controls | ⭐⭐ |
| Customers (external) | Know parcel status | Tracking page | ⭐⭐ |
| Carriers (external) | Fair performance | Shared scorecard | ⭐ |

## 2.6 Stakeholder analysis grid
| Power / Interest | Action | Example |
|---|---|---|
| High / High | Manage closely | COO |
| High / Low | Keep satisfied | Finance head |
| Low / High | Keep informed | Support team |
| Low / Low | Monitor | Interns |

## 2.7 Business problems → expectations
| Problem | Expectation | ⭐ |
|---|---|---|
| Late deliveries unexplained | Root-cause view | ⭐⭐⭐ |
| Manual 2-day-old reports | Automated daily/near-real-time | ⭐⭐⭐ |
| Different "delivered" meanings | One definition | ⭐⭐⭐ |
| No carrier comparison | Standard scorecard | ⭐⭐ |
| High return rate unknown | Return reason analysis | ⭐⭐ |

## 2.8 Requirement qualities (a good requirement is…)
| Quality | Meaning | Bad → Good |
|---|---|---|
| Clear | One meaning | "Fast" → "< 5 s" |
| Measurable | Has a number | "Better" → "−20% late" |
| Testable | Can be checked | "Matches source count" |
| Complete | Nothing missing | Includes owner, frequency |
| Consistent | No conflict | No two "delivered" definitions |
| Traceable | Linked to source need | FR2 → COO goal |
| Prioritised | Ranked | MoSCoW |

## 2.9 Prioritisation (MoSCoW)
| Level | Meaning | Example |
|---|---|---|
| Must | Essential | Delivery status |
| Should | Important | Carrier scorecard |
| Could | Nice | Weather overlay |
| Won't (now) | Later | Driver app analytics |

## 2.10 Requirement gathering techniques
| Technique | Example | ⭐ |
|---|---|---|
| Interviews | Talk to ops head | ⭐⭐⭐ |
| Workshops | Define "late" together | ⭐⭐ |
| Document review | Read SLA contracts | ⭐⭐ |
| Observation | Watch dispatch desk | ⭐ |
| Survey | Ask 50 support agents | ⭐ |
| Report review | Study existing Excel files | ⭐⭐⭐ |
| Prototype | Mock dashboard | ⭐ |

## 2.11 Assumptions, constraints, risks
| Item | Meaning | Example |
|---|---|---|
| Assumption | Believed true | Carriers send daily files |
| Constraint | Fixed limit | Budget, deadline, cloud choice |
| Dependency | Needs something else | Needs API access from carrier |
| Risk | May go wrong | Carrier stops sharing data |
| Out of scope | Not included | Driver payroll |

## 2.12 Documents produced
| Document | Purpose |
|---|---|
| BRD (Business Requirements Document) | Business goals and needs |
| FRD / SRS | Functional/system detail |
| Data requirement document | Data needs |
| Glossary | Shared definitions |
| Requirement traceability matrix (RTM) | Need → design → test link |
