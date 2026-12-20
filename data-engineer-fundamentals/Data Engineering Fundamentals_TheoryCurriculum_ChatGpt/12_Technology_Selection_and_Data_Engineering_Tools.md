# Category 12 – Technology Selection and Data Engineering Tools

## 1. Learning Objectives

By the end of this category, you should be able to:

1. Explain why technology selection is important in data engineering.
2. Understand the different technology categories in a data platform.
3. Differentiate programming languages, databases, storage systems and processing engines.
4. Understand ingestion, transformation and orchestration technologies.
5. Understand data lake, data warehouse and lakehouse technology choices.
6. Evaluate batch and streaming technologies.
7. Understand cloud-based and self-managed technology options.
8. Evaluate tools using business and technical criteria.
9. Understand technology trade-offs, limitations and dependencies.
10. Explain how to select technologies for the LogiTrack solution.

---

# 2. What Is Technology Selection?

## 2.1 Simple Definition

Technology selection is the process of choosing appropriate tools, platforms, frameworks and services to solve a business and technical problem.

In simple terms:

**Technology selection means choosing the right tool for the job.**

Consider building a house.

You need to select:

- Bricks.
- Cement.
- Steel.
- Electrical equipment.
- Plumbing materials.
- Construction machinery.

You do not select materials simply because they are popular. You select them based on the building's requirements, safety, durability and budget.

Data engineering follows the same principle.

An organization must select technologies based on its data requirements, workload, architecture, skills, cost and operational needs.

## 2.2 LogiTrack Example

LogiTrack needs to:

- Extract data from SQL databases.
- Retrieve delivery partner data through REST APIs.
- Ingest daily CSV files.
- Store historical data.
- Process large shipment datasets.
- Build analytical models.
- Support daily reports.
- Provide near-real-time shipment visibility.

Different technologies solve different parts of this problem.

For example:

- Python can support API ingestion and automation.
- SQL can query relational data.
- Object storage can hold raw files.
- Spark can process distributed datasets.
- A data warehouse or lakehouse can support analytics.
- An orchestrator can coordinate pipeline execution.
- A monitoring system can track failures.

The goal is not to use every available technology. It is to select a suitable combination.

---

# 3. Why Is Technology Selection Important?

A poor technology choice can create long-term problems.

Examples:

- Selecting a tool that cannot handle expected data volume.
- Choosing streaming infrastructure when daily processing is sufficient.
- Using an expensive platform for a small workload.
- Selecting a database that cannot support required analytical queries.
- Choosing a tool the organization cannot maintain.
- Creating unnecessary technology dependencies.

Good technology selection helps achieve:

1. Business requirement alignment.
2. Performance.
3. Scalability.
4. Reliability.
5. Security.
6. Maintainability.
7. Cost control.
8. Integration with existing systems.
9. Operational simplicity.

## 3.1 Business First, Technology Second

A common mistake is beginning with a tool:

"We should use Spark."

Instead, begin with the problem:

"We need to process 50 million shipment events daily, join them with customer and delivery data, and make the results available within an agreed processing window."

Now the team can evaluate whether distributed processing is necessary.

The correct sequence is:

```text
BUSINESS REQUIREMENT
        |
        v
DATA REQUIREMENTS
        |
        v
TECHNICAL REQUIREMENTS
        |
        v
TECHNOLOGY EVALUATION
        |
        v
TECHNOLOGY SELECTION
        |
        v
SOLUTION DESIGN
```

---

# 4. Categories of Data Engineering Technologies

A data engineering platform commonly contains several technology categories.

| Category | Purpose | Examples |
|---|---|---|
| Programming languages | Develop processing and automation logic | Python, SQL, Scala, Java |
| Source databases | Store operational information | PostgreSQL, SQL Server, MySQL, Oracle |
| File formats | Represent data in files | CSV, JSON, Parquet, Avro |
| Storage systems | Store raw and processed data | Object storage, distributed file systems |
| Data processing | Process and transform datasets | Apache Spark, SQL engines |
| Ingestion | Collect data from sources | APIs, database connectors, Kafka Connect |
| Orchestration | Coordinate workflows | Airflow, Dagster, cloud-native workflow services |
| Streaming | Process continuous events | Apache Kafka, Apache Flink, Spark Structured Streaming |
| Warehousing | Support analytical queries | Snowflake, BigQuery, Redshift, SQL warehouses |
| Lakehouse | Combine lake storage and analytical management | Delta Lake-based platforms, Apache Iceberg-based platforms |
| Data quality | Validate data | Great Expectations, Soda, custom validation frameworks |
| Governance | Manage metadata, access and lineage | Unity Catalog, data catalogs |
| Monitoring | Track operational health | Platform monitoring, logs, metrics and alerting |
| BI and reporting | Present business insights | Power BI, Tableau, Looker |

These are examples of technologies and products, not interchangeable solutions. Their capabilities, deployment models and pricing differ.

---

# 5. Programming Languages in Data Engineering

Programming languages help data engineers interact with data, automate processing and build pipelines.

## 5.1 SQL

### Meaning

SQL stands for Structured Query Language.

It is used to communicate with relational databases and many analytical data platforms.

### Common Uses

- Retrieve data.
- Filter records.
- Join tables.
- Aggregate information.
- Create database structures.
- Update data.
- Implement business transformations.

### LogiTrack Example

A business analyst needs the number of delivered shipments per warehouse.

SQL can retrieve shipment records and aggregate them by warehouse.

### Advantages

- Designed for structured data operations.
- Widely used in databases and analytics.
- Easy to express joins and aggregations.
- Important for analytical modelling.

### Limitations

- Not a general-purpose programming language.
- Procedural and complex application logic may require additional languages.
- Distributed execution depends on the database or processing engine.

## 5.2 Python

### Meaning

Python is a general-purpose programming language commonly used for automation, data processing, integration and application development.

### Common Uses

- API integration.
- File processing.
- Data validation.
- Automation.
- Workflow support.
- Data transformation.
- Machine learning integration.

### LogiTrack Example

Python can call a delivery partner API, retrieve tracking updates, validate the response and prepare the data for ingestion.

### Advantages

- Readable syntax.
- Large ecosystem of libraries.
- Useful for automation and integration.
- Supports data engineering frameworks.

### Limitations

- Pure Python execution may not be suitable for extremely large distributed workloads.
- Memory and performance constraints must be considered.
- Dependencies and package management require attention.

## 5.3 Scala

Scala is a programming language that runs on the Java Virtual Machine and is commonly associated with Apache Spark.

It can be used for:

- Distributed data processing.
- Spark applications.
- Complex data processing logic.
- JVM-based applications.

It is not necessary to use Scala for every Spark workload. PySpark and SQL are also widely used.

## 5.4 Java

Java is a general-purpose programming language used in enterprise applications and distributed systems.

It is relevant to:

- JVM-based data platforms.
- Streaming applications.
- Enterprise integrations.
- Backend services.

## 5.5 Language Comparison

| Language | Common Data Engineering Use |
|---|---|
| SQL | Querying, joining and analytical transformations |
| Python | Automation, APIs, validation and PySpark |
| Scala | Spark and JVM-based processing |
| Java | Enterprise applications and distributed systems |

A data engineer should select languages according to the task and the platform.

---

# 6. Database Technology Selection

Different databases are designed for different workloads.

## 6.1 Relational Databases

Examples:

- Microsoft SQL Server.
- PostgreSQL.
- MySQL.
- Oracle Database.

### Purpose

Relational databases store data in structured tables and support relationships, constraints and SQL queries.

### Common Use Cases

- Transaction processing.
- Customer records.
- Orders.
- Shipment details.
- Financial transactions.
- Operational applications.

### LogiTrack Example

The operational shipment management application may store:

- Customer details.
- Shipment information.
- Warehouse records.
- Delivery partner assignments.

A relational database is suitable when the business needs structured transactional operations and consistent data management.

## 6.2 NoSQL Databases

NoSQL databases provide data models beyond traditional relational tables.

Common categories include:

- Document databases.
- Key-value databases.
- Wide-column databases.
- Graph databases.

Examples include MongoDB, Redis, Cassandra and Neo4j.

### Common Use Cases

- Flexible document structures.
- High-volume key-value access.
- Distributed workloads.
- Graph relationship traversal.

### LogiTrack Example

A document database may be useful for storing flexible delivery partner payloads when the source structure varies significantly.

However, the suitability depends on query requirements, consistency needs and data access patterns.

## 6.3 Relational vs NoSQL

| Aspect | Relational | NoSQL |
|---|---|---|
| Data structure | Tables and relationships | Document, key-value, graph or wide-column |
| Schema | Generally more structured | Varies by database |
| Query model | SQL or database-specific extensions | Database-specific query interfaces |
| Relationships | Often managed through keys and joins | Depends on the data model |
| Common use | Transactional business data | Specialized access and scale requirements |

Neither category is universally superior.

## 6.4 OLTP vs OLAP Technology

**OLTP systems** support operational transactions.

Example: Creating a shipment or updating its status.

**OLAP systems** support analytical queries.

Example: Calculating monthly delivery performance across millions of shipments.

A database optimized for frequent operational transactions may not be the best platform for complex analytical reporting.

This is why organizations often separate operational systems from analytical platforms.

---

# 7. Storage Technology Selection

Storage technology determines where data is maintained and how it is accessed.

## 7.1 File Storage

File storage represents information as files.

Examples:

- CSV.
- JSON.
- XML.
- Parquet.
- Avro.

It is common for data exchange and raw data retention.

## 7.2 Object Storage

Object storage stores data as objects within containers or buckets.

Examples:

- Amazon S3.
- Azure Data Lake Storage Gen2.
- Google Cloud Storage.

### Common Uses

- Raw data storage.
- Historical data retention.
- Data lake architecture.
- Analytical datasets.
- Backup and archival.

### Advantages

- Scalable storage.
- Supports large volumes of files.
- Separates storage from compute in many architectures.
- Supports multiple file formats.

### Limitations

- File and object access patterns differ from relational database access.
- Transactional and query capabilities depend on additional technologies.
- Small-file management and metadata organization require attention.

## 7.3 Data Warehouse

A data warehouse is designed to organize and serve data for analytical querying and reporting.

Examples:

- Snowflake.
- Google BigQuery.
- Amazon Redshift.
- Microsoft Fabric Warehouse.

### Common Uses

- Business reporting.
- Historical analysis.
- Aggregations.
- Analytical queries.
- Business intelligence.

## 7.4 Data Lake

A data lake stores data in different formats, often in its original or minimally transformed form.

It can contain:

- Structured data.
- Semi-structured data.
- Unstructured data.

It commonly uses scalable object storage.

## 7.5 Lakehouse

A lakehouse combines data lake storage flexibility with management and analytical capabilities commonly associated with data warehouses.

Examples of related technologies include:

- Delta Lake.
- Apache Iceberg.
- Apache Hudi.

The specific capabilities depend on the platform and table format.

### LogiTrack Example

LogiTrack can retain raw SQL extracts, API responses and CSV files in a lake-oriented storage layer, then organize cleaned and analytical datasets using lakehouse table technology.

## 7.6 Storage Comparison

| Aspect | Database | Data Lake | Data Warehouse | Lakehouse |
|---|---|---|---|---|
| Primary purpose | Application data management | Flexible data storage | Analytics | Flexible storage and analytics |
| Data types | Usually structured | Multiple types | Primarily analytical structured data | Multiple types |
| Typical workload | Transactional or application queries | Data retention and processing | Analytical queries | Data engineering and analytics |
| Management | Database engine | Storage plus supporting tools | Warehouse platform | Storage plus table and platform capabilities |

---

# 8. File Format Selection

File formats influence storage size, performance, compatibility and processing.

## 8.1 CSV

CSV is a text-based format representing tabular information.

Example:

```text
Shipment_ID,Status,Warehouse
SH001,Delivered,Hyderabad
SH002,In Transit,Mumbai
```

Advantages:

- Human-readable.
- Easy to exchange.
- Widely supported.

Limitations:

- No strong built-in data type system.
- Repeated column names and schema interpretation can create issues.
- Less efficient for analytical scans compared with columnar formats in many workloads.

## 8.2 JSON

JSON represents data using objects, arrays and key-value structures.

Example:

```json
{
  "shipment_id": "SH001",
  "status": "Delivered",
  "location": {
    "city": "Hyderabad",
    "country": "India"
  }
}
```

Advantages:

- Supports nested structures.
- Common in APIs.
- Flexible representation.

Limitations:

- Larger storage footprint than many binary analytical formats.
- Schema variation requires management.
- Parsing nested data may require additional processing.

## 8.3 Parquet

Parquet is a columnar storage format.

It stores data by column rather than simply storing complete rows sequentially.

Advantages:

- Efficient analytical reads.
- Compression support.
- Column pruning.
- Broad ecosystem support.

LogiTrack example:

A reporting query needs only Shipment_ID, Status and Delivery_Date from a large dataset.

A columnar format can avoid reading unrelated columns when the query engine supports column pruning.

## 8.4 Avro

Avro is a row-oriented serialization format with schema support.

It is often used in data exchange and event-oriented systems.

Advantages:

- Schema-based serialization.
- Suitable for record-oriented processing.
- Supports schema evolution mechanisms.

## 8.5 Format Comparison

| Format | Structure | Common Use |
|---|---|---|
| CSV | Text, tabular | Simple data exchange |
| JSON | Semi-structured | APIs and nested records |
| XML | Hierarchical markup | Enterprise data exchange |
| Parquet | Columnar | Analytical storage |
| Avro | Row-oriented binary | Event and record serialization |

### Important

The best format depends on:

- Source compatibility.
- Query patterns.
- Data volume.
- Schema evolution.
- Compression.
- Downstream consumers.

---

# 9. Data Ingestion Technology Selection

Ingestion technologies collect data from different sources.

## 9.1 Database Connectors

Database connectors allow pipelines to read or write database records.

Examples:

- JDBC.
- ODBC.
- Native database connectors.
- Platform-specific ingestion connectors.

### LogiTrack Example

A pipeline connects to the shipment SQL database and extracts shipment records.

Important considerations:

- Authentication.
- Network access.
- Source workload impact.
- Extraction volume.
- Incremental extraction support.
- Transaction consistency.

## 9.2 API Integration

REST APIs allow applications to exchange data over HTTP.

Python libraries and platform connectors can retrieve API data.

Important considerations:

- Authentication.
- Pagination.
- Rate limits.
- Timeout.
- Retry.
- Response format.
- API version changes.
- Incremental retrieval capabilities.

## 9.3 File Ingestion

File ingestion collects files from locations such as:

- Object storage.
- SFTP.
- Shared file systems.
- External delivery platforms.

Important considerations:

- File arrival frequency.
- File naming.
- Schema consistency.
- Duplicate file detection.
- Partial file delivery.
- File completion signals.
- Archive and retention requirements.

## 9.4 Streaming Ingestion

Streaming ingestion collects continuously arriving events.

Examples:

- Apache Kafka.
- Cloud event streaming services.
- Message brokers.
- Platform-native event ingestion capabilities.

Important considerations:

- Event throughput.
- Ordering.
- Delivery guarantees.
- Partitioning.
- Retention.
- Consumer progress.
- Replay and recovery.

---

# 10. Data Processing Technology Selection

Processing technologies transform data and execute computational workloads.

## 10.1 SQL Engines

SQL engines execute SQL queries and transformations.

They are useful for:

- Filtering.
- Joining.
- Aggregating.
- Data modelling.
- Analytical transformations.

## 10.2 Apache Spark

Apache Spark is a distributed data processing engine.

It can process large datasets across multiple computing resources.

Common uses:

- Batch data processing.
- Distributed joins.
- Aggregations.
- Data transformations.
- Streaming workloads through Structured Streaming.

### LogiTrack Example

LogiTrack needs to combine millions of shipment events with warehouse and customer information.

A distributed processing engine may be appropriate if the workload exceeds what a single-node solution can handle efficiently.

### Advantages

- Distributed processing.
- Supports multiple programming interfaces.
- Suitable for large-scale transformations.
- Integrates with several storage and table technologies.

### Limitations

- Distributed processing introduces complexity.
- Poor partitioning and inefficient joins can hurt performance.
- Compute resource consumption must be controlled.
- Small workloads may not justify its overhead.

## 10.3 Pandas

Pandas is a Python library for working with tabular data in memory.

Common uses:

- Small and medium-sized dataset analysis.
- Data exploration.
- Data cleaning.
- Prototyping.
- Validation.

It is generally not a replacement for a distributed processing engine when data exceeds available memory or requires distributed execution.

## 10.4 SQL vs Pandas vs Spark

| Aspect | SQL | Pandas | Spark |
|---|---|---|---|
| Primary interface | Declarative queries | Python DataFrame API | Distributed DataFrame and SQL APIs |
| Typical execution | Database or query engine | Single-machine memory | Distributed cluster |
| Suitable scale | Depends on engine | Limited by available resources | Large distributed workloads |
| Common use | Querying and analytics | Exploration and smaller datasets | Large-scale processing |

Choose based on workload, not popularity.

---

# 11. Orchestration Technology Selection

Orchestration tools coordinate the execution of data workflows.

Examples include:

- Apache Airflow.
- Dagster.
- Prefect.
- Cloud-native workflow services.
- Databricks Workflows.

## 11.1 Apache Airflow

Airflow is an open-source platform for authoring, scheduling and monitoring workflows.

It represents workflows as directed acyclic graphs (DAGs).

A DAG defines tasks and their dependencies.

## 11.2 Dagster

Dagster is a data orchestration platform focused on data assets, dependencies and observability.

It supports workflows that are designed around data products and assets.

## 11.3 Prefect

Prefect is a workflow orchestration platform that supports Python-based workflow development and execution management.

## 11.4 Databricks Workflows

Databricks Workflows coordinates tasks and jobs within the Databricks environment.

It can manage:

- Task dependencies.
- Schedules.
- Job execution.
- Parameters.
- Notifications.
- Monitoring.

## 11.5 Orchestration Comparison

| Tool | General Strength |
|---|---|
| Airflow | Broad workflow scheduling and dependency management |
| Dagster | Asset-oriented data orchestration |
| Prefect | Python-oriented workflow orchestration |
| Databricks Workflows | Workload orchestration within Databricks |

The right choice depends on the existing platform, workload types, integrations, operational model and cost.

---

# 12. Streaming Technology Selection

Streaming technologies are designed to handle continuously arriving events.

## 12.1 Apache Kafka

Kafka is a distributed event streaming platform.

It supports:

- Event publishing.
- Event consumption.
- Topic-based organization.
- Partitioning.
- Replication.
- Event retention.

### LogiTrack Example

Delivery partners publish shipment status updates to an event topic.

Different consumers can use those events for:

- Shipment visibility.
- Delay detection.
- Operational monitoring.
- Analytical storage.

## 12.2 Apache Flink

Flink is a distributed processing framework designed for stateful stream processing and batch workloads.

It is commonly used for complex event processing and continuous data processing.

## 12.3 Spark Structured Streaming

Spark Structured Streaming provides a structured approach to stream processing using Spark's DataFrame and SQL APIs.

It supports streaming pipelines and micro-batch execution models, with specific continuous-processing capabilities depending on the version and supported operations.

## 12.4 Comparison

| Technology | Main Role |
|---|---|
| Kafka | Event streaming and message distribution |
| Flink | Distributed stream processing |
| Spark Structured Streaming | Structured streaming and micro-batch processing |

### Important

Kafka and Spark are not direct substitutes.

Kafka commonly transports and retains events.

Spark processes data.

A solution may use both.

---

# 13. Data Quality and Governance Technologies

A reliable data platform requires quality controls and governance.

## 13.1 Data Quality Tools

Examples:

- Great Expectations.
- Soda.
- Deequ.
- Custom SQL or Python validation frameworks.

They can help validate:

- Null values.
- Duplicate records.
- Data types.
- Valid ranges.
- Referential integrity.
- Business rules.

## 13.2 Governance and Catalog Tools

Examples:

- Databricks Unity Catalog.
- Apache Atlas.
- Cloud data catalogs.
- Enterprise metadata platforms.

Common capabilities include:

- Metadata management.
- Access control.
- Data discovery.
- Lineage.
- Governance policies.

## 13.3 LogiTrack Example

The business wants to know where the Gold Delivery Performance dataset originated.

A lineage solution should help identify:

- Source SQL tables.
- Partner API data.
- Incoming CSV files.
- Transformation steps.
- Final analytical tables.

Governance also ensures that only authorized users can access restricted business information.

---

# 14. Business Intelligence and Reporting Technologies

Business intelligence technologies present data in a form that business users can understand.

Examples:

- Power BI.
- Tableau.
- Looker.

Common outputs include:

- Dashboards.
- Reports.
- KPI cards.
- Charts.
- Trend analysis.
- Drill-down analysis.

### LogiTrack Example

A delivery operations dashboard may show:

- Total shipments.
- On-time delivery percentage.
- Average delivery duration.
- Delayed shipments.
- Warehouse performance.
- Delivery partner performance.

The BI tool is the consumption layer. It should not be expected to replace the underlying data engineering architecture.

---

# 15. Cloud vs On-Premises Technology Selection

Technology can be deployed in different environments.

## 15.1 On-Premises

On-premises technology runs within infrastructure managed by the organization.

### Advantages

- Direct infrastructure control.
- Can meet certain regulatory or isolation requirements.
- Existing investments may be reused.

### Limitations

- Infrastructure maintenance.
- Hardware capacity planning.
- Upgrade responsibilities.
- Operational overhead.

## 15.2 Cloud

Cloud services are hosted by a cloud provider.

Examples:

- Microsoft Azure.
- Amazon Web Services.
- Google Cloud Platform.

### Advantages

- Managed services.
- Elastic resource options.
- Global infrastructure.
- Integration with cloud-native services.

### Limitations

- Consumption-based costs.
- Provider dependencies.
- Network and security configuration.
- Cost governance requirements.

## 15.3 Hybrid Architecture

A hybrid architecture combines on-premises and cloud infrastructure.

Example:

An organization keeps its operational database on-premises but sends selected data to a cloud analytical platform.

## 15.4 Deployment Comparison

| Aspect | On-Premises | Cloud | Hybrid |
|---|---|---|---|
| Infrastructure | Organization-managed | Provider-hosted | Both |
| Scaling | Depends on owned capacity | Flexible service options | Depends on both environments |
| Maintenance | Organization | Shared responsibility | Shared across environments |
| Cost model | Infrastructure investment and operations | Consumption and service charges | Combined |
| Integration | Internal network and connectors | Cloud services and connectivity | Cross-environment connectivity |

---

# 16. Technology Evaluation Criteria

Before selecting a tool, evaluate it against consistent criteria.

## 16.1 Functional Fit

Does the technology support the required functionality?

Example:

Can it ingest data from SQL, APIs and CSV files?

## 16.2 Performance

Can it process the expected data volume within the required time?

## 16.3 Scalability

Can it support future growth?

## 16.4 Reliability

Does it support retries, recovery, availability and fault handling?

## 16.5 Security

Does it support authentication, authorization, encryption and auditability?

## 16.6 Integration

Can it connect with the organization's existing systems?

## 16.7 Cost

Evaluate:

- Licensing.
- Compute.
- Storage.
- Data transfer.
- Support.
- Maintenance.
- Operational effort.

## 16.8 Skills and Maintainability

Can the organization operate and maintain the technology?

## 16.9 Vendor Dependency

Consider how difficult it would be to move data and workloads to another platform.

## 16.10 Compliance

Does the solution satisfy applicable data residency, retention, privacy and industry requirements?

---

# 17. Build vs Buy vs Managed Service

Technology selection includes deciding whether to build functionality, purchase a product or use a managed service.

## 17.1 Build

The organization develops and operates its own solution.

Advantages:

- Greater customization.
- Control over design.
- Ability to meet specialized requirements.

Limitations:

- Development effort.
- Maintenance responsibility.
- Operational complexity.

## 17.2 Buy

The organization purchases a commercial product.

Advantages:

- Existing functionality.
- Vendor support.
- Potentially faster adoption.

Limitations:

- Licensing costs.
- Vendor dependency.
- Product limitations.

## 17.3 Managed Service

The organization uses a cloud service where the provider manages significant parts of the infrastructure.

Advantages:

- Reduced infrastructure management.
- Faster setup.
- Provider-managed capabilities.

Limitations:

- Consumption costs.
- Service-specific restrictions.
- Less control over underlying infrastructure.

### Example

LogiTrack could:

- Build custom ingestion logic using Python.
- Use a commercial integration platform.
- Use managed cloud connectors.

The correct choice depends on requirements, cost, operational skills and maintainability.

---

# 18. Technology Selection Decision Matrix

A decision matrix helps compare candidate technologies consistently.

Suppose LogiTrack is evaluating two processing approaches for its daily shipment reporting workload.

| Criteria | SQL-Based Processing | Distributed Spark Processing |
|---|---|---|
| Small structured workload | Strong fit | May be unnecessary |
| Large-scale distributed processing | Depends on database capacity | Strong fit |
| Existing SQL skills | Often easier | SQL interface also available |
| Complex distributed transformations | Depends on platform | Strong fit |
| Operational complexity | Can be lower | Can be higher |
| Resource cost | Depends on database resources | Depends on compute configuration |

The matrix should be completed using actual workload tests, platform capabilities and cost estimates.

Do not assume Spark is always faster or SQL is always cheaper.

## 18.1 Weighted Decision Matrix

A weighted decision matrix assigns importance to each evaluation criterion.

Example:

| Criterion | Weight |
|---|---:|
| Performance | 25% |
| Cost | 20% |
| Reliability | 20% |
| Security | 15% |
| Integration | 10% |
| Maintainability | 10% |
| Total | 100% |

Each candidate technology receives a score against each criterion.

Weighted score:

**Weighted Score = Criterion Weight × Candidate Score**

The total score helps compare alternatives.

However, mandatory requirements such as security or regulatory compliance should be treated as pass/fail conditions where appropriate. A high overall score must not compensate for failing a mandatory requirement.

---

# 19. LogiTrack – Proposed Technology Stack Evaluation

The following is a conceptual technology evaluation, not a mandatory implementation choice.

| Architecture Layer | Requirement | Candidate Technology Category |
|---|---|---|
| Operational source | Store shipment transactions | Relational database |
| External integration | Retrieve partner updates | REST API integration |
| File ingestion | Read daily partner files | File ingestion service or code |
| Raw storage | Preserve original data | Object storage |
| Distributed processing | Process large datasets | Apache Spark |
| Analytical transformation | Prepare reporting datasets | SQL and Spark SQL |
| Table management | Support reliable analytical tables | Delta Lake or another suitable table format |
| Orchestration | Coordinate pipeline tasks | Workflow orchestrator |
| Streaming | Receive critical events | Event streaming platform |
| Data quality | Validate data | Validation framework |
| Governance | Manage access and lineage | Catalog and governance platform |
| Reporting | Deliver business insights | BI platform |
| Monitoring | Track execution and failures | Logs, metrics and alerting |

## 19.1 Example Evaluation Questions

Before selecting a technology, LogiTrack should answer:

### Data Volume

- How many shipment records arrive daily?
- How many tracking events are generated?
- What is the expected annual growth?

### Latency

- Can daily reports be refreshed once per day?
- How quickly must critical delay information be available?
- Is five-minute processing sufficient?

### Processing

- Are transformations simple or complex?
- Are large joins required?
- Is distributed processing necessary?

### Cost

- What is the monthly budget?
- Are managed services charged continuously?
- Can compute resources be stopped when not required?
- Can storage and processing be separated?

### Operations

- Who will maintain the platform?
- What skills does the team have?
- How will failures be monitored?
- How will workloads be recovered?

## 19.2 Important Principle

Do not select technologies only because:

- They are popular.
- They are new.
- They appear in job descriptions.
- They are used by another company.
- They provide many features.

Select technologies because they solve a defined problem with acceptable cost, risk and operational effort.

---

# 20. Common Technology Selection Mistakes

| Mistake | Why It Is a Problem |
|---|---|
| Selecting tools before understanding requirements | Creates unnecessary complexity |
| Using too many technologies | Increases maintenance effort |
| Choosing streaming without a latency requirement | Adds unnecessary cost and complexity |
| Ignoring team skills | Creates operational challenges |
| Ignoring licensing and consumption cost | Causes budget overruns |
| Choosing based only on performance | Ignores reliability, security and maintainability |
| Treating all databases as interchangeable | Creates workload mismatches |
| Assuming cloud automatically means cheaper | Cloud costs depend on usage and design |
| Ignoring integration requirements | Creates connectivity and compatibility problems |
| Ignoring vendor lock-in | Can increase migration difficulty |
| Not conducting workload testing | Makes performance assumptions unreliable |

---

# 21. Data Engineer Responsibilities

A data engineer should be able to:

1. Understand business and technical requirements.
2. Identify required technology capabilities.
3. Understand the existing platform.
4. Evaluate suitable tools.
5. Compare alternatives.
6. Understand cost and operational trade-offs.
7. Participate in architecture decisions.
8. Test candidate technologies.
9. Identify technology limitations.
10. Document selection decisions.
11. Revisit decisions when requirements change.

A data engineer does not need to be an expert in every technology.

The important skill is understanding the problem and selecting an appropriate solution.

---

# 22. Interview Preparation

## Q1. How do you select a technology for a data engineering project?

I first understand the business requirements, data volume, data velocity, latency, security, scalability and cost. Then I evaluate suitable technologies and compare their capabilities, limitations and operational requirements.

## Q2. What factors do you consider when choosing a database?

I consider workload type, data structure, transaction requirements, query patterns, scalability, consistency, security and cost.

## Q3. Why do we use a data lake?

A data lake provides flexible storage for large volumes of data in different formats, including raw and processed data.

## Q4. What is the difference between a data lake and a data warehouse?

A data lake provides flexible storage for different data types and processing needs. A data warehouse is designed primarily for structured analytical querying and reporting.

## Q5. Why would you use Spark instead of Pandas?

Spark supports distributed processing across multiple computing resources and is suitable for workloads that exceed the capabilities of a single-machine approach. Pandas is useful for smaller in-memory workloads and exploration.

## Q6. What is the difference between Kafka and Spark?

Kafka is primarily an event streaming and messaging platform. Spark is a distributed data processing engine. They can work together in one architecture.

## Q7. Why would you choose Parquet over CSV?

Parquet is a columnar format that often provides better compression and analytical query efficiency. CSV is text-based and convenient for simple data exchange.

## Q8. What is a managed service?

A managed service is a service where the provider manages significant portions of the infrastructure and operational responsibilities.

## Q9. What is vendor lock-in?

Vendor lock-in occurs when a solution becomes strongly dependent on a particular provider's technologies, services or proprietary capabilities, making migration difficult.

## Q10. What is a weighted decision matrix?

It is a structured method for comparing technology alternatives using criteria with different importance levels.

## Q11. Would you always choose the most scalable technology?

No. I would choose a solution that meets current and expected requirements without unnecessary cost or complexity.

## Q12. How would you select a processing engine for LogiTrack?

I would evaluate data volume, processing complexity, latency and existing infrastructure. SQL may be sufficient for smaller structured workloads, while Spark may be suitable for larger distributed processing requirements.

## Q13. What is the difference between a programming language and a processing engine?

A programming language provides syntax and programming capabilities. A processing engine executes workloads and manages data processing. Python is a language, while Apache Spark is a processing engine.

## Q14. What is the difference between orchestration and processing?

Processing transforms or computes data. Orchestration coordinates when and how processing tasks execute.

## Q15. Why is cost optimization part of technology selection?

Technology costs include compute, storage, data movement, licensing and operations. A technically capable solution may still be unsuitable if its total cost exceeds business value.

---

# 23. Category 12 – Completion Checklist

- [ ] Understand technology selection.
- [ ] Understand why business requirements come first.
- [ ] Understand data engineering technology categories.
- [ ] Understand SQL, Python, Scala and Java.
- [ ] Understand relational and NoSQL databases.
- [ ] Understand OLTP and OLAP workloads.
- [ ] Understand object storage.
- [ ] Understand data lakes, warehouses and lakehouses.
- [ ] Understand CSV, JSON, Parquet and Avro.
- [ ] Understand ingestion technology choices.
- [ ] Understand SQL, Pandas and Spark.
- [ ] Understand orchestration tools.
- [ ] Understand Kafka, Flink and Structured Streaming.
- [ ] Understand data quality technologies.
- [ ] Understand governance and catalogs.
- [ ] Understand BI technologies.
- [ ] Understand cloud, on-premises and hybrid deployments.
- [ ] Understand technology evaluation criteria.
- [ ] Understand build vs buy vs managed service.
- [ ] Understand weighted decision matrices.
- [ ] Review the LogiTrack technology evaluation.
- [ ] Understand common selection mistakes.
- [ ] Prepare interview explanations.

---

# 24. Category Summary

Technology selection is about choosing suitable tools to solve a defined business problem.

A complete data engineering solution may require:

1. Programming languages.
2. Databases.
3. File formats.
4. Storage platforms.
5. Ingestion technologies.
6. Processing engines.
7. Orchestration tools.
8. Streaming platforms.
9. Data quality frameworks.
10. Governance and catalog tools.
11. BI and reporting tools.
12. Monitoring systems.

The most important selection criteria are:

- Functional fit.
- Performance.
- Scalability.
- Reliability.
- Security.
- Integration.
- Cost.
- Maintainability.
- Team capability.
- Compliance.

**Remember: The best technology is not necessarily the most powerful or popular technology. It is the technology that satisfies the business requirements with acceptable cost, risk and complexity.**

---

# 25. LogiTrack Knowledge Checkpoint

LogiTrack is considering two architectures:

**Option A**

- A relational database.
- SQL-based transformations.
- Daily batch processing.
- A reporting platform.

**Option B**

- Object storage.
- Distributed Spark processing.
- A lakehouse table format.
- Streaming ingestion.
- Workflow orchestration.
- A reporting platform.

The business currently processes 50,000 shipments per day and requires daily reports. However, it also wants critical shipment delay visibility within five minutes.

Answer:

1. Would you select Option A or Option B immediately? Why or why not?
2. Which requirements justify a distributed processing engine?
3. Does the five-minute requirement automatically mean continuous streaming is necessary?
4. Could LogiTrack use a hybrid architecture with different processing paths?
5. What cost, performance and operational factors would you evaluate before making the final decision?

Explain your decision as if you were discussing the architecture with a senior data engineer.

---

## Next Category

**Category 13 – Data Governance, Security and Compliance**

We will cover data ownership, stewardship, metadata, lineage, access control, authentication, authorization, encryption, privacy, retention, auditing, regulatory considerations and governance responsibilities across the LogiTrack data platform.