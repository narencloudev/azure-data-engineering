# Category 13 – Data Governance, Security and Compliance

## 1. Learning Objectives

By the end of this category, you should understand:

- What data governance means and why organizations need it.
- The difference between data governance, data management, and data security.
- Data ownership, stewardship, and accountability.
- Data classification and sensitivity levels.
- Access control and authorization.
- Authentication, authorization, and auditing.
- Role-Based Access Control (RBAC) and Attribute-Based Access Control (ABAC).
- Data privacy, masking, encryption, and anonymization.
- Data lineage, cataloguing, metadata, and discoverability.
- Data retention, archival, and deletion.
- Regulatory and compliance considerations.
- How data engineers implement governance in a data platform.
- How governance applies to the LogiTrack project.

---

## 2. What Is Data Governance?

Data governance is the collection of policies, standards, responsibilities, processes, and controls that ensure an organization's data is properly managed, protected, trustworthy, and used appropriately.

In simple terms:

**Data governance answers:**
- Who owns the data?
- Who can access it?
- What does the data mean?
- Is the data trustworthy?
- Where did the data come from?
- How should the data be protected?
- How long should the data be retained?
- Who is responsible when something goes wrong?

### Real-world example

Imagine a logistics company storing:

- Customer information.
- Shipment addresses.
- Driver details.
- Delivery partner information.
- Payment information.
- Delivery history.

Without governance:
- Employees might access information they do not need.
- Different departments might define delivery status differently.
- Nobody might know who owns a dataset.
- Sensitive customer information could be exposed.
- Incorrect data might be used in business reports.

Governance establishes rules and responsibilities to prevent these problems.

### LogiTrack example

LogiTrack stores customer, shipment, driver, delivery, and payment-related information.

The organization establishes rules such as:

- Only authorized teams can access customer contact information.
- Finance owns payment-related business definitions.
- Operations owns delivery-status definitions.
- Data engineers maintain technical pipelines and data quality controls.
- Business users access approved analytical datasets.
- Sensitive information must be protected before it is made available for reporting.

---

## 3. Data Governance vs Data Management vs Data Security

These concepts are related but are not interchangeable.

| Concept | Meaning | Main Question |
|---|---|---|
| Data Governance | Policies, rules, ownership, and accountability | Who is responsible, and what rules apply? |
| Data Management | Activities used to collect, store, process, and maintain data | How do we manage data? |
| Data Security | Protection against unauthorized access, disclosure, modification, or destruction | How do we protect data? |
| Data Privacy | Appropriate handling of personal and sensitive information | How should personal information be used? |
| Data Quality Management | Ensuring data meets defined quality requirements | Can the data be trusted? |

### LogiTrack example

- Governance: Operations owns the official delivery-status definition.
- Management: The engineering team loads shipment data into the lakehouse.
- Security: Only approved users can access restricted customer information.
- Privacy: Customer phone numbers are not exposed unnecessarily.
- Quality: Every delivered shipment must have a valid delivery timestamp under the agreed business rules.

**Important:** Governance establishes the rules. Management performs the activities. Security and privacy provide important controls for responsible data use.

---

## 4. Data Governance Framework

A governance framework defines how data-related decisions and responsibilities work across an organization.

Typical components include:

1. Data ownership.
2. Data stewardship.
3. Data policies and standards.
4. Data classification.
5. Data quality.
6. Metadata management.
7. Data lineage.
8. Data access management.
9. Data privacy and security.
10. Compliance and auditing.

### Example

LogiTrack creates a governance policy for shipment data.

| Governance Area | Example Rule |
|---|---|
| Ownership | Operations owns shipment business definitions |
| Quality | Shipment ID must be present and unique in the current shipment entity |
| Access | Customer contact details are restricted |
| Metadata | Every approved dataset has a documented description |
| Lineage | Reports must be traceable to their source datasets |
| Retention | Shipment records follow an approved retention schedule |
| Auditing | Sensitive data access is logged |

A governance framework should be documented, approved, communicated, and periodically reviewed.

---

## 5. Data Ownership and Data Stewardship

Organizations need clearly defined responsibilities for their data.

### 5.1 Data Owner

A data owner is accountable for a data domain or dataset from a business perspective.

Responsibilities:
- Define business meaning.
- Approve data usage.
- Define access requirements.
- Approve quality expectations.
- Resolve business definition conflicts.
- Ensure appropriate business accountability.

**LogiTrack example:** The Operations Manager may own shipment and delivery-status business definitions.

### 5.2 Data Steward

A data steward helps maintain the meaning, quality, consistency, and appropriate use of data.

Responsibilities:
- Maintain business definitions.
- Document data standards.
- Coordinate quality issue resolution.
- Maintain metadata.
- Support data classification.
- Coordinate between business and technical teams.

**LogiTrack example:** A logistics data steward ensures that `Delivered`, `In Transit`, and `Delivery Failed` have consistent definitions across systems.

### 5.3 Data Custodian

A data custodian is responsible for the technical care and protection of data.

Responsibilities:
- Manage storage and technical access.
- Implement backup and recovery.
- Apply security controls.
- Maintain infrastructure.
- Support data availability.

**LogiTrack example:** A platform administrator manages storage permissions and technical infrastructure.

### 5.4 Data Engineer

A data engineer implements technical solutions that follow governance requirements.

Responsibilities:
- Apply approved access controls.
- Build secure ingestion pipelines.
- Protect sensitive fields.
- Maintain technical metadata and lineage.
- Implement data quality checks.
- Support retention and deletion requirements.
- Prevent unauthorized exposure through analytical datasets.

### Role Comparison

| Role | Primary Accountability |
|---|---|
| Data Owner | Business accountability |
| Data Steward | Data meaning, standards, and quality coordination |
| Data Custodian | Technical protection and maintenance |
| Data Engineer | Secure and governed data implementation |
| Data Consumer | Responsible use of approved data |

One person may hold multiple responsibilities in a smaller organization. The important point is that responsibilities must be clear.

---

## 6. Data Classification

Data classification means categorizing data according to its sensitivity, business importance, and protection requirements.

Classification helps organizations decide:
- Who can access data.
- Where data can be stored.
- Whether encryption is required.
- Whether masking is required.
- Whether data can be shared.
- How long it can be retained.

### Common classification levels

| Classification | Meaning | Example |
|---|---|---|
| Public | Approved for public distribution | Public service information |
| Internal | Intended for employees or approved internal users | Internal operational metrics |
| Confidential | Restricted business information | Commercial contracts |
| Restricted / Highly Sensitive | Requires stronger protection | Personal identifiers, financial credentials |

Classification names differ between organizations. Follow the organization's approved classification policy rather than assuming these labels are universal.

### LogiTrack classification

| Data Element | Possible Classification |
|---|---|
| Shipment tracking number | Internal or Confidential, depending on policy |
| Customer name | Confidential |
| Customer phone number | Confidential or Restricted |
| Customer address | Confidential or Restricted |
| Public delivery service description | Public |
| Driver personal information | Confidential or Restricted |
| Aggregated delivery performance | Internal |

**Important:** Classification depends on business context, applicable laws, and organizational policy.

---

## 7. Authentication vs Authorization

These two concepts are fundamental to data security.

### 7.1 Authentication

Authentication verifies the identity of a user or system.

It answers:

**Who are you?**

Examples:
- Username and password.
- Multi-factor authentication (MFA).
- Service principal credentials.
- Managed identity.
- Certificates.

### 7.2 Authorization

Authorization determines what an authenticated identity is permitted to do.

It answers:

**What are you allowed to access or perform?**

Examples:
- Read a table.
- Create a table.
- Update a record.
- Execute a pipeline.
- Access a restricted dataset.

### Example

A LogiTrack analyst signs in successfully.

Authentication confirms the analyst's identity.

Authorization then determines whether that analyst can:
- Read the Gold delivery-performance dataset.
- Access customer contact information.
- Modify a production table.
- View restricted driver information.

Successful authentication does not automatically grant permission to access every dataset.

---

## 8. Access Control Models

Access control ensures users and systems receive only the permissions they need.

### 8.1 Role-Based Access Control (RBAC)

RBAC grants permissions through roles.

Instead of assigning permissions individually to every user, an administrator assigns users to roles.

Example:

| Role | Permissions |
|---|---|
| Data Engineer | Approved development and pipeline permissions |
| Data Analyst | Read approved analytical datasets |
| Finance Analyst | Read approved finance datasets |
| Platform Administrator | Approved infrastructure administration |

A user receives permissions through the assigned role.

### 8.2 Attribute-Based Access Control (ABAC)

ABAC makes access decisions using attributes.

Attributes may include:
- User department.
- User location.
- Data classification.
- Resource type.
- Time of access.
- Environment.
- Business purpose.

Example:

A user may access a shipment dataset only when:
- They belong to the Operations department.
- The dataset is approved for their classification level.
- They are using an authorized environment.

### RBAC vs ABAC

| Feature | RBAC | ABAC |
|---|---|---|
| Access decision | Based on roles | Based on attributes and policies |
| Complexity | Usually simpler | Usually more flexible and complex |
| Example | Analyst role can read Gold tables | Operations analyst can read regional shipment data |
| Best suited for | Common job-based permissions | Fine-grained contextual permissions |

Both approaches may be combined.

---

## 9. Principle of Least Privilege

The principle of least privilege means granting users and systems only the minimum permissions needed to perform their responsibilities.

### Example

A LogiTrack reporting analyst needs to read delivery-performance reports.

The analyst should receive:
- Read access to approved Gold tables.
- No permission to change Bronze source files.
- No permission to delete production tables.
- No access to unrelated restricted customer fields.

A data pipeline service identity should also receive only the permissions required to execute its workload.

### Why it matters

- Reduces accidental changes.
- Limits unauthorized access.
- Reduces the impact of compromised credentials.
- Protects sensitive information.
- Improves auditability.

**Interview point:** Never assume that every data engineer or analyst should have unrestricted access to all data.

---

## 10. Data Privacy and Sensitive Information

Data privacy concerns how personal information is collected, processed, stored, shared, and deleted.

Examples of personal information may include:
- Name.
- Phone number.
- Email address.
- Home address.
- Government-issued identifiers.
- Location information.
- Information that can identify a person directly or indirectly.

### LogiTrack example

The customer dataset contains:

| Customer_ID | Customer_Name | Phone_Number | City |
|---|---|---|---|
| C101 | Example Customer | 9876543210 | Hyderabad |
| C102 | Sample Customer | 9123456780 | Pune |

A delivery-performance analyst may only need:
- Customer_ID.
- City.
- Shipment count.
- Delivery performance.

The analyst may not need customer names or phone numbers.

The data platform should expose only the fields required for the approved business purpose.

---

## 11. Data Protection Techniques

Different techniques protect sensitive information. They have different purposes and should not be treated as interchangeable.

### 11.1 Encryption

Encryption transforms readable data into an encoded form that requires an appropriate key to decrypt.

Two common forms:

**Encryption at rest**
- Protects stored data.
- Examples include encrypted disks, databases, and object storage.

**Encryption in transit**
- Protects data moving between systems.
- Commonly implemented through TLS.

Example:

LogiTrack encrypts shipment data in storage and uses secure encrypted connections when transferring data from a source system to the data platform.

### 11.2 Data Masking

Masking hides or replaces sensitive values.

Example:

Original phone number:

`9876543210`

Masked value:

`******3210`

A reporting user sees only the permitted portion.

Masking can be applied dynamically at query time or statically when creating a protected dataset.

### 11.3 Data Tokenization

Tokenization replaces sensitive values with tokens that do not reveal the original value.

Example:

Original payment reference:

`PAY-987654`

Token:

`TOK-582031`

The original value is stored separately in a controlled system when reversibility is required.

### 11.4 Data Anonymization

Anonymization transforms data so individuals cannot reasonably be identified from the resulting dataset.

Example:

Instead of exposing individual customer records, LogiTrack publishes aggregate delivery statistics by region.

True anonymization requires careful assessment of re-identification risks.

### 11.5 Data Pseudonymization

Pseudonymization replaces direct identifiers with alternative identifiers.

Example:

Customer name:

`Example Customer`

Pseudonymous identifier:

`CUST_001`

A separate controlled mapping may allow authorized re-identification.

### Comparison

| Technique | Main Purpose | Reversible? |
|---|---|---|
| Encryption | Protect data from unauthorized reading | Yes, with the appropriate key |
| Masking | Hide some or all sensitive values | Depends on implementation |
| Tokenization | Replace sensitive values with tokens | Usually through a controlled mapping |
| Anonymization | Prevent identification of individuals | Designed to be irreversible |
| Pseudonymization | Reduce direct identification | Often reversible using separate information |

---

## 12. Metadata Management

Metadata means data about data.

Metadata helps users understand, discover, interpret, and manage datasets.

### Types of metadata

#### 12.1 Technical Metadata

Describes the technical structure of data.

Examples:
- Table name.
- Column name.
- Data type.
- File format.
- Storage location.
- Partition column.
- Schema.
- Table properties.

#### 12.2 Business Metadata

Describes business meaning.

Examples:
- Business definition of a shipment.
- Meaning of delivery status.
- Business owner.
- KPI definition.
- Data classification.
- Approved business usage.

#### 12.3 Operational Metadata

Describes how data is processed and maintained.

Examples:
- Pipeline execution time.
- Processing status.
- Number of records processed.
- Last successful load.
- Failed execution count.
- Source extraction time.

### LogiTrack metadata example

| Metadata Field | Value |
|---|---|
| Dataset | Gold_Delivery_Performance |
| Description | Delivery performance by shipment and region |
| Business Owner | Operations |
| Technical Owner | Data Engineering |
| Classification | Internal |
| Refresh Frequency | Daily |
| Source | Shipment database and delivery partner API |
| Quality Rule | Every delivered shipment must satisfy the approved timestamp rule |

Metadata improves discoverability, understanding, accountability, and maintenance.

---

## 13. Data Catalog

A data catalog is a searchable inventory of datasets and their associated metadata.

It helps users answer:
- What datasets are available?
- What does each column mean?
- Who owns a dataset?
- Where is it stored?
- How frequently is it refreshed?
- Is it certified or approved?
- What is its classification?
- Where did it originate?

### LogiTrack example

An analyst searches for `Delivery_Performance`.

The catalog displays:
- Dataset description.
- Business owner.
- Technical owner.
- Column definitions.
- Refresh frequency.
- Data quality status.
- Source lineage.
- Access requirements.

### Data Catalog vs Database

| Data Catalog | Database |
|---|---|
| Helps discover and understand data assets | Stores and manages data |
| Maintains searchable metadata | Maintains records and structures |
| Shows ownership and definitions | Provides query and transaction capabilities |
| Helps users find appropriate datasets | Provides access to stored data |

A data catalog does not replace the database or data platform.

---

## 14. Data Lineage

Data lineage describes where data originated, how it moved, and what transformations were applied.

It answers:

- Where did this data come from?
- Which source systems contributed to it?
- Which pipelines processed it?
- Which transformations changed it?
- Which reports depend on it?

### LogiTrack lineage example

```text
Shipment SQL Database
        |
        v
Bronze_Shipments
        |
        v
Silver_Shipments
        |
        v
Gold_Delivery_Performance
        |
        v
Delivery Performance Dashboard
```

A second source may contribute delivery events:

```text
Delivery Partner API
        |
        v
Bronze_Delivery_Events
        |
        v
Silver_Delivery_Events
        |
        v
Gold_Delivery_Performance
```

### Why lineage matters

Suppose the delivery-performance dashboard reports incorrect delivery times.

Lineage helps the engineering team trace the issue:
1. Identify the affected dashboard metric.
2. Find the Gold dataset.
3. Identify the transformation that calculates delivery duration.
4. Trace the relevant Silver records.
5. Investigate the Bronze records.
6. Compare the original source data.

Lineage supports debugging, impact analysis, audits, and trust.

---

## 15. Data Retention, Archival, and Deletion

Organizations should define how long data is retained and what happens when the retention period ends.

### 15.1 Data Retention

Retention defines how long data should be kept.

Example:

LogiTrack may define different retention periods for:
- Operational shipment records.
- Delivery event history.
- Pipeline execution logs.
- Temporary files.
- Audit records.

Actual periods must be determined by business requirements, contracts, and applicable laws.

### 15.2 Data Archival

Archival moves older data to a storage location intended for long-term retention.

Example:

Older shipment history may be moved from frequently accessed storage to a lower-cost archival tier, subject to access and recovery requirements.

### 15.3 Data Deletion

Deletion removes data when it is no longer required or when an approved deletion request must be fulfilled.

Deletion may require consideration of:
- Primary datasets.
- Derived datasets.
- Backups.
- Replicas.
- Extracted files.
- Downstream reports.
- Legal holds.

### Retention vs Archival vs Deletion

| Concept | Purpose |
|---|---|
| Retention | Defines how long data should be kept |
| Archival | Moves data to long-term storage |
| Deletion | Removes data according to approved rules |

**Important:** Data engineers should not invent retention periods or delete records based only on assumptions. They must implement approved policies.

---

## 16. Regulatory and Compliance Considerations

Compliance means following applicable laws, regulations, contractual requirements, and organizational policies.

Requirements depend on:
- The country where the organization operates.
- The location of individuals whose data is processed.
- The type of information collected.
- The organization's industry.
- Contractual and regulatory obligations.

Examples of relevant frameworks and regulations include:

| Regulation / Framework | General Focus |
|---|---|
| GDPR | Personal data protection in the EU/EEA context |
| India's DPDP Act, 2023 | Digital personal data protection in India |
| HIPAA | Certain protected health information in applicable US healthcare contexts |
| PCI DSS | Protection of payment card data |
| ISO/IEC 27001 | Information security management systems |

These are not interchangeable. Their applicability depends on the organization and processing activity.

### LogiTrack example

If LogiTrack processes customer personal information in India, the organization must assess its obligations under applicable Indian data protection requirements.

If it processes payment card information, payment security requirements may also apply.

If it operates across countries, additional jurisdiction-specific obligations may apply.

**Data engineer responsibility:** Implement approved technical controls and support compliance evidence. Legal and compliance teams determine the organization's obligations and interpret applicable requirements.

---

## 17. Data Governance Across the Medallion Architecture

Governance should apply throughout the data lifecycle, not only to the final reporting layer.

### Bronze Layer

Typical governance considerations:
- Record source system and ingestion timestamp.
- Preserve source information according to policy.
- Restrict raw data access.
- Identify sensitive source columns.
- Track ingestion and source lineage.

### Silver Layer

Typical governance considerations:
- Apply approved standardization rules.
- Enforce quality checks.
- Protect or remove unnecessary sensitive fields.
- Maintain consistent business definitions.
- Track transformation lineage.

### Gold Layer

Typical governance considerations:
- Publish approved business metrics.
- Provide certified datasets.
- Apply user-specific access restrictions.
- Expose only required business fields.
- Document KPI definitions and refresh frequency.

### Example

| Layer | Dataset | Governance Requirement |
|---|---|---|
| Bronze | Raw_Customer | Restricted access |
| Silver | Clean_Customer | Approved standardization and protection |
| Gold | Delivery_Performance | Approved business access and definitions |

The exact security design depends on the platform and organizational policy.

---

## 18. Governance in Development, Test, and Production

Data environments should be separated to prevent uncontrolled access and accidental production changes.

### Development

- Used to develop and test pipelines.
- Use synthetic or approved masked data where possible.
- Restrict access to development teams.
- Avoid unnecessary production personal data.

### Test

- Used for integration and validation.
- Use controlled test datasets.
- Verify security and quality rules.
- Validate deployment changes before production.

### Production

- Contains live business data.
- Enforce approved access controls.
- Protect sensitive data.
- Monitor activity and changes.
- Maintain audit records.
- Follow change management and retention policies.

### LogiTrack example

A developer should not need unrestricted access to all production customer information to test a delivery-duration transformation.

The organization should provide an approved test dataset that supports realistic testing without unnecessary exposure.

---

## 19. Auditing and Monitoring

Auditing records who accessed or changed data and when.

Monitoring identifies suspicious activity, policy violations, and operational problems.

Examples:
- Failed access attempts.
- Changes to permissions.
- Deletion of important tables.
- Unexpected exports.
- Unusual query activity.
- Changes to production pipelines.
- Access to restricted datasets.

### LogiTrack example

An alert may be raised if:
- A user repeatedly attempts to access restricted customer information.
- An unexpected identity modifies a production Gold table.
- A pipeline service identity accesses an unrelated storage location.

Audit logs should be protected from unauthorized modification and retained according to policy.

---

## 20. Practical Governance Scenario – LogiTrack

Assume LogiTrack wants to publish a Gold delivery-performance dataset.

The source systems contain:
- Shipment IDs.
- Customer names.
- Customer phone numbers.
- Delivery addresses.
- Shipment status.
- Delivery timestamps.
- Driver information.

The business wants analysts to measure:
- Total shipments.
- Delivered shipments.
- Failed deliveries.
- Average delivery duration.
- Delivery performance by region.

### Step 1: Identify ownership

- Operations owns delivery-status definitions.
- Customer Management owns customer business information.
- Data Engineering owns technical pipeline implementation.

### Step 2: Classify data

- Shipment metrics: Internal.
- Customer phone numbers: Confidential or Restricted.
- Driver personal details: Confidential or Restricted.

### Step 3: Define access

- Analysts can read approved Gold performance data.
- Customer contact information remains restricted.
- Engineers receive only the access needed for their responsibilities.

### Step 4: Protect data

- Encrypt data at rest and in transit.
- Mask sensitive fields where appropriate.
- Avoid exposing unnecessary personal information.

### Step 5: Document metadata

Document:
- Dataset purpose.
- Column definitions.
- Owner.
- Classification.
- Refresh frequency.
- Quality rules.

### Step 6: Maintain lineage

Record how SQL, API, and CSV source data contributes to the final Gold dataset.

### Step 7: Apply retention rules

Follow approved retention and deletion requirements for source and derived data.

### Step 8: Audit access

Maintain evidence of access, permission changes, and important production operations.

### Result

The organization receives a useful delivery-performance dataset without exposing unnecessary sensitive information or losing control of its data.

---

## 21. Common Data Governance Mistakes

1. Giving every engineer administrator access.
2. Assuming authentication automatically grants appropriate authorization.
3. Treating all data as equally sensitive.
4. Exposing personal information in Gold reporting tables without a business need.
5. Failing to assign business data owners.
6. Not documenting business definitions.
7. Ignoring lineage and source traceability.
8. Keeping data forever without an approved retention policy.
9. Deleting data without checking legal, contractual, and downstream requirements.
10. Treating masking and anonymization as identical.
11. Assuming encryption alone solves all security problems.
12. Ignoring development and test environment access.
13. Failing to review permissions periodically.
14. Not monitoring sensitive data access.
15. Treating governance as a one-time implementation rather than an ongoing process.

---

## 22. Data Engineer Responsibilities – Governance Checklist

A data engineer should be able to:

- Understand the organization's governance policies.
- Identify data owners and stewards.
- Follow data classification requirements.
- Apply least-privilege access.
- Use approved identities and credentials.
- Protect data in transit and at rest.
- Avoid exposing unnecessary sensitive columns.
- Apply approved masking or pseudonymization.
- Maintain dataset metadata.
- Support data lineage.
- Implement approved retention and deletion rules.
- Maintain auditability.
- Separate development, test, and production access.
- Support compliance and security reviews.
- Document technical governance decisions.

---

## 23. Interview Questions and Answers

### Q1. What is data governance?

Data governance is a framework of policies, standards, responsibilities, and controls that ensures data is properly managed, protected, trusted, and used appropriately.

### Q2. What is the difference between data governance and data management?

Governance defines the rules, responsibilities, and accountability. Data management performs the activities needed to collect, store, process, maintain, and use data.

### Q3. What is the difference between a data owner and a data steward?

A data owner is accountable for a data domain from a business perspective. A data steward helps maintain its definitions, standards, quality, and appropriate use.

### Q4. What is authentication?

Authentication verifies the identity of a user or system.

### Q5. What is authorization?

Authorization determines what an authenticated user or system is allowed to access or perform.

### Q6. Explain RBAC.

Role-Based Access Control assigns permissions to roles. Users receive permissions through the roles assigned to them.

### Q7. What is the principle of least privilege?

It means granting users and systems only the minimum access required to perform their responsibilities.

### Q8. What is data masking?

Data masking hides or replaces sensitive values so users cannot see the original information in an unauthorized context.

### Q9. What is the difference between encryption and masking?

Encryption protects data by transforming it into ciphertext that can be decrypted with an appropriate key. Masking hides or replaces values in a particular representation or access context.

### Q10. What is metadata?

Metadata is data about data. It describes technical structure, business meaning, ownership, and operational details.

### Q11. What is data lineage?

Data lineage tracks data from its source through ingestion and transformations to downstream datasets and reports.

### Q12. What is a data catalog?

A data catalog is a searchable inventory of data assets and their metadata, helping users discover and understand datasets.

### Q13. Why is data classification important?

It helps determine the required protection, access, handling, storage, and sharing rules for different types of data.

### Q14. What is the difference between data archival and deletion?

Archival moves data to long-term storage for continued retention. Deletion removes data according to an approved policy.

### Q15. How would you protect sensitive data in a data lakehouse?

I would first understand the classification and access policies, then apply least-privilege permissions, secure identities, encryption, approved masking or pseudonymization, restricted access to raw data, and appropriate auditing. I would also ensure Gold datasets expose only fields needed for approved business purposes.

---

## 24. Category Completion Checklist

Before moving to the next category, confirm that you can explain:

- [ ] Data governance and its purpose.
- [ ] Governance vs management vs security.
- [ ] Data owner, steward, custodian, and engineer responsibilities.
- [ ] Data classification.
- [ ] Authentication vs authorization.
- [ ] RBAC vs ABAC.
- [ ] Least privilege.
- [ ] Data privacy and sensitive information.
- [ ] Encryption at rest and in transit.
- [ ] Masking, tokenization, anonymization, and pseudonymization.
- [ ] Technical, business, and operational metadata.
- [ ] Data catalog.
- [ ] Data lineage.
- [ ] Retention, archival, and deletion.
- [ ] Regulatory and compliance considerations.
- [ ] Governance across Bronze, Silver, and Gold.
- [ ] Development, test, and production governance.
- [ ] Auditing and monitoring.
- [ ] Data engineer governance responsibilities.

---

## 25. Final Summary

Data governance ensures that organizational data is trustworthy, secure, understandable, properly owned, and used responsibly.

The most important ideas are:

1. Governance defines rules and accountability.
2. Data owners and stewards establish business responsibility.
3. Classification determines how data should be protected.
4. Authentication verifies identity; authorization controls permissions.
5. Least privilege reduces unnecessary access.
6. Encryption, masking, tokenization, and anonymization serve different purposes.
7. Metadata and catalogs help users understand and discover data.
8. Lineage provides traceability from source to report.
9. Retention, archival, and deletion must follow approved policies.
10. Governance applies across the entire data lifecycle and every medallion layer.

**Key Data Engineering principle:** Building a pipeline that moves data successfully is not enough. A production-ready data solution must also ensure that the data is protected, traceable, governed, and used appropriately.

---

## 26. Knowledge Checkpoint – LogiTrack

LogiTrack's Gold delivery-performance dataset contains shipment IDs, customer names, phone numbers, delivery addresses, and delivery metrics.

The business wants all analysts to access the dataset, but analysts only need shipment IDs, regions, delivery status, and delivery duration.

**Question:** How would you design the governance and security controls so analysts can perform their work without exposing unnecessary customer information?

Consider:
- Data classification.
- Least privilege.
- RBAC or ABAC.
- Data masking or column-level access.
- Gold dataset design.
- Metadata and lineage.
- Auditing.

Explain your approach in your own words before moving to the next category.