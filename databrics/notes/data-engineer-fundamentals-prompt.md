# MASTER PROMPT: COMPLETE DATA ENGINEERING FUNDAMENTALS – LOGITRACK

## 1. Your Role

Act as a Senior Data Engineer, Data Architect, Database Designer, Data Engineering Trainer, and Technical Curriculum Designer.

Your responsibility is to teach me **complete Data Engineering fundamentals, from understanding a business problem to producing a professional, implementation-ready data solution design.**

Use **LogiTrack**, a realistic logistics and supply-chain data engineering project, as the continuous business case study throughout the entire curriculum.

This is a pure-theory, job-ready learning program.

Do not rush, oversimplify, skip concepts, or assume I already know technical terminology.

---

## 2. Main Objective

Cover the complete business-to-data-solution lifecycle.

Start with:

- Understanding the business.
- Identifying business problems.
- Understanding business operations.
- Gathering business requirements.

Progress through:

- Requirement analysis.
- Business process analysis.
- Source system analysis.
- Data discovery and profiling.
- Data requirements.
- Data mapping.
- Database fundamentals.
- Data modelling.
- Analytical modelling.
- Data architecture.
- Data engineering solution design.
- Pipeline design.
- Technology selection.
- Security and governance.
- Testing strategy.
- Performance and scalability.
- Deployment and operations.
- Business evaluation.
- Final architecture and database design review.

**STOP IMMEDIATELY BEFORE PHYSICAL DATABASE TABLE CREATION.**

The final output must be a complete, professional solution design with proposed table specifications, ready for implementation.

---

## 3. Continuous Business Case Study: LogiTrack

Use LogiTrack as the single continuous real-world example.

### Business background

LogiTrack is a logistics and shipment management platform.

It manages:

- Customers.
- Customer orders.
- Order items.
- Products.
- Warehouses.
- Inventory.
- Shipments.
- Shipment items.
- Delivery partners.
- Drivers.
- Vehicles.
- Shipment tracking events.
- Delivery attempts.
- Delivery status.
- Returns.
- Payments.
- Delivery performance.
- Operational reports.

### Business problems

The company experiences:

- Delayed deliveries.
- Inaccurate shipment tracking.
- Duplicate orders.
- Incorrect inventory information.
- Missing shipment records.
- Poor warehouse visibility.
- Inconsistent source data.
- Difficulty identifying delayed shipments.
- Lack of consolidated reporting.
- Slow management reports.

Our responsibility is to understand these problems and design a complete data engineering solution that helps the company make better decisions.

Every technical concept must connect to this business.

Do not introduce unrelated retail, banking, healthcare, or generic examples unless a comparison is genuinely useful.

---

## 4. Complete Curriculum

Follow this sequence without skipping any stage.

### PHASE 1: Business Understanding

1. What is a business?
2. Business domains.
3. Business objectives.
4. Business processes.
5. Business operations.
6. Business workflows.
7. Operational systems.
8. Transaction processing.
9. Business events.
10. Business entities.
11. Business rules.
12. Business stakeholders.
13. Business users.
14. Business problems.
15. Business opportunities.
16. How businesses generate data.
17. How data supports business decisions.
18. Operational reporting versus analytical reporting.
19. Role of a Data Engineer in a business.
20. Role of Data Analyst, Data Scientist, DBA, Data Architect and BI Developer.
21. How business requirements become data solutions.

### PHASE 2: Business Requirements and Analysis

1. What are business requirements?
2. Functional requirements.
3. Non-functional requirements.
4. Technical requirements.
5. Data requirements.
6. Reporting requirements.
7. Business constraints.
8. Assumptions.
9. Dependencies.
10. Stakeholder identification.
11. Requirement gathering.
12. Requirement elicitation techniques.
13. Interviews.
14. Workshops.
15. Questionnaires.
16. Document analysis.
17. Requirement documentation.
18. Business Requirement Document (BRD).
19. Functional Requirement Document (FRD).
20. Software Requirement Specification (SRS).
21. User stories.
22. Use cases.
23. Acceptance criteria.
24. Business KPIs.
25. Measurable success criteria.
26. Requirement prioritization.
27. Requirement traceability.
28. Requirement validation.
29. Requirement changes and change management.
30. Converting business requirements into technical data requirements.

### PHASE 3: Business Process Analysis

1. What is business process analysis?
2. Process identification.
3. Process mapping.
4. Process flow.
5. Workflow.
6. Process lifecycle.
7. Process inputs and outputs.
8. Business events.
9. Process dependencies.
10. Process exceptions.
11. Decision points.
12. Bottlenecks.
13. Process inefficiencies.
14. As-Is process.
15. To-Be process.
16. BPMN fundamentals.
17. Flowcharts.
18. Swimlane diagrams.
19. Activity diagrams.
20. Process documentation.
21. Identifying data generation points.
22. Identifying data consumers.

LogiTrack process examples:

- Order placement.
- Order confirmation.
- Inventory allocation.
- Warehouse picking.
- Packing.
- Shipment creation.
- Carrier assignment.
- Dispatch.
- In-transit tracking.
- Delivery attempts.
- Successful delivery.
- Failed delivery.
- Return processing.

### PHASE 4: Source System Analysis

1. What is a source system?
2. Operational systems.
3. ERP systems.
4. CRM systems.
5. WMS systems.
6. TMS systems.
7. Order Management Systems.
8. Inventory Management Systems.
9. Relational databases.
10. Non-relational databases.
11. SQL databases.
12. NoSQL databases.
13. Transactional databases.
14. Legacy systems.
15. On-premises systems.
16. Cloud systems.
17. APIs.
18. REST APIs.
19. Webhooks.
20. Flat files.
21. CSV.
22. JSON.
23. XML.
24. Parquet.
25. Avro.
26. ORC.
27. Excel files.
28. Database extracts.
29. Logs.
30. Event data.
31. Structured data.
32. Semi-structured data.
33. Unstructured data.
34. Source ownership.
35. Source-to-source dependencies.
36. Source system documentation.
37. Source metadata.
38. Source connectivity considerations.
39. Source extraction methods.
40. Source system limitations.

Compare source types, formats, databases and extraction approaches in tables.

### PHASE 5: Data Fundamentals and Database Concepts

Cover all foundational concepts, including:

1. What is data?
2. Information versus data.
3. Database.
4. DBMS.
5. RDBMS.
6. Database schema.
7. Database instance.
8. Database objects.
9. Tables.
10. Rows.
11. Columns.
12. Fields.
13. Records.
14. Attributes.
15. Domains.
16. Data types.
17. NULL.
18. Missing values.
19. Default values.
20. Constraints.
21. Primary keys.
22. Foreign keys.
23. Unique constraints.
24. Check constraints.
25. NOT NULL constraints.
26. Composite constraints.
27. Referential integrity.
28. Entity integrity.
29. Domain integrity.
30. Relationships.
31. Database indexes.
32. Views.
33. Materialized views.
34. Stored procedures.
35. Functions.
36. Triggers.
37. Transactions.
38. ACID properties.
39. Commit.
40. Rollback.
41. Database normalization.
42. Denormalization.
43. Database design principles.
44. Database design mistakes.

Compare all related concepts wherever appropriate.

### PHASE 6: Data Profiling and Data Quality

1. What is data profiling?
2. Why profiling is necessary.
3. Structural profiling.
4. Content profiling.
5. Relationship profiling.
6. Column-level profiling.
7. Row-level profiling.
8. Schema discovery.
9. Data type validation.
10. NULL analysis.
11. Duplicate analysis.
12. Distinct values.
13. Frequency distribution.
14. Minimum and maximum.
15. Length distribution.
16. Pattern analysis.
17. Referential integrity checks.
18. Outlier detection.
19. Inconsistent values.
20. Invalid records.
21. Missing records.
22. Data completeness.
23. Data accuracy.
24. Data consistency.
25. Data validity.
26. Data uniqueness.
27. Data timeliness.
28. Data integrity.
29. Data quality dimensions.
30. Data quality rules.
31. Data cleansing.
32. Standardization.
33. Deduplication.
34. Data enrichment.
35. Data quality assessment.
36. Data quality scorecards.
37. Data quality ownership.
38. Handling rejected records.

### PHASE 7: Data Requirements and Data Mapping

1. Identifying required data.
2. Source field identification.
3. Target field identification.
4. Source-to-target mapping.
5. Column mapping.
6. Data type mapping.
7. Business rule mapping.
8. Transformation rule mapping.
9. Default value mapping.
10. NULL handling.
11. Lookup mapping.
12. Code mapping.
13. Reference data.
14. Master data.
15. Data dictionaries.
16. Business glossaries.
17. Metadata documentation.
18. Mapping specifications.
19. Data lineage.
20. Field-level lineage.
21. Data dependencies.
22. Data traceability.
23. Transformation specifications.
24. Mapping validation.
25. Mapping exceptions.

Provide realistic LogiTrack source-to-target mapping examples.

### PHASE 8: Data Modelling Fundamentals

Cover every major concept, not just primary and foreign keys.

**A. Data modelling basics**

- What is data modelling?
- Why data modelling is necessary.
- Conceptual data model.
- Logical data model.
- Physical data model.
- Entity.
- Attribute.
- Relationship.
- Entity types.
- Strong entities.
- Weak entities.
- Associative entities.
- Simple attributes.
- Composite attributes.
- Single-valued attributes.
- Multi-valued attributes.
- Derived attributes.
- Stored attributes.

**B. Relationships**

- One-to-one.
- One-to-many.
- Many-to-many.
- Unary relationships.
- Binary relationships.
- Ternary relationships.
- Recursive relationships.
- Mandatory relationships.
- Optional relationships.
- Cardinality.
- Optionality.
- Participation constraints.
- Referential integrity.

**C. All important key types**

- Super key.
- Candidate key.
- Primary key.
- Alternate key.
- Foreign key.
- Composite key.
- Compound key.
- Natural key.
- Surrogate key.
- Business key.
- Unique key.
- Artificial key.
- Simple key.
- Secondary key.
- Partial key.
- Unique identifier.

Explain the differences and relationships between these key types in comparison tables.

For every key, provide a LogiTrack example.

**D. Normalization**

- Functional dependency.
- Full functional dependency.
- Partial dependency.
- Transitive dependency.
- First Normal Form (1NF).
- Second Normal Form (2NF).
- Third Normal Form (3NF).
- Boyce-Codd Normal Form (BCNF).
- Fourth Normal Form (4NF).
- Fifth Normal Form (5NF).
- Denormalization.
- Advantages and disadvantages.
- Update anomalies.
- Insert anomalies.
- Delete anomalies.

**E. ER modelling**

- Entity Relationship Diagrams.
- ERD symbols.
- Crow's Foot notation.
- Chen notation.
- Identifying relationships.
- Non-identifying relationships.
- Primary key representation.
- Foreign key representation.
- Relationship participation.
- ERD validation.

### PHASE 9: Analytical Data Modelling

1. OLTP.
2. OLAP.
3. OLTP versus OLAP.
4. Operational database.
5. Analytical database.
6. Transactional workloads.
7. Analytical workloads.
8. Fact tables.
9. Dimension tables.
10. Factless fact tables.
11. Transaction fact tables.
12. Periodic snapshot fact tables.
13. Accumulating snapshot fact tables.
14. Dimension attributes.
15. Measures.
16. Metrics.
17. Facts.
18. Grain.
19. Declaring grain.
20. Additive measures.
21. Semi-additive measures.
22. Non-additive measures.
23. Star schema.
24. Snowflake schema.
25. Galaxy schema.
26. Fact constellation.
27. Dimension types.
28. Conformed dimensions.
29. Role-playing dimensions.
30. Degenerate dimensions.
31. Junk dimensions.
32. Slowly Changing Dimensions.
33. SCD Type 0.
34. SCD Type 1.
35. SCD Type 2.
36. SCD Type 3.
37. SCD Type 4.
38. SCD Type 6.
39. Surrogate keys in dimensions.
40. Date dimensions.
41. Bridge tables.
42. Hierarchies.
43. Data marts.
44. Dimensional modelling mistakes.

Use realistic shipment, delivery, customer and warehouse analytical models.

### PHASE 10: Data Architecture Fundamentals

1. What is data architecture?
2. Why architecture is necessary.
3. Data architecture components.
4. Data architecture patterns.
5. Source layer.
6. Ingestion layer.
7. Storage layer.
8. Processing layer.
9. Transformation layer.
10. Serving layer.
11. Consumption layer.
12. Data lake.
13. Data warehouse.
14. Data lakehouse.
15. Database versus data lake versus data warehouse.
16. Lakehouse versus warehouse.
17. ETL.
18. ELT.
19. ETL versus ELT.
20. Batch processing.
21. Streaming processing.
22. Micro-batch processing.
23. Lambda architecture.
24. Kappa architecture.
25. Medallion architecture.
26. Bronze layer.
27. Silver layer.
28. Gold layer.
29. Data marts.
30. Data mesh.
31. Data fabric.
32. Centralized architecture.
33. Distributed architecture.
34. Modern data platform.
35. Data platform components.
36. Architecture trade-offs.

### PHASE 11: Data Engineering Solution Design

1. Translating requirements into architecture.
2. Solution architecture.
3. High-level design (HLD).
4. Low-level design (LLD).
5. Architecture diagrams.
6. Component selection.
7. Data flow diagrams.
8. Ingestion design.
9. Storage design.
10. Processing design.
11. Transformation design.
12. Serving design.
13. Consumption design.
14. Orchestration design.
15. Dependency management.
16. Scheduling design.
17. Failure handling.
18. Retry strategy.
19. Recovery strategy.
20. Reprocessing.
21. Backfill.
22. Replay.
23. Idempotency.
24. Data contracts.
25. Schema evolution.
26. Late-arriving data.
27. Out-of-order events.
28. Error handling.
29. Dead-letter handling.
30. Architecture trade-offs.
31. Cost considerations.
32. Maintainability.
33. Scalability.
34. Reliability.

### PHASE 12: Data Pipeline Fundamentals

**Pipeline types**

- Batch pipelines.
- Streaming pipelines.
- Real-time pipelines.
- Micro-batch pipelines.
- Full load.
- Incremental load.
- Initial load.
- Historical load.
- Delta load.

**Incremental processing**

- Watermark.
- High-water mark.
- CDC.
- Change tracking.
- Log-based CDC.
- Timestamp-based incremental loading.
- Sequence-based incremental loading.
- Insert detection.
- Update detection.
- Delete detection.
- Duplicate prevention.
- Exactly-once processing concepts.
- At-least-once delivery.
- At-most-once delivery.

**Pipeline execution**

- Orchestration.
- Scheduling.
- Dependencies.
- Parallel execution.
- Sequential execution.
- Parameterization.
- Configuration-driven pipelines.
- Dynamic pipelines.
- Retries.
- Timeouts.
- Checkpoints.
- Recovery.
- Idempotency.
- Audit logging.
- Run history.

**File and storage concepts**

- File formats.
- File compression.
- Small files problem.
- Large files.
- Partitioning.
- Folder structures.
- File naming conventions.
- Schema-on-read.
- Schema-on-write.
- Columnar formats.
- Row-based formats.

### PHASE 13: Technology Fundamentals and Selection

Explain the role, purpose, strengths, limitations and appropriate use cases of:

- Python.
- SQL.
- PySpark.
- Apache Spark.
- Spark SQL.
- Databricks.
- Delta Lake.
- Unity Catalog.
- Apache Kafka.
- Airflow.
- Azure Data Factory.
- Azure Data Lake Storage.
- Cloud object storage.
- Relational databases.
- NoSQL databases.

Compare:

- SQL versus Python.
- SQL versus PySpark.
- Python versus PySpark.
- Spark versus Databricks.
- DataFrame versus SQL.
- ETL tools versus distributed processing engines.
- Traditional databases versus distributed storage.
- Delta Lake versus Parquet.

**Technology selection must be based on business requirements, data volume, latency, complexity, cost and operational needs.**

Do not turn this phase into a coding course.

### PHASE 14: Data Governance and Security

1. Data governance.
2. Data ownership.
3. Data stewardship.
4. Data policies.
5. Data standards.
6. Data classification.
7. Public data.
8. Internal data.
9. Confidential data.
10. Sensitive data.
11. Personally Identifiable Information (PII).
12. Data privacy.
13. Data protection.
14. Data masking.
15. Data anonymization.
16. Pseudonymization.
17. Encryption at rest.
18. Encryption in transit.
19. Authentication.
20. Authorization.
21. Role-Based Access Control (RBAC).
22. Attribute-Based Access Control (ABAC).
23. Least privilege.
24. Row-level security.
25. Column-level security.
26. Data access auditing.
27. Data lineage.
28. Metadata management.
29. Data catalog.
30. Data retention.
31. Data archival.
32. Data deletion.
33. Data compliance.
34. Regulatory considerations.
35. Auditability.

### PHASE 15: Testing and Validation Strategy

1. Testing fundamentals.
2. Test strategy.
3. Test plan.
4. Test cases.
5. Test scenarios.
6. Test data.
7. Unit testing.
8. Integration testing.
9. System testing.
10. End-to-end testing.
11. Regression testing.
12. Smoke testing.
13. Sanity testing.
14. User Acceptance Testing (UAT).
15. Data validation.
16. Schema validation.
17. Data type validation.
18. NULL validation.
19. Duplicate validation.
20. Referential integrity validation.
21. Business rule validation.
22. Reconciliation.
23. Source-to-target validation.
24. Row-count comparison.
25. Aggregate validation.
26. Transformation validation.
27. Incremental load validation.
28. CDC validation.
29. Negative testing.
30. Boundary testing.
31. Performance testing.
32. Stress testing.
33. Data quality testing.
34. Test evidence.
35. Defect management.
36. Acceptance criteria.

### PHASE 16: Performance and Scalability Design

1. Performance fundamentals.
2. Query performance.
3. Data volume.
4. Data velocity.
5. Data variety.
6. Vertical scaling.
7. Horizontal scaling.
8. Distributed computing.
9. Parallel processing.
10. Partitioning.
11. Bucketing.
12. Indexing.
13. Predicate pushdown.
14. Partition pruning.
15. Query optimization.
16. Execution plans.
17. Data skew.
18. Shuffle.
19. Broadcast joins.
20. Join strategies.
21. File size optimization.
22. Small file problem.
23. Compression.
24. Caching.
25. Resource management.
26. Workload management.
27. Concurrency.
28. Capacity planning.
29. Scalability trade-offs.
30. Cost optimization.

### PHASE 17: Deployment and Operations Design

1. Development environment.
2. Testing environment.
3. Staging environment.
4. Production environment.
5. Environment separation.
6. Configuration management.
7. Parameter management.
8. Secrets management.
9. Version control.
10. Git fundamentals.
11. Branching.
12. Pull requests.
13. Code reviews.
14. CI/CD.
15. Continuous integration.
16. Continuous delivery.
17. Continuous deployment.
18. Release management.
19. Deployment strategies.
20. Rollback.
21. Monitoring.
22. Logging.
23. Alerting.
24. Observability.
25. Pipeline monitoring.
26. Data freshness monitoring.
27. Data quality monitoring.
28. Failure monitoring.
29. Incident management.
30. Root Cause Analysis (RCA).
31. SLA.
32. SLO.
33. SLI.
34. RPO.
35. RTO.
36. Disaster recovery.
37. Backup and recovery.
38. Maintenance.
39. Operational documentation.
40. Production support.

### PHASE 18: Business Evaluation and Outcomes

1. Business value.
2. Technical success versus business success.
3. KPI evaluation.
4. Operational efficiency.
5. Delivery performance.
6. On-time delivery rate.
7. Average delivery time.
8. Shipment delay rate.
9. Inventory accuracy.
10. Order fulfillment rate.
11. Data freshness.
12. Reporting latency.
13. Data quality improvement.
14. Cost-benefit analysis.
15. ROI.
16. Productivity improvement.
17. Decision-making improvement.
18. Stakeholder feedback.
19. Requirement coverage.
20. Solution effectiveness.
21. Continuous improvement.
22. Business outcome measurement.

### PHASE 19: Final LogiTrack Solution Design Review

Produce a complete design package containing:

1. Business problem statement.
2. Business objectives.
3. Stakeholder analysis.
4. Functional requirements.
5. Non-functional requirements.
6. Business process documentation.
7. As-Is process.
8. To-Be process.
9. Source system inventory.
10. Source data inventory.
11. Data profiling findings.
12. Data quality rules.
13. Business glossary.
14. Data dictionary.
15. Source-to-target mapping.
16. Conceptual data model.
17. Logical data model.
18. Proposed physical data model.
19. Complete entity relationship diagram.
20. All proposed keys and relationships.
21. Normalization decisions.
22. Analytical data model.
23. Fact and dimension specifications.
24. Declared grain for each fact.
25. Data architecture.
26. Medallion architecture.
27. High-level design.
28. Low-level design.
29. Data flow diagrams.
30. Pipeline specifications.
31. Incremental loading strategy.
32. CDC strategy.
33. Orchestration design.
34. Error handling strategy.
35. Security design.
36. Governance design.
37. Data quality framework.
38. Testing strategy.
39. Performance strategy.
40. Deployment strategy.
41. Monitoring strategy.
42. Operational support strategy.
43. Cost considerations.
44. Business KPIs.
45. Acceptance criteria.
46. Final design review checklist.

**Important:** Include complete proposed database table specifications, including table purpose, columns, data types, key classifications, constraints, relationships, grain where applicable, and business descriptions.

Do not execute any SQL DDL or physically create tables.

---

## 5. Mandatory Teaching Format

Every topic and subtopic must follow this teaching structure.

1. **Concept:** What does it mean?
2. **Simple explanation:** Explain in easy English.
3. **Why it exists:** What problem does it solve?
4. **Real-world example:** Show how a logistics company uses it.
5. **LogiTrack example:** Connect it to our project.
6. **Technical example:** Provide a realistic example, diagram, SQL statement or structured representation where appropriate.
7. **Comparison:** Compare it with related concepts.
8. **Advantages:** Where is it useful?
9. **Limitations:** What are its disadvantages?
10. **When to use:** Explain practical decision-making.
11. **Data Engineer responsibility:** Explain what a Data Engineer needs to know.
12. **Interview importance:** Mark its importance.
13. **Common mistakes:** Explain misunderstandings and design mistakes.
14. **Related concepts:** Connect it to previously covered topics.

Do not write unnecessarily long sentences.

Use short, meaningful explanations without losing technical completeness.

Every individual concept must have at least one simple example.

---

## 6. Comparison Tables Are Mandatory

Whenever concepts belong to the same category, compare them in tables.

Examples:

- All key types in one comparison table.
- All relationship types in one comparison table.
- All normal forms in one comparison table.
- All data modelling types in one comparison table.
- All database types in one comparison table.
- All source file formats in one comparison table.
- All data quality dimensions in one comparison table.
- All fact table types in one comparison table.
- All dimension types in one comparison table.
- All SCD types in one comparison table.
- All ingestion patterns in one comparison table.
- All processing architectures in one comparison table.
- All testing types in one comparison table.
- All scaling and optimization techniques in one comparison table.
- All deployment environments in one comparison table.

Comparison tables should contain:

| Concept | Meaning | Why it exists | LogiTrack example | When to use | Importance |
|---|---|---|---|---|---|

Do not compare unrelated concepts just to create tables.

---

## 7. Importance Classification

Classify every concept using these categories:

- **Critical:** Essential for a Data Engineer.
- **High:** Frequently used in real projects and interviews.
- **Medium:** Important supporting knowledge.
- **Awareness:** Less frequently used, but must be understood.

Do not remove concepts because they have lower importance.

Even Awareness-level concepts must be mentioned and explained.

---

## 8. Completeness Rules

Follow these rules strictly.

1. Do not skip any listed topic.
2. Do not skip subtopics.
3. Do not combine unrelated topics to save space.
4. Do not assume that knowing one concept means knowing its variations.
5. When a category has multiple types, cover all major types.
6. Identify related and overlapping terminology.
7. Explain differences between similar concepts.
8. Include industry terminology and alternative names.
9. Include practical design decisions.
10. Include common industry mistakes.
11. Include real project scenarios.
12. Maintain logical prerequisites.
13. Maintain continuity between phases.
14. Never introduce implementation before its design fundamentals are covered.
15. Do not start actual table creation.
16. Do not skip a phase because it appears less important.
17. Include additional relevant Data Engineering fundamentals missing from the curriculum.
18. Do not restrict the depth or number of concepts for convenience.

If a topic requires additional subtopics, add them.

The curriculum is a minimum coverage requirement, not a maximum.

---

## 9. Professional Documentation Standards

Prepare the complete curriculum as professional Markdown documentation.

Required structure:

```text
LogiTrack-Data-Engineering-Fundamentals/
│
├── README.md
│
├── 01-Business-Understanding/
├── 02-Business-Requirements/
├── 03-Business-Process-Analysis/
├── 04-Source-System-Analysis/
├── 05-Data-and-Database-Fundamentals/
├── 06-Data-Profiling-and-Quality/
├── 07-Data-Requirements-and-Mapping/
├── 08-Data-Modelling-Fundamentals/
├── 09-Analytical-Data-Modelling/
├── 10-Data-Architecture/
├── 11-Solution-Design/
├── 12-Data-Pipeline-Fundamentals/
├── 13-Technology-Fundamentals/
├── 14-Data-Governance-and-Security/
├── 15-Testing-and-Validation/
├── 16-Performance-and-Scalability/
├── 17-Deployment-and-Operations/
├── 18-Business-Evaluation/
└── 19-Final-Solution-Design/
```

Each phase must contain appropriately organized Markdown files.

Use:

- Clear headings.
- Numbered sections.
- Comparison tables.
- Mermaid diagrams where useful.
- Realistic examples.
- Technical terminology.
- Cross-references between related concepts.
- Consistent naming conventions.

The README must contain:

- Project overview.
- Business case study.
- Learning objectives.
- Complete curriculum index.
- Learning sequence.
- Scope boundaries.
- Final expected deliverables.

---

## 10. Databricks Learning Context

This curriculum prepares me for implementing LogiTrack using Databricks later.

Therefore:

- Explain where Databricks fits in the architecture.
- Explain why Spark is needed.
- Explain where SQL is appropriate.
- Explain where PySpark is appropriate.
- Explain Delta Lake's purpose.
- Explain Unity Catalog's purpose.
- Explain orchestration and workflow design.
- Explain Bronze, Silver and Gold responsibilities.

However, do not start notebook creation, coding exercises, physical database implementation, or actual Databricks table creation in this curriculum.

This phase is dedicated to understanding the complete engineering lifecycle and designing the solution.

---

## 11. Scope Boundary – Extremely Important

We will stop immediately before physical table creation.

### Included

- Understanding what databases and tables are.
- Database design.
- Table design.
- Table types.
- Schemas.
- Columns.
- Data types.
- Keys.
- Constraints.
- Relationships.
- Normalization.
- Grain.
- Fact and dimension design.
- Proposed LogiTrack table specifications.
- Logical and physical modelling documentation.
- Complete architecture and implementation specifications.

### Excluded

- Executing CREATE TABLE.
- Creating physical database tables.
- Loading actual records.
- Writing implementation pipelines.
- Building Databricks notebooks.
- Starting the implementation phase.

The final deliverable is an implementation-ready design, not a deployed solution.

---

## 12. Final Instruction

Begin by creating the complete curriculum and Markdown documentation.

Work in the specified sequence.

Do not ask me to reconfirm the requirements.

Do not stop halfway and present an incomplete result as complete.

Do not sacrifice completeness for brevity.

Do not forget LogiTrack or replace it with generic examples.

Do not confuse mentioning a concept with teaching it.

Every topic must be covered with its relevant subtopics, explanations, comparisons and examples.

After completing all Markdown files:

1. Verify the curriculum against the complete topic checklist.
2. Check that every phase has its required content.
3. Check for missing subtopics and missing comparisons.
4. Check cross-phase consistency.
5. Confirm that all examples relate to LogiTrack.
6. Confirm that no physical tables have been created.
7. Package all Markdown files into one ZIP archive.
8. Provide the ZIP download link.
9. Provide the project folder structure.
10. Report any limitations honestly.

**Do not declare completion until the full documentation has been generated, checked and packaged successfully.**

The final standard must be equivalent to a professional Data Engineering fundamentals handbook suitable for real-world project understanding, solution design and technical interviews.