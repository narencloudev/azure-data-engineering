# Step 14 – Data Governance and Security

Goal: keep data protected, understood, compliant and accountable.

## 14.1 Governance vs Management vs Security
| Term | Meaning | Example | ⭐ |
|---|---|---|---|
| Data governance | Rules, roles, decisions about data | Who can approve new KPI definitions | ⭐⭐⭐ |
| Data management | Day-to-day handling | Run pipelines, fix quality | ⭐⭐ |
| Data security | Protect from misuse | Encrypt customer phone | ⭐⭐⭐ |
| Data privacy | Protect personal rights | Consent, masking | ⭐⭐⭐ |
| Data compliance | Follow laws | Retention rules | ⭐⭐ |
| Data stewardship | Care of data quality/meaning | Ops steward fixes definitions | ⭐⭐ |

## 14.2 Governance pillars
| Pillar | Meaning | LogiTrack example |
|---|---|---|
| Ownership | Named accountable people | Ops head owns shipments |
| Policies/Standards | Written rules | Naming, retention |
| Quality | Fit for use | 99.9% completeness |
| Metadata | Describe data | Data dictionary |
| Security | Protect | Access controls |
| Lifecycle | Create → archive → delete | 7-year retention |
| Lineage | Trace origin | Gold KPI → source |
| Compliance | Legal adherence | Privacy law |

## 14.3 Roles
| Role | Duty | ⭐ |
|---|---|---|
| Data owner | Accountable; approves access | ⭐⭐⭐ |
| Data steward | Defines meaning, monitors quality | ⭐⭐⭐ |
| Data custodian | Technical protection | ⭐⭐ |
| Data consumer | Uses within rules | ⭐⭐ |
| Data governance council | Sets policy | ⭐⭐ |
| Data Protection Officer | Privacy oversight | ⭐ |
| Security team | Monitors threats | ⭐⭐ |

## 14.4 Data classification
| Level | Meaning | LogiTrack example |
|---|---|---|
| Public | Safe to share | Service area list |
| Internal | Company use | Warehouse list |
| Confidential | Restricted | Carrier rates |
| Restricted / Sensitive | Highest protection | Customer phone, address |

## 14.5 Sensitive data types
| Type | Meaning | Example | ⭐ |
|---|---|---|---|
| PII | Identifies a person | Name, phone, email, address | ⭐⭐⭐ |
| Sensitive personal | Extra-sensitive | Government ID | ⭐⭐ |
| Financial | Money data | Bank details, invoices | ⭐⭐⭐ |
| Commercially sensitive | Business secrets | Carrier contract rates | ⭐⭐ |
| Location data | Movement | Driver GPS, home address | ⭐⭐ |
| Credentials | Access secrets | API keys | ⭐⭐⭐ |
| Quasi-identifiers | Identify in combination | Pincode + birth date | ⭐ |

## 14.6 Access control models
| Model | Meaning | Example | ⭐ |
|---|---|---|---|
| Authentication | Prove who you are | SSO login | ⭐⭐⭐ |
| Authorization | What you may do | Read Gold only | ⭐⭐⭐ |
| RBAC | Permissions by role | Role: carrier_manager | ⭐⭐⭐ |
| ABAC | Permissions by attributes | Region = user's region | ⭐⭐ |
| Least privilege | Minimum needed access | Analysts: read-only | ⭐⭐⭐ |
| Separation of duties | Split critical powers | Developer ≠ approver | ⭐⭐ |
| Row-level security | Filter rows per user | Hub manager sees own hub | ⭐⭐⭐ |
| Column-level security | Hide columns | Hide phone | ⭐⭐⭐ |
| Dynamic masking | Mask at query time | `98****21` | ⭐⭐⭐ |
| Service principal | Identity for jobs | Pipeline account | ⭐⭐ |
| MFA | Extra login proof | OTP | ⭐⭐ |
| Privileges | SELECT, MODIFY, CREATE, USAGE | Grant SELECT on Gold | ⭐⭐⭐ |

## 14.7 Data protection techniques
| Technique | Meaning | Reversible? | Example | ⭐ |
|---|---|---|---|---|
| Encryption at rest | Encrypt stored data | Yes (key) | Storage encryption | ⭐⭐⭐ |
| Encryption in transit | Encrypt while moving | Yes | TLS | ⭐⭐⭐ |
| Masking | Hide part | No | `XXXXXX1234` | ⭐⭐⭐ |
| Hashing | One-way scramble | No | Hash phone for join | ⭐⭐⭐ |
| Tokenization | Replace with token | Via vault | Token for card | ⭐⭐ |
| Anonymization | Remove identity permanently | No | Aggregate only | ⭐⭐ |
| Pseudonymization | Replace identifiers | With key | customer_token | ⭐⭐ |
| Redaction | Remove value | No | Blank out address | ⭐ |
| Generalization | Reduce detail | No | Pincode → city | ⭐ |
| Data minimisation | Collect only needed | – | Skip DOB | ⭐⭐⭐ |
| Secrets management | Store keys safely | – | Secret scope | ⭐⭐⭐ |
| Network controls | Restrict traffic | – | Private link, IP allow-list | ⭐⭐ |

## 14.8 Metadata types
| Type | Meaning | Example | ⭐ |
|---|---|---|---|
| Business metadata | Business meaning | "Late = after promised date" | ⭐⭐⭐ |
| Technical metadata | Structure | Column types | ⭐⭐⭐ |
| Operational metadata | Run info | Load time, rows | ⭐⭐⭐ |
| Quality metadata | DQ results | 99.8% complete | ⭐⭐ |
| Security metadata | Classification, tags | PII tag | ⭐⭐ |
| Lineage metadata | Flow | Source → Gold | ⭐⭐⭐ |
| Usage metadata | Who queries | Top tables | ⭐ |

## 14.9 Lineage
| Type | Meaning | Example |
|---|---|---|
| Table-level | Table to table | `silver_shipments` → `fact_delivery` |
| Column-level | Column to column | `delivered_at` → `delivered_ts` → `is_late` |
| Upstream | Where it came from | Carrier API |
| Downstream | Who uses it | Dashboard |
| Impact analysis | What breaks if changed | Change status code |
| Root-cause tracing | Find error origin | Wrong KPI traced to mapping |

## 14.10 Catalog & discovery
| Item | Purpose |
|---|---|
| Data catalog | Searchable inventory |
| Business glossary | Shared terms |
| Tags/Labels | PII, domain, tier |
| Certification | "Trusted" badge on Gold |
| Ownership info | Who to ask |

## 14.11 Retention and lifecycle
| Stage | Meaning | LogiTrack example |
|---|---|---|
| Create/Ingest | Data arrives | Bronze load |
| Active use | Frequent access | Last 12 months in Gold |
| Archive | Cheap storage | Older than 2 years |
| Retention period | Required keep time | Invoices 7 years |
| Deletion/Purge | Remove after period | Delete PII after 3 years |
| Right to erasure | Delete on request | Remove a customer |
| Legal hold | Freeze for legal reasons | Dispute |

## 14.12 Auditing
| Item | Meaning | Example | ⭐ |
|---|---|---|---|
| Audit log | Record of actions | Who queried phone data | ⭐⭐⭐ |
| Access audit | Who accessed what | Weekly review | ⭐⭐ |
| Change audit | Who changed data/code | Status correction | ⭐⭐ |
| Pipeline audit | Run history | Rows in/out | ⭐⭐⭐ |
| Data change history | Previous values | Delta history | ⭐⭐ |
| Reporting | Show compliance | Audit report | ⭐ |

## 14.13 Regulations (awareness)
| Regulation | Region | Focus |
|---|---|---|
| DPDP Act | India | Personal data protection |
| GDPR | EU | Privacy and consent |
| CCPA | California | Consumer privacy |
| HIPAA | US healthcare | Health data (not LogiTrack) |
| PCI DSS | Global | Card data |
| SOC 2 / ISO 27001 | Global | Security controls |

## 14.14 Security threats and controls
| Threat | Example | Control |
|---|---|---|
| Unauthorised access | Intern reads rates | RBAC |
| Data leak | Export of phone numbers | Masking, audit |
| Insider misuse | Admin copies data | Logging, separation of duties |
| Credential leak | Key in notebook | Secret scopes |
| Injection | Malicious input | Validation |
| Ransomware | Storage encrypted by attacker | Backups, versioning |
| Accidental deletion | Table dropped | Time travel, permissions |

## 14.15 LogiTrack governance setup (design)
| Item | Design |
|---|---|
| Catalog structure | `logitrack_dev/test/prod` → schemas `bronze`, `silver`, `gold` |
| Roles | engineer, analyst, carrier_manager, finance, admin |
| PII columns | phone, email, address → masked in Gold |
| Access | Analysts: SELECT Gold; Engineers: Bronze/Silver |
| Retention | Bronze 1 yr, Silver 3 yrs, Gold 7 yrs |
| Audit | All queries on PII logged |
