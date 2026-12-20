# Step 18 – Evaluation and Business Outcomes

Goal: prove the solution works and creates business value.

## 18.1 Output vs Outcome vs Impact
| Term | Meaning | LogiTrack example | ⭐ |
|---|---|---|---|
| Output | What we delivered | Carrier scorecard dashboard | ⭐⭐⭐ |
| Outcome | Behaviour/result change | Ops reroutes poor carriers | ⭐⭐⭐ |
| Impact | Business result | Late deliveries down 20% | ⭐⭐⭐ |
| Value | Benefit minus cost | ₹ saved − platform cost | ⭐⭐⭐ |

## 18.2 Evaluation dimensions
| Dimension | Question | Example measure | ⭐ |
|---|---|---|---|
| Requirement fit | Are requirements met? | % of Must requirements delivered | ⭐⭐⭐ |
| Data quality | Is data trustworthy? | Completeness 99.9% | ⭐⭐⭐ |
| Timeliness | Is data on time? | Ready by 07:00 on 98% days | ⭐⭐⭐ |
| Performance | Is it fast? | Dashboard < 5 s | ⭐⭐ |
| Reliability | Does it run? | 99% successful runs | ⭐⭐⭐ |
| Adoption | Is it used? | Weekly active users | ⭐⭐⭐ |
| Satisfaction | Do users like it? | Survey 4.3/5 | ⭐⭐ |
| Decision impact | Better decisions? | Carrier contracts changed using data | ⭐⭐⭐ |
| Financial | Cost vs benefit | ROI | ⭐⭐⭐ |
| Security & compliance | Rules met? | 0 audit findings | ⭐⭐ |
| Maintainability | Easy to support? | Mean time to fix | ⭐⭐ |
| Scalability | Handles growth? | Run time at 2× volume | ⭐⭐ |

## 18.3 Before vs After (baseline comparison)
| Metric | Before | Target | After (illustrative) |
|---|---|---|---|
| Report freshness | 2 days | ≤ 1 h | 15 min |
| Manual report effort | 40 h/week | < 5 h | 3 h |
| On-time delivery % | 82% | 90% | 91% |
| Time to find delay cause | Days | Minutes | Minutes |
| Carrier comparison | Not possible | Monthly scorecard | Done |
| Data disputes | Frequent | Rare | Rare |

## 18.4 Business benefit types
| Type | Meaning | Example | ⭐ |
|---|---|---|---|
| Cost reduction | Spend less | Fewer penalty/rework costs | ⭐⭐⭐ |
| Revenue growth | Earn more | Win clients with SLA proof | ⭐⭐ |
| Efficiency | Save time | Automated reports | ⭐⭐⭐ |
| Quality improvement | Fewer errors | Fewer damaged parcels | ⭐⭐ |
| Risk reduction | Lower exposure | Audit trail | ⭐⭐ |
| Customer satisfaction | Happier customers | Fewer "where is my parcel" calls | ⭐⭐⭐ |
| Agility | Faster change | New carrier onboarded in days | ⭐⭐ |
| Tangible vs intangible | Measurable vs soft | Hours saved vs trust in data | ⭐⭐ |

## 18.5 Financial measures
| Measure | Meaning | Formula | ⭐ |
|---|---|---|---|
| ROI | Return on investment | (Benefit − Cost) ÷ Cost × 100 | ⭐⭐⭐ |
| Payback period | Time to recover cost | Cost ÷ monthly benefit | ⭐⭐ |
| NPV | Today's value of future benefit | Discounted cash flows | ⭐ |
| TCO | Total cost of ownership | Build + run + support | ⭐⭐ |
| Cost per query / pipeline | Unit cost | Monthly cost ÷ runs | ⭐ |
| Cost avoidance | Prevented cost | Avoided late-delivery penalties | ⭐⭐ |

### ROI example
| Item | ₹ per year |
|---|---|
| Benefits (labour saved + fewer penalties) | 1,20,00,000 |
| Costs (platform + team) | 60,00,000 |
| ROI | (1.2 Cr − 0.6 Cr) ÷ 0.6 Cr = **100%** |

## 18.6 Solution KPIs (platform health)
| KPI | Formula/Meaning |
|---|---|
| Pipeline success rate | successful runs ÷ total runs |
| SLA adherence | days data ready on time ÷ total days |
| DQ score | passed rules ÷ total rules |
| Data freshness lag | now − latest data time |
| Incident count / MTTR | Failures, repair time |
| Active users | Distinct users/week |
| Query response time | p50, p95 |
| Cost per delivery analysed | Platform cost ÷ shipments |
| Self-service ratio | Reports built by business without IT |
| Rework rate | Reports corrected after publish |

## 18.7 Decision-improvement examples
| Decision | Data used | Result |
|---|---|---|
| Replace weak carrier on a route | Carrier scorecard | −3 pt late rate |
| Add warehouse shift | Dispatch delay trend | −25% dispatch delay |
| Change cut-off time | Order cycle analysis | Higher same-day dispatch |
| Reroute via hub | Transit-time analysis | Faster delivery |
| Reduce returns | Return reasons | Better packaging |

## 18.8 Evaluation methods
| Method | Meaning | Example | ⭐ |
|---|---|---|---|
| Before/after comparison | Compare baseline vs now | Late % before/after | ⭐⭐⭐ |
| A/B or pilot | Test on subset | One region first | ⭐⭐ |
| User survey/feedback | Ask users | Satisfaction score | ⭐⭐ |
| Usage analytics | Track usage | Dashboard views | ⭐⭐⭐ |
| Requirement traceability check | All requirements closed | RTM review | ⭐⭐⭐ |
| Post-implementation review | Lessons learned | 3 months after go-live | ⭐⭐⭐ |
| Benefit tracking | Track promised benefits | Monthly | ⭐⭐ |
| Audit/health check | Independent review | Security audit | ⭐ |

## 18.9 Success criteria (example)
| Criterion | Target | Met? |
|---|---|---|
| All Must requirements delivered | 100% | – |
| Data ready by 07:00 | ≥ 98% of days | – |
| DQ pass rate | ≥ 99% | – |
| On-time % reporting accuracy | ±0.5% vs carrier | – |
| Weekly active users | ≥ 80% of target users | – |
| ROI | ≥ 50% year 1 | – |

## 18.10 Data value chain
`Raw data → Information → Insight → Decision → Action → Business result`
Example: scan events → late list → "Carrier C misses pickups" → switch carrier → fewer late deliveries.

## 18.11 Data maturity levels
| Level | Description | LogiTrack |
|---|---|---|
| 1 Ad hoc | Manual Excel | Today |
| 2 Repeatable | Some automation | – |
| 3 Defined | Standard platform and models | Target after project |
| 4 Managed | Monitored quality, governed | Next |
| 5 Optimised | Predictive, automated decisions | Future |

## 18.12 Lessons learned & continuous improvement
- Collect feedback after launch.
- Review KPIs monthly.
- Keep a backlog of improvements.
- Retire unused reports and tables.
- Plan phase 2: delay prediction, customer notifications.
