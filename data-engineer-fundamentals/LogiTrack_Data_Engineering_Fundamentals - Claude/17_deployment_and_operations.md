# Step 17 – Deployment and Operations Design

Goal: plan how the solution is released, run, watched and fixed.

## 17.1 Environments
| Environment | Purpose | Data | LogiTrack example | ⭐ |
|---|---|---|---|---|
| Dev | Build and experiment | Synthetic / small sample | `logitrack_dev` | ⭐⭐⭐ |
| Test / QA | Integration and regression | Masked subset | `logitrack_test` | ⭐⭐⭐ |
| UAT / Staging | Business acceptance, prod-like | Masked prod-like | `logitrack_uat` | ⭐⭐ |
| Production | Real operations | Real | `logitrack_prod` | ⭐⭐⭐ |
| Sandbox | Free exploration | Limited | Analyst playground | ⭐⭐ |
| DR / Backup site | Disaster recovery | Replica | Secondary region | ⭐ |

### Environment rules
- Same code, different config.
- No manual changes in Prod.
- Prod access is restricted.
- Secrets differ per environment.

## 17.2 Version control
| Item | Meaning | Example | ⭐ |
|---|---|---|---|
| Repository | Code storage | Git repo | ⭐⭐⭐ |
| Branch | Parallel work line | `feature/carrier-scorecard` | ⭐⭐⭐ |
| Commit | Saved change | "Add late-flag rule" | ⭐⭐⭐ |
| Pull request | Review before merge | Peer review | ⭐⭐⭐ |
| Main/trunk | Stable code | `main` | ⭐⭐ |
| Tag / Release | Marked version | v1.2.0 | ⭐⭐ |
| Branching strategy | Team workflow | Trunk-based / GitFlow | ⭐⭐ |
| What to version | Code, configs, SQL, DQ rules, docs, infra | – | ⭐⭐⭐ |

## 17.3 CI/CD
| Stage | Meaning | LogiTrack example | ⭐ |
|---|---|---|---|
| Continuous Integration (CI) | Auto-build and test on every change | Run unit tests on PR | ⭐⭐⭐ |
| Continuous Delivery | Auto-prepare release | Deploy to Test | ⭐⭐⭐ |
| Continuous Deployment | Auto-release to Prod | Optional, with gates | ⭐⭐ |
| Pipeline-as-code | CI/CD defined in files | YAML | ⭐⭐ |
| Quality gate | Must pass to proceed | DQ + tests green | ⭐⭐⭐ |
| Approval gate | Human approval | Release manager OK | ⭐⭐ |
| Artifact | Packaged build | Wheel/bundle | ⭐ |
| Rollback | Return to previous version | Redeploy v1.1 | ⭐⭐⭐ |

### Typical flow
`Commit → PR review → Lint/Unit tests → Deploy to Test → Integration tests → Approval → Deploy to UAT → UAT sign-off → Deploy to Prod → Smoke test`

## 17.4 Infrastructure and configuration
| Concept | Meaning | Example | ⭐ |
|---|---|---|---|
| Infrastructure as Code (IaC) | Define infra in code | Terraform, bundles | ⭐⭐⭐ |
| Configuration management | Settings outside code | Env config files | ⭐⭐⭐ |
| Secrets management | Safe credentials | Secret scope/Key Vault | ⭐⭐⭐ |
| Parameterisation | Inputs per environment | `catalog=prod` | ⭐⭐⭐ |
| Immutable deployment | Replace, don't patch | Redeploy job | ⭐ |
| Tagging | Cost/ownership labels | `project=logitrack` | ⭐⭐ |

## 17.5 Release management
| Item | Meaning | Example |
|---|---|---|
| Release plan | What goes live when | Weekend window |
| Release notes | What changed | "New carrier scorecard" |
| Deployment strategies | Big-bang / phased / blue-green / canary | Phase by region |
| Change management | Approved, tracked changes | Change ticket |
| Backout plan | How to undo | Redeploy previous |
| Go-live checklist | Pre-launch tasks | Access, alerts, runbook |
| Hypercare | Extra support after launch | 2 weeks |

## 17.6 Monitoring layers
| Layer | What to watch | Example | ⭐ |
|---|---|---|---|
| Pipeline health | Success/fail, duration | Job failed 06:12 | ⭐⭐⭐ |
| Data quality | Rule results | Null % rising | ⭐⭐⭐ |
| Freshness | Data age | Last event 2 h old | ⭐⭐⭐ |
| Volume | Row counts | 50% drop | ⭐⭐⭐ |
| Infrastructure | CPU, memory, cluster | Out of memory | ⭐⭐ |
| Cost | Spend | Daily DBU/cost | ⭐⭐ |
| Usage | Who queries what | Top dashboards | ⭐ |
| Security | Access anomalies | Odd PII access | ⭐⭐ |
| Business KPI sanity | Unusual metric | On-time % = 20% | ⭐⭐ |

## 17.7 Observability pillars
| Pillar | Meaning | Example |
|---|---|---|
| Logs | Event messages | "Loaded 12,034 rows" |
| Metrics | Numbers over time | Rows/min, duration |
| Traces/Lineage | Path of a run | Task chain |
| Alerts | Notify on threshold | Email/Teams/SMS |
| Dashboards | Visual health | Pipeline status board |

## 17.8 Logging design
| Log item | Content |
|---|---|
| Run log table | run_id, pipeline, start, end, status, rows_in, rows_out, rows_rejected |
| Error log | Error message, stack trace, task |
| Audit log | Who ran/changed |
| DQ results log | Rule, result, count |
| Log levels | DEBUG, INFO, WARN, ERROR, CRITICAL |
| Good logging | Timestamps, IDs, no PII |

## 17.9 Alerting design
| Alert | Trigger | Recipient | Severity |
|---|---|---|---|
| Job failure | Task failed after retries | On-call engineer | High |
| Late pipeline | Not done by 07:00 | Data lead | High |
| DQ critical | Critical rule failed | Steward + engineer | High |
| Volume anomaly | ±40% vs normal | Engineer | Medium |
| Source file missing | No file by 05:00 | Source owner | Medium |
| Cost spike | > 150% of budget | Platform owner | Medium |

Alert quality: actionable, not noisy, with owner and runbook link.

## 17.10 Incident management
| Step | Meaning | Example |
|---|---|---|
| Detect | Alert fires | Pipeline late |
| Triage | Assess impact/severity | Dashboard stale |
| Communicate | Tell stakeholders | "Delay of 1 hour" |
| Mitigate | Quick fix | Rerun task |
| Resolve | Permanent fix | Fix mapping |
| Post-incident review (RCA) | Learn | Add DQ rule |
| Severity levels | Sev1–Sev4 | Sev1 = all dashboards down |

## 17.11 Support model
| Level | Handles |
|---|---|
| L1 | Monitoring, basic reruns |
| L2 | Data/pipeline troubleshooting |
| L3 | Code fixes, architecture |
| On-call rota | After-hours coverage |
| Runbook | Step-by-step fix guides |

## 17.12 Reliability concepts
| Term | Meaning | Example | ⭐ |
|---|---|---|---|
| SLA | Promise to business | Data by 07:00 | ⭐⭐⭐ |
| SLO | Internal target | 99% on-time runs | ⭐⭐ |
| SLI | Measured indicator | % runs on time | ⭐⭐ |
| RTO | Time to recover | 4 hours | ⭐⭐⭐ |
| RPO | Max data loss window | 15 minutes | ⭐⭐⭐ |
| MTTR / MTBF | Repair / between failures | – | ⭐ |
| High availability | Minimal downtime | Multi-zone | ⭐⭐ |
| Backup | Copy for restore | Delta versions, snapshots | ⭐⭐⭐ |
| Disaster recovery | Restore after major loss | Region failover | ⭐⭐ |
| Replay | Rebuild from raw | Rerun from Bronze | ⭐⭐⭐ |

## 17.13 Maintenance activities
| Activity | Frequency | Example |
|---|---|---|
| Table maintenance | Daily/weekly | OPTIMIZE, VACUUM |
| Schema/source change handling | As needed | New carrier field |
| Dependency/library upgrades | Quarterly | Runtime upgrade |
| Access review | Quarterly | Remove old users |
| DQ rule review | Monthly | Adjust thresholds |
| Cost review | Monthly | Right-size |
| Documentation update | Per change | Data dictionary |
| Tech-debt cleanup | Planned | Remove unused tables |
| Capacity review | Quarterly | Plan growth |
| DR drill | Yearly | Test restore |

## 17.14 Documentation set
| Document | Audience |
|---|---|
| Architecture doc | Architects, engineers |
| Data dictionary | Everyone |
| Pipeline specs | Engineers |
| Runbook | Support |
| User guide | Business users |
| Release notes | All |
| Onboarding guide | New team members |

## 17.15 Operating cadence
| Rhythm | Activity |
|---|---|
| Daily | Check pipeline dashboard |
| Weekly | Review failures, DQ trends |
| Monthly | KPI review with business |
| Quarterly | Access and cost review |
| Yearly | DR test, architecture review |
