# 10 – Data Architecture Fundamentals

## 1. Learning Objectives

By the end of this category, you should be able to:

- Explain data architecture and why organizations need it.
- Differentiate data architecture, data modelling, and solution architecture.
- Understand operational systems, analytical systems, and data platforms.
- Understand data warehouses, data lakes, and lakehouses.
- Understand centralized, distributed, and hybrid architectures.
- Understand batch, micro-batch, and streaming architectures.
- Understand medallion architecture.
- Understand data ingestion, integration, storage, transformation, and consumption.
- Understand source-to-target data flow.
- Understand common data integration patterns.
- Understand data platform components and their responsibilities.
- Understand architecture qualities such as scalability, reliability, availability, security, and maintainability.
- Design a high-level end-to-end architecture for LogiTrack.

**Scope:** This category focuses on architecture fundamentals and logical architecture design. We will not deploy infrastructure, configure cloud resources, create databases, or implement pipelines.

---

# 2. What Is Data Architecture?

## 2.1 Simple Definition

Data architecture is the overall design of how an organization collects, moves, stores, processes, manages, protects, and consumes data.

In simple words:

**Data architecture defines how all the parts of an organization's data environment fit together.**

Imagine LogiTrack operates across several cities.

It receives information from:

- Its shipment management application.
- Customer management software.
- Warehouse management systems.
- Delivery partner APIs.
- Payment systems.
- External location services.

The business wants to combine this information and generate reports.

To achieve this, the organization must decide:

- Where does data originate?
- How will data be collected?
- How will it move between systems?
- Where will it be stored?
- How will it be transformed?
- How will data quality be maintained?
- Who can access it?
- How will reports consume it?
- How will the platform scale as the business grows?

These decisions form part of data architecture.

## 2.2 Business Analogy

Imagine constructing a large shopping mall.

Before construction, architects decide:

- Where the entrances will be.
- Where the shops will be located.
- How electricity and water will flow.
- Where emergency exits will be.
- How people will move between floors.
- How security will be managed.

They do not begin by randomly constructing individual rooms.

Similarly, a data architect plans how data systems, storage, processing, integration, security, and consumption fit together.

## 2.3 Why Do Organizations Need Data Architecture?

Without a defined architecture, organizations may experience:

1. Data scattered across disconnected systems.
2. Multiple copies of the same information.
3. Inconsistent business definitions.
4. Uncontrolled data movement.
5. Poor data quality.
6. Security and access problems.
7. Slow analytical queries.
8. Difficulty scaling as data volume grows.
9. Unclear ownership.
10. Expensive and difficult maintenance.

Data architecture provides a structured approach to these challenges.

## 2.4 Responsibilities of Data Architecture

A data architecture should define:

| Area | What it decides |
|---|---|
| Data sources | Where data originates |
| Data ingestion | How data enters the platform |
| Data integration | How different sources are combined |
| Storage | Where data is maintained |
| Processing | How data is transformed |
| Data modelling | How data is organized |
| Governance | How data is controlled |
| Security | How data is protected |
| Consumption | How users and applications access data |
| Operations | How the platform is monitored and maintained |

## 2.5 Advantages

- Provides an overall platform blueprint.
- Supports consistent data management.
- Improves integration across systems.
- Supports scalability and reliability.
- Helps control security and governance.
- Makes technology decisions more systematic.

## 2.6 Limitations and Trade-offs

- Requires business and technical planning.
- Architecture can become unnecessarily complex.
- Poor assumptions can lead to expensive redesign.
- Technology changes may require architectural changes.
- A theoretically excellent architecture may be too costly or complicated for the actual business need.

**When to use it:** When designing a new data platform, integrating multiple systems, modernizing an existing platform, or planning enterprise data capabilities.

---

# 3. Data Architecture vs Data Modelling vs Solution Architecture

These concepts are related but serve different purposes.

## 3.1 Data Architecture

Defines the overall structure of the data environment.

Example:

LogiTrack will collect data from operational databases, APIs, and files; store it in a lakehouse; process it through multiple layers; and provide curated data to reporting systems.

## 3.2 Data Modelling

Defines how data is logically organized.

Example:

- Customer.
- Shipment.
- Warehouse.
- Shipment Event.
- FactShipment.
- DimCustomer.

Data modelling defines entities, attributes, relationships, facts, and dimensions.

## 3.3 Solution Architecture

Defines how a specific business or technical problem will be solved using selected components and technologies.

Example:

For LogiTrack, the solution design may specify:

- Which source systems are connected.
- How data is ingested.
- Which storage components are used.
- Which processing engine transforms the data.
- How data quality is validated.
- How curated data is consumed.

## 3.4 Comparison

| Aspect | Data Architecture | Data Modelling | Solution Architecture |
|---|---|---|---|
| Main focus | Overall data environment | Data structure | Complete solution for a problem |
| Scope | Broad | Data structure | Specific business or technical solution |
| Main questions | How does the data platform fit together? | How should data be organized? | How will we solve this requirement? |
| Example | Lakehouse architecture | Fact and dimension design | Shipment reporting solution |
| Output | Architecture blueprint | Data model | Solution design |

**Remember:**

- Data architecture = Overall data platform structure.
- Data modelling = Organization of data.
- Solution architecture = How a particular solution is designed.

---

# 4. Understanding Operational and Analytical Systems

A data platform usually interacts with different types of systems.

## 4.1 Operational Systems

Operational systems support daily business activities.

LogiTrack examples:

- Shipment management application.
- Customer management system.
- Warehouse management system.
- Delivery partner platform.
- Payment processing system.

These systems create and update business transactions.

## 4.2 Analytical Systems

Analytical systems support reporting, analysis, and decision-making.

LogiTrack examples:

- Shipment performance reporting.
- Delivery partner scorecards.
- Warehouse efficiency dashboards.
- Monthly shipment volume reports.
- Payment analytics.

## 4.3 Why Separate Them?

Suppose LogiTrack processes thousands of shipment updates every hour.

At the same time, management wants a report analyzing shipment performance across the previous three years.

Running heavy historical analytical queries directly against the operational application database may interfere with its transaction workload.

A separate analytical environment helps isolate the workloads.

## 4.4 High-Level Flow

```text
Operational Systems
       |
       |
       v
Data Ingestion
       |
       |
       v
Central Data Platform
       |
       |
       v
Data Transformation
       |
       |
       v
Analytical Data
       |
       |
       v
Reports and Dashboards
```

This is a simplified architectural flow.

---

# 5. Data Warehouse, Data Lake, and Lakehouse

These are three important data storage and architecture concepts.

## 5.1 Data Warehouse

### Meaning

A data warehouse is a centralized analytical data environment that stores integrated, structured, and often historical data for reporting and analysis.

### LogiTrack Example

LogiTrack collects:

- Customer information.
- Shipment information.
- Warehouse information.
- Delivery partner information.
- Payment information.

It integrates these sources into an analytical warehouse.

The warehouse can support:

- Monthly shipment reports.
- Delivery success calculations.
- Warehouse performance.
- Customer analytics.
- Payment analysis.

### Characteristics

- Designed for analytical workloads.
- Often contains curated and integrated data.
- Uses data models such as star and snowflake schemas.
- Supports historical reporting.
- Provides consistent business definitions.

### Advantages

- Structured reporting environment.
- Supports enterprise analytics.
- Provides consistent analytical datasets.
- Helps manage historical information.

### Limitations

- Traditional warehouse approaches may require data transformation before loading.
- Handling large volumes of raw semi-structured data can require additional components.
- Storage and compute costs depend on the technology and workload.

## 5.2 Data Lake

### Meaning

A data lake is a storage environment designed to hold large volumes of data in different formats, including structured, semi-structured, and unstructured data.

### LogiTrack Example

LogiTrack receives:

- Shipment CSV files.
- Delivery partner JSON responses.
- Warehouse event logs.
- Parquet datasets.
- Application log files.

A data lake can store these different formats without requiring every dataset to be converted into a final analytical model before storage.

### Characteristics

- Supports multiple data formats.
- Can retain source-oriented or raw data.
- Separates storage from many processing choices.
- Supports large-scale data processing.
- Can serve multiple downstream workloads.

### Advantages

- Flexible data storage.
- Supports diverse formats.
- Useful for retaining raw data.
- Supports data science and analytics use cases.
- Can scale for large datasets.

### Limitations

- Without governance, a data lake can become difficult to manage.
- Raw data may not be ready for business reporting.
- Data quality and metadata management require attention.
- Users may struggle to find trusted datasets without proper organization.

A poorly managed data lake is sometimes called a data swamp.

## 5.3 Lakehouse

### Meaning

A lakehouse combines the flexible storage foundation of a data lake with capabilities commonly associated with data warehouses.

It aims to support multiple workloads using a shared data foundation.

### LogiTrack Example

LogiTrack stores source data in a lakehouse and organizes it into:

- Bronze: Raw or source-aligned data.
- Silver: Cleaned, standardized, validated data.
- Gold: Business-ready analytical data.

The same platform can support:

- Data engineering.
- SQL analytics.
- BI reporting.
- Machine learning workloads, where required.

### Characteristics

Depending on the implementation, a lakehouse may provide:

- Open or broadly accessible storage formats.
- Transactional table capabilities.
- Schema enforcement and evolution.
- Historical data access.
- Batch and streaming processing.
- Analytical query capabilities.
- Governance and access control.

### Advantages

- Supports diverse data formats.
- Can combine data engineering and analytics.
- Provides a common storage foundation.
- Supports multiple processing patterns.
- Reduces the need to maintain completely separate data environments in some architectures.

### Limitations

- Requires careful architecture and governance.
- Not every lakehouse implementation provides every warehouse feature.
- Performance depends on storage layout, processing, and query design.
- Technology-specific capabilities and limitations must be evaluated.

## 5.4 Comparison

| Aspect | Data Warehouse | Data Lake | Lakehouse |
|---|---|---|---|
| Main focus | Structured analytics | Flexible data storage | Lake flexibility plus analytical capabilities |
| Data formats | Primarily structured analytical data | Structured, semi-structured, unstructured | Multiple formats |
| Data preparation | Often curated before analytical use | Can store raw data | Can store raw and curated data |
| Modelling | Often dimensional or relational | Varies by use case | Multiple modelling patterns |
| Typical use | BI and reporting | Raw storage, exploration, processing | Data engineering and analytics |
| Governance | Structured governance | Requires strong organization | Requires strong governance |

## 5.5 When Should We Use Each?

Use a data warehouse when the primary requirement is governed, structured enterprise analytics.

Use a data lake when the requirement is flexible storage for diverse data formats and processing needs.

Use a lakehouse when the organization wants to combine flexible data storage with managed analytical data capabilities.

**Important:** These are architectural patterns, not mutually exclusive products. An organization may use a lake, warehouse, and lakehouse together.

---

# 6. Centralized, Distributed, and Hybrid Architecture

Data platforms can be organized in different ways.

## 6.1 Centralized Architecture

### Meaning

A centralized architecture manages data through a common central platform or environment.

LogiTrack example:

All operational systems send data into one central analytical platform.

```text
Shipment System ----\
Customer System -----\
Warehouse System -----+----> Central Data Platform
Partner API ----------/
Payment System ------/
```

### Advantages

- Centralized governance.
- Common reporting environment.
- Easier to define shared standards.
- Central control over data access.

### Limitations

- The central platform can become a bottleneck.
- Many systems depend on the central environment.
- Scaling and availability need careful planning.
- Different teams may have competing requirements.

## 6.2 Distributed Architecture

### Meaning

A distributed architecture spreads data storage and processing across multiple systems, services, or locations.

LogiTrack example:

- Regional operational systems maintain local data.
- Regional processing environments handle local workloads.
- Shared analytical datasets are integrated across regions.

### Advantages

- Supports regional or independent processing.
- Can improve scalability.
- May reduce dependence on a single processing environment.
- Supports data ownership across teams.

### Limitations

- Data integration becomes more complex.
- Governance may be harder.
- Duplicate data can develop.
- Cross-system consistency needs attention.

## 6.3 Hybrid Architecture

A hybrid architecture combines centralized and distributed approaches.

LogiTrack example:

- Regional systems continue managing operational activities.
- A central lakehouse integrates data from all regions.
- Regional teams can process permitted local datasets.
- Enterprise reports use shared curated data.

### Comparison

| Aspect | Centralized | Distributed | Hybrid |
|---|---|---|---|
| Data management | Common central platform | Multiple environments | Combination |
| Governance | Central control | Shared or federated | Central standards with distributed ownership |
| Complexity | Lower in some designs | Higher integration complexity | Depends on boundaries |
| Scalability | Depends on central platform | Can scale across components | Flexible |
| Example | One central data platform | Independent regional platforms | Regional operations plus central analytics |

---

# 7. Batch, Micro-Batch, and Streaming Architecture

Data architecture must define how frequently data moves and becomes available.

## 7.1 Batch Processing

### Meaning

Batch processing collects data over a period and processes it together.

Example:

LogiTrack receives daily shipment files from a delivery partner.

At the end of the day, the platform:

1. Reads the files.
2. Validates the records.
3. Applies transformations.
4. Updates analytical datasets.
5. Makes reports available.

### Characteristics

- Processes groups of records.
- Often scheduled.
- Suitable for periodic processing.
- Can handle large volumes efficiently.

### Advantages

- Simple scheduling.
- Suitable for historical processing.
- Easier to organize repeatable workloads.
- Often suitable when immediate results are unnecessary.

### Limitations

- Data is not available immediately.
- Failures may delay the entire batch.
- Large batches can require substantial processing resources.

### When to Use

- Daily reporting.
- Monthly financial processing.
- Historical file ingestion.
- Periodic data synchronization.

## 7.2 Micro-Batch Processing

### Meaning

Micro-batch processing divides incoming data into smaller batches processed at frequent intervals.

Example:

LogiTrack processes shipment updates every five minutes.

Instead of waiting until midnight, the platform processes smaller groups regularly.

### Advantages

- Lower latency than traditional large batches.
- Easier to manage than some continuous processing patterns.
- Useful for frequent updates.

### Limitations

- Not instantaneous.
- Processing interval affects data freshness.
- Small batches may introduce overhead.

## 7.3 Streaming Processing

### Meaning

Streaming processing handles continuously arriving data as it is received or in very small processing units.

Example:

A delivery partner sends shipment location events continuously.

LogiTrack processes the incoming events to identify:

- Shipment movement.
- Delivery delays.
- Unexpected route changes.
- Delivery completion.

### Advantages

- Low-latency processing.
- Supports event-driven applications.
- Useful for operational monitoring.
- Can provide timely business insights.

### Limitations

- More complex architecture.
- Requires careful event ordering and duplicate handling.
- Late-arriving events need a defined strategy.
- Continuous workloads require monitoring and resource management.

## 7.4 Comparison

| Aspect | Batch | Micro-Batch | Streaming |
|---|---|---|---|
| Processing | Scheduled groups | Small frequent groups | Continuous or near-continuous |
| Latency | Higher | Medium to low | Usually low |
| Complexity | Often simpler | Moderate | Often higher |
| Example | Daily CSV ingestion | Five-minute updates | Live shipment events |
| Suitable for | Periodic analytics | Frequent refresh | Time-sensitive events |

## 7.5 Choosing the Right Pattern

Do not choose streaming simply because it is modern.

Ask:

- How quickly does the business need the data?
- How frequently does the source change?
- What happens if data is delayed?
- What is the cost of lower latency?
- Can batch processing meet the requirement?
- What operational complexity can the organization support?

For LogiTrack:

- Daily finance reports may use batch.
- Frequent shipment status updates may use micro-batch.
- Critical live delivery monitoring may require streaming.

---

# 8. Data Integration Architecture

## 8.1 What Is Data Integration?

Data integration combines information from multiple sources into a unified and usable form.

LogiTrack receives:

- Customers from a customer database.
- Shipments from an operational SQL database.
- Delivery events from partner APIs.
- Warehouse movements from CSV files.
- Payments from a payment platform.

The business needs to analyze all these together.

Data integration makes that possible.

## 8.2 Common Integration Patterns

### A. Extract, Transform, Load (ETL)

ETL means:

1. Extract data from sources.
2. Transform it.
3. Load the transformed data into the target.

Example:

LogiTrack extracts shipment data, standardizes shipment status values, and loads the resulting records into an analytical warehouse.

### B. Extract, Load, Transform (ELT)

ELT means:

1. Extract data.
2. Load it into the target environment.
3. Transform it within the target environment.

Example:

LogiTrack loads source-aligned files into a lakehouse and performs transformations there.

### ETL vs ELT

| Aspect | ETL | ELT |
|---|---|---|
| Order | Extract, Transform, Load | Extract, Load, Transform |
| Transformation | Before target loading | After target loading |
| Raw data retention | Depends on design | Commonly retained |
| Processing location | External or staging processing | Target platform |
| Example | Transform then load warehouse | Load lakehouse then transform |

Neither approach is universally better.

The decision depends on platform capabilities, data governance, cost, data sensitivity, and processing requirements.

### C. Change Data Capture (CDC)

CDC captures changes made to source data.

Possible changes:

- Insert.
- Update.
- Delete.

LogiTrack example:

A shipment status changes from `In Transit` to `Delivered`.

CDC can capture the change and make it available for downstream processing without repeatedly extracting the entire shipment table.

CDC is useful when:

- Source data changes frequently.
- Incremental ingestion is required.
- Full extraction is inefficient.
- Downstream systems need change history or current updates.

### D. Full Load

A full load extracts the complete required dataset.

Example:

The first time LogiTrack integrates its customer database, it may load all existing customer records.

### E. Incremental Load

An incremental load processes only new or changed records since a previous successful load point.

Example:

Every day, LogiTrack extracts shipment records created or modified since the last successful processing point.

### F. Event-Driven Integration

An event-driven design triggers processing when an event occurs.

Example:

When a delivery partner reports that a shipment is delivered, the event can trigger downstream processing or notification.

---

# 9. Source-to-Target Data Flow

## 9.1 What Is Data Flow?

Data flow describes how data moves from its source through processing and storage to its final consumer.

For LogiTrack:

```text
Source Systems
     |
     v
Ingestion
     |
     v
Raw Storage
     |
     v
Data Validation
     |
     v
Data Transformation
     |
     v
Curated Storage
     |
     v
Business Reporting
```

## 9.2 Architecture Layers

### Source Layer

Contains the systems where data originates.

Examples:

- SQL databases.
- REST APIs.
- CSV files.
- Event streams.

### Ingestion Layer

Collects data from sources and transfers it to the data platform.

Responsibilities:

- Connectivity.
- Authentication.
- Extraction.
- Scheduling or event triggering.
- Incremental processing.
- Ingestion monitoring.

### Raw Storage Layer

Retains source data in its original or source-aligned form.

Responsibilities:

- Preserve source information.
- Support replay and reprocessing.
- Maintain ingestion metadata.
- Record source lineage.

### Processing Layer

Applies transformations and business rules.

Responsibilities:

- Data validation.
- Standardization.
- Deduplication.
- Data integration.
- Data enrichment.
- Business calculations.

### Curated Data Layer

Contains trusted, business-ready datasets.

Responsibilities:

- Consistent business definitions.
- Analytical modelling.
- Historical management.
- Data quality validation.
- Reusable datasets.

### Consumption Layer

Provides data to:

- BI dashboards.
- SQL users.
- Analysts.
- Data science workloads.
- Business applications.

## 9.3 Why Separate Layers?

Separating architecture responsibilities helps:

- Identify processing failures.
- Maintain source data.
- Apply data quality rules.
- Support reprocessing.
- Control access.
- Reuse transformed data.
- Improve maintainability.

---

# 10. Medallion Architecture

## 10.1 What Is Medallion Architecture?

Medallion architecture is a data organization pattern commonly used in lakehouse platforms.

It divides data into progressive layers:

- Bronze.
- Silver.
- Gold.

Each layer represents a different level of data refinement.

## 10.2 Bronze Layer

### Meaning

The Bronze layer stores ingested source data in a raw or source-aligned form.

LogiTrack examples:

- Raw shipment CSV data.
- Raw customer records.
- Delivery partner API responses.
- Warehouse event data.
- Payment source files.

### Responsibilities

- Ingest source data.
- Preserve source information.
- Capture ingestion metadata.
- Maintain source traceability.
- Support reprocessing.

### Why is it needed?

Suppose a business rule changes.

If source data is retained, the platform may be able to reprocess the original data using the updated rule.

### Common mistake

Treating Bronze as a fully cleaned and business-ready layer.

Bronze should generally preserve source information and ingestion context.

## 10.3 Silver Layer

### Meaning

The Silver layer contains cleaned, standardized, validated, and integrated data.

LogiTrack examples:

- Standardized shipment statuses.
- Deduplicated customer records.
- Validated shipment timestamps.
- Integrated delivery partner events.
- Consistent warehouse identifiers.

### Responsibilities

- Apply data quality rules.
- Standardize formats.
- Resolve duplicates.
- Normalize inconsistent values where appropriate.
- Integrate source datasets.
- Maintain reliable detailed data.

### Why is it needed?

Different systems may represent the same shipment status differently.

For example:

- `DELIVERED`
- `Delivered`
- `DLV`

Silver can standardize these according to approved business rules.

## 10.4 Gold Layer

### Meaning

The Gold layer contains curated data designed for business consumption and analytical use.

LogiTrack examples:

- Shipment performance datasets.
- Delivery partner scorecards.
- Warehouse performance metrics.
- Customer shipment summaries.
- Monthly delivery success metrics.

### Responsibilities

- Apply business logic.
- Create analytical models.
- Calculate approved KPIs.
- Prepare reporting datasets.
- Provide reusable business views.

## 10.5 Comparison

| Aspect | Bronze | Silver | Gold |
|---|---|---|---|
| Purpose | Source retention | Trusted detailed data | Business-ready data |
| Data condition | Raw or source-aligned | Cleaned and standardized | Curated |
| Transformation | Limited | Technical and quality transformations | Business and analytical transformations |
| Main users | Data engineers | Data engineers and analysts | Analysts and business users |
| Example | Raw shipment data | Validated shipment data | Delivery performance report dataset |

## 10.6 Medallion Data Flow

```text
SQL Database
REST API
CSV Files
Event Sources
     |
     v
  BRONZE
Raw / Source-Aligned Data
     |
     v
  SILVER
Cleaned / Standardized / Integrated
     |
     v
   GOLD
Business-Ready / Analytical
     |
     v
Reports / Dashboards / Analytics
```

## 10.7 Important Considerations

Medallion architecture is a pattern, not a mandatory rule that every organization must follow identically.

Some organizations use additional layers, such as:

- Landing.
- Staging.
- Refined.
- Serving.

The names are less important than clearly defining the responsibilities and quality expectations of each layer.

Also, not every dataset needs to pass through every layer in exactly the same way.

---

# 11. Data Platform Components

A data architecture is built from components with different responsibilities.

## 11.1 Source Systems

Generate business data.

Examples:

- Operational databases.
- Applications.
- APIs.
- Files.
- Event systems.

## 11.2 Ingestion Components

Move data into the platform.

Examples of capabilities:

- Database extraction.
- File ingestion.
- API ingestion.
- Event ingestion.
- CDC.
- Scheduling.

## 11.3 Storage Components

Maintain raw and processed data.

Examples:

- Object storage.
- Relational databases.
- Warehouse storage.
- Lakehouse storage.

## 11.4 Processing Components

Transform data.

Examples:

- SQL processing.
- Distributed processing engines.
- Data transformation frameworks.
- Stream processing engines.

## 11.5 Orchestration Components

Coordinate and manage processing activities.

Responsibilities:

- Schedule workflows.
- Control dependencies.
- Trigger processing.
- Handle retries.
- Monitor execution.
- Manage failure notifications.

Orchestration is not the same as transformation.

An orchestration component controls when and in what order work happens. A processing engine performs the actual data transformations.

## 11.6 Metadata and Catalog Components

Maintain information about data assets.

Examples:

- Dataset names.
- Schema definitions.
- Data ownership.
- Lineage.
- Descriptions.
- Access policies.

## 11.7 Governance and Security Components

Control how data is accessed, protected, and managed.

Examples:

- Identity and access management.
- Role-based access.
- Data classification.
- Encryption.
- Auditing.
- Data retention.

## 11.8 Consumption Components

Make data available to users and systems.

Examples:

- BI tools.
- SQL interfaces.
- Data APIs.
- Reporting applications.
- Data science tools.

## 11.9 Monitoring and Observability Components

Help operators understand platform health.

Examples:

- Pipeline success and failure.
- Processing duration.
- Data freshness.
- Data volume changes.
- Data quality failures.
- Resource utilization.

---

# 12. Data Architecture Qualities

A good architecture is not judged only by whether data can move from one system to another.

It must also satisfy important quality requirements.

These are often called non-functional requirements or quality attributes.

## 12.1 Scalability

Scalability is the ability to handle increasing data volume, users, or workloads.

LogiTrack example:

The platform initially handles 10,000 shipments per day but later needs to handle 1 million shipments per day.

The architecture should be capable of supporting growth.

## 12.2 Reliability

Reliability is the ability of the platform to perform its required functions consistently.

LogiTrack example:

Daily shipment ingestion should not silently lose records.

## 12.3 Availability

Availability describes whether the platform or service is accessible when required.

A reporting platform may have an agreed availability target.

## 12.4 Performance

Performance concerns how quickly the system processes data and responds to queries.

LogiTrack example:

Management expects the monthly delivery performance report to load within an agreed time.

## 12.5 Maintainability

Maintainability describes how easily the platform can be understood, fixed, and changed.

Examples:

- Modular pipelines.
- Reusable transformations.
- Consistent naming.
- Clear documentation.
- Version control.

## 12.6 Security

Security protects data from unauthorized access or modification.

Examples:

- Authentication.
- Authorization.
- Encryption.
- Secret management.
- Auditing.
- Network security.

## 12.7 Data Quality

Data quality ensures that data is fit for its intended purpose.

Examples:

- Valid shipment identifiers.
- Accurate timestamps.
- Consistent shipment status.
- No unintended duplicate events.

## 12.8 Interoperability

Interoperability is the ability of different systems to exchange and use information effectively.

LogiTrack example:

The platform integrates SQL records, JSON API responses, and CSV files.

## 12.9 Cost Efficiency

The architecture should meet business requirements within an acceptable budget.

Examples:

- Selecting appropriate processing frequency.
- Avoiding unnecessary continuous workloads.
- Retaining data according to business requirements.
- Matching compute capacity to workload needs.

## 12.10 Quality Attribute Comparison

| Quality | Main question |
|---|---|
| Scalability | Can it handle growth? |
| Reliability | Does it work consistently? |
| Availability | Is it accessible when needed? |
| Performance | Is it fast enough? |
| Maintainability | Can it be changed and supported easily? |
| Security | Is data protected? |
| Data quality | Is the data fit for use? |
| Interoperability | Can systems work together? |
| Cost efficiency | Is the solution economically sustainable? |

---

# 13. Data Architecture Patterns and Design Decisions

Architecture is not simply selecting technologies. It involves making decisions based on requirements.

## 13.1 Batch vs Streaming Decision

Business requirement:

Management needs daily shipment reports.

A batch architecture may be sufficient.

Business requirement:

The operations team needs near-real-time alerts when critical shipments are delayed.

Streaming or micro-batch processing may be required.

## 13.2 Data Lake vs Warehouse vs Lakehouse Decision

Business requirement:

Store diverse raw source data for future processing.

A data lake or lakehouse may be suitable.

Business requirement:

Provide structured enterprise reporting with governed dimensions and measures.

A data warehouse or lakehouse serving layer may be suitable.

## 13.3 Centralized vs Distributed Decision

Business requirement:

The organization needs common enterprise reporting across all regions.

A centralized analytical platform may be appropriate.

Business requirement:

Regional operations require independent processing and data residency controls.

A distributed or hybrid architecture may be necessary.

## 13.4 ETL vs ELT Decision

Business requirement:

Data must be transformed before entering a controlled target.

ETL may be suitable.

Business requirement:

The platform should retain raw data and transform it within the lakehouse.

ELT may be suitable.

## 13.5 Decision-Making Principle

For every architecture decision, document:

1. Business requirement.
2. Technical requirement.
3. Available options.
4. Advantages and disadvantages.
5. Cost and operational impact.
6. Security and governance impact.
7. Selected approach.
8. Reason for the decision.

Do not select a technology simply because it is popular.

---

# 14. End-to-End LogiTrack Data Architecture

Now we will combine the concepts into one business scenario.

## 14.1 Business Scenario

LogiTrack is expanding its logistics operations.

It needs a centralized analytical platform that can integrate:

- Customer information.
- Shipment information.
- Warehouse information.
- Delivery partner updates.
- Payment information.
- Shipment tracking events.

The business requires:

- Daily operational reporting.
- Delivery partner performance analytics.
- Historical shipment trends.
- Warehouse efficiency metrics.
- Near-real-time visibility for selected shipment events.

## 14.2 Source Systems

| Source | Data | Format |
|---|---|---|
| Shipment Management System | Shipment records | SQL database |
| Customer Management System | Customer records | SQL database |
| Warehouse Management System | Warehouse movements | Database and files |
| Delivery Partner Platform | Shipment status events | REST API / JSON |
| Payment System | Payment transactions | API / database |
| External Location Service | Location reference information | API |

## 14.3 Proposed Architecture

```text
                 LOGITRACK SOURCE SYSTEMS
 ┌────────────────────────────────────────────────┐
 │ Shipment DB | Customer DB | Warehouse System  │
 │ Delivery Partner API | Payment System         │
 │ Location Service                              │
 └────────────────────────────────────────────────┘
                         |
                         v
                 DATA INGESTION LAYER
 ┌────────────────────────────────────────────────┐
 │ Full Load | Incremental Load | CDC             │
 │ API Extraction | File Ingestion | Event Intake │
 └────────────────────────────────────────────────┘
                         |
                         v
                 BRONZE DATA LAYER
 ┌────────────────────────────────────────────────┐
 │ Raw Shipment | Raw Customer | Raw Warehouse   │
 │ Raw Delivery Events | Raw Payments            │
 └────────────────────────────────────────────────┘
                         |
                         v
                 SILVER DATA LAYER
 ┌────────────────────────────────────────────────┐
 │ Validated Shipments                            │
 │ Standardized Customers                         │
 │ Cleaned Warehouse Records                      │
 │ Integrated Shipment Events                     │
 │ Validated Payments                             │
 └────────────────────────────────────────────────┘
                         |
                         v
                  GOLD DATA LAYER
 ┌────────────────────────────────────────────────┐
 │ FactShipment | FactShipmentEvent               │
 │ FactPayment | FactShipmentDailySnapshot        │
 │ DimCustomer | DimDate | DimWarehouse           │
 │ DimDeliveryPartner | DimLocation               │
 └────────────────────────────────────────────────┘
                         |
                         v
                 CONSUMPTION LAYER
 ┌────────────────────────────────────────────────┐
 │ Shipment Dashboard                             │
 │ Delivery Partner Scorecard                     │
 │ Warehouse Performance Report                   │
 │ Customer Shipment Analytics                    │
 │ Payment Analytics                              │
 └────────────────────────────────────────────────┘
```

This is a logical architecture diagram. It does not prescribe a specific cloud service or deployment configuration.

## 14.4 Processing Responsibilities by Layer

| Layer | Responsibility | LogiTrack example |
|---|---|---|
| Source | Generate business data | Shipment database |
| Ingestion | Collect source information | Extract shipment records |
| Bronze | Preserve source data | Raw shipment records |
| Silver | Clean and integrate data | Standardize statuses |
| Gold | Prepare analytical data | Delivery performance facts |
| Consumption | Present business insights | Partner scorecard |

## 14.5 Batch and Streaming Together

LogiTrack does not necessarily need to use one processing pattern for all data.

Example:

| Requirement | Proposed processing pattern |
|---|---|
| Daily customer master refresh | Batch |
| Daily payment reconciliation | Batch |
| Frequent shipment updates | Micro-batch |
| Critical live tracking events | Streaming |
| Monthly performance reporting | Batch analytical refresh |

This is a hybrid data processing architecture.

## 14.6 Governance Across the Architecture

Governance should not be limited to the Gold layer.

It should cover:

- Source ownership.
- Data classification.
- Access permissions.
- Data quality.
- Metadata.
- Lineage.
- Retention.
- Auditability.
- Security.

For example, customer contact details may need stricter access controls than aggregated shipment performance metrics.

## 14.7 Monitoring Across the Architecture

The platform should monitor:

- Source connectivity.
- Ingestion success.
- Record counts.
- Data freshness.
- Transformation failures.
- Data quality results.
- Gold dataset availability.
- Reporting freshness.

A pipeline can complete successfully while producing incorrect data. Therefore, operational monitoring and data quality monitoring are both necessary.

---

# 15. Architecture Documentation

A professional architecture should be documented clearly.

## 15.1 Architecture Overview

Explains:

- Business problem.
- Scope.
- Main architectural components.
- Major data flows.
- Important design principles.

## 15.2 Source Inventory

Documents:

- Source system.
- Business owner.
- Data entities.
- Data format.
- Data volume.
- Refresh frequency.
- Access method.
- Data sensitivity.

## 15.3 Data Flow Diagram

Shows:

- Source systems.
- Ingestion components.
- Storage layers.
- Processing components.
- Data consumers.

## 15.4 Technology Decisions

Documents:

- Selected technologies.
- Alternatives considered.
- Selection reasons.
- Limitations.
- Cost considerations.

## 15.5 Security and Governance Design

Documents:

- Access control.
- Data classification.
- Encryption requirements.
- Retention requirements.
- Auditing.
- Ownership.

## 15.6 Operational Design

Documents:

- Scheduling.
- Monitoring.
- Retry strategy.
- Failure handling.
- Recovery.
- Support responsibilities.

## 15.7 Architecture Decision Records

An Architecture Decision Record (ADR) captures an important architectural decision.

Example:

**Decision:** Retain raw source data in Bronze before applying business transformations.

**Reason:** This supports traceability, reprocessing, and investigation of source-data issues.

**Trade-off:** Additional storage and retention management are required.

---

# 16. Common Data Architecture Mistakes

1. **Starting with technology rather than business requirements.**  
   Understand the business problem before selecting services.

2. **Treating data architecture as only storage design.**  
   Architecture includes ingestion, processing, governance, security, and consumption.

3. **Choosing streaming for every workload.**  
   Use streaming when the business needs lower latency.

4. **Confusing orchestration with transformation.**  
   Orchestration coordinates processing; transformation changes data.

5. **Ignoring data governance.**  
   A platform without ownership, access controls, and metadata becomes difficult to trust.

6. **Not planning for historical data.**  
   Historical reporting needs retention and change-management decisions.

7. **Ignoring data quality.**  
   Successful ingestion does not guarantee accurate data.

8. **Creating too many unnecessary layers.**  
   Every layer should have a clear responsibility.

9. **Ignoring operational monitoring.**  
   Pipelines need observability and recovery planning.

10. **Ignoring cost.**  
    Architecture should meet the business requirement within an acceptable budget.

11. **Ignoring security at the beginning.**  
    Security should be part of the architecture, not an afterthought.

12. **Overengineering.**  
    A small business requirement does not always need a complex enterprise architecture.

13. **Not documenting decisions.**  
    Teams need to understand why the architecture was designed in a particular way.

14. **Assuming the same architecture fits every workload.**  
    Reporting, event processing, machine learning, and operational applications can have different requirements.

---

# 17. Data Engineer Responsibilities in Data Architecture

Data engineers are important contributors to architecture design and implementation.

Their responsibilities may include:

- Understanding source systems.
- Reviewing ingestion patterns.
- Designing data movement.
- Understanding storage requirements.
- Contributing to Bronze, Silver, and Gold architecture.
- Selecting suitable batch or streaming patterns.
- Understanding data formats.
- Supporting data modelling.
- Designing incremental ingestion.
- Implementing data quality checks.
- Supporting governance and security.
- Monitoring pipelines and datasets.
- Considering scalability and performance.
- Estimating processing and storage costs.
- Documenting technical decisions.

A data engineer should understand the overall architecture even when a data architect owns the enterprise-level design.

---

# 18. Interview Preparation

## Q1. What is data architecture?

Data architecture defines how an organization collects, integrates, stores, processes, manages, protects, and consumes data.

## Q2. What is the difference between data architecture and data modelling?

Data architecture defines the overall data environment. Data modelling defines how the data itself is structured through entities, attributes, relationships, facts, and dimensions.

## Q3. What is the difference between a data lake and a data warehouse?

A data lake supports flexible storage of different data formats, often including raw data. A data warehouse provides an analytical environment with integrated and structured data for reporting.

## Q4. What is a lakehouse?

A lakehouse combines flexible lake-style storage with analytical capabilities commonly associated with warehouses.

## Q5. What is the difference between OLTP and OLAP?

OLTP handles daily transactions, while OLAP handles analytical queries and reporting.

## Q6. What is batch processing?

Batch processing collects data and processes it in groups, usually according to a schedule or trigger.

## Q7. What is streaming?

Streaming processes continuously arriving events or data with low latency.

## Q8. What is ETL?

ETL means Extract, Transform, Load. Data is transformed before being loaded into the target.

## Q9. What is ELT?

ELT means Extract, Load, Transform. Data is loaded into the target first and transformed within the target environment.

## Q10. What is CDC?

Change Data Capture identifies changes such as inserts, updates, and deletes in source data so downstream systems can process changes incrementally.

## Q11. What is medallion architecture?

It is a data organization pattern with Bronze, Silver, and Gold layers.

- Bronze: Raw or source-aligned data.
- Silver: Cleaned and standardized data.
- Gold: Business-ready analytical data.

## Q12. What is the difference between orchestration and transformation?

Orchestration manages workflow execution, dependencies, and scheduling. Transformation changes the structure or values of data.

## Q13. What are the key components of a data platform?

Common components include source systems, ingestion, storage, processing, orchestration, metadata, governance, monitoring, and consumption.

## Q14. What is scalability?

Scalability is the ability of a platform to handle increasing data volume, users, or workloads.

## Q15. How would you design a data architecture for LogiTrack?

I would first understand the business and data requirements. Then I would identify source systems, ingestion patterns, storage requirements, processing layers, analytical models, governance, security, monitoring, and reporting needs. I would evaluate batch, micro-batch, or streaming based on data freshness requirements and document the architecture and design trade-offs.

## Q16. Would you always choose streaming over batch?

No. I would choose based on business latency requirements, source capabilities, cost, and operational complexity. Daily reports may only require batch processing, while critical live shipment tracking may require streaming.

## Q17. Why do we need Bronze, Silver, and Gold?

They separate source retention, data quality and integration, and business-ready analytical data. This improves traceability, maintainability, and reuse.

## Q18. What happens if ingestion succeeds but transformation fails?

The platform should capture the failure, retain sufficient source data for recovery, monitor the workflow, and support safe retry or reprocessing. It should not incorrectly publish incomplete or invalid curated data.

---

# 19. Practical Knowledge Checklist

Before moving to Category 11, confirm that you can explain:

- [ ] What data architecture means.
- [ ] Why organizations need data architecture.
- [ ] Data architecture vs data modelling vs solution architecture.
- [ ] Operational systems vs analytical systems.
- [ ] OLTP vs OLAP.
- [ ] Data warehouse.
- [ ] Data lake.
- [ ] Lakehouse.
- [ ] Centralized architecture.
- [ ] Distributed architecture.
- [ ] Hybrid architecture.
- [ ] Batch processing.
- [ ] Micro-batch processing.
- [ ] Streaming processing.
- [ ] ETL vs ELT.
- [ ] Full load vs incremental load.
- [ ] CDC.
- [ ] Event-driven integration.
- [ ] Source-to-target data flow.
- [ ] Ingestion, raw storage, processing, curated data, and consumption.
- [ ] Medallion architecture.
- [ ] Bronze, Silver, and Gold responsibilities.
- [ ] Data platform components.
- [ ] Scalability, reliability, availability, and performance.
- [ ] Security, governance, and monitoring.
- [ ] Architecture documentation.
- [ ] Architecture decision records.
- [ ] How to design LogiTrack's end-to-end data architecture.

---

# 20. Category Summary

Data architecture provides the blueprint for an organization's complete data environment.

The most important concepts are:

| Concept | Remember |
|---|---|
| Data architecture | Overall structure of the data environment |
| Data modelling | Organization of data |
| Solution architecture | Design of a specific solution |
| OLTP | Operational transaction processing |
| OLAP | Analytical processing |
| Data warehouse | Structured analytical environment |
| Data lake | Flexible storage for diverse data |
| Lakehouse | Lake-style storage with analytical capabilities |
| Batch | Process data in scheduled groups |
| Micro-batch | Process small frequent batches |
| Streaming | Process continuously arriving data |
| ETL | Transform before loading |
| ELT | Load before transforming |
| CDC | Capture source changes |
| Bronze | Raw or source-aligned data |
| Silver | Cleaned and integrated data |
| Gold | Business-ready data |
| Orchestration | Coordinate workflows |
| Governance | Control data management and usage |
| Observability | Understand platform and data health |

**LogiTrack takeaway:** A complete data solution is more than a pipeline. It includes source systems, ingestion, storage, transformation, modelling, governance, security, monitoring, and business consumption. Data architecture explains how all these parts work together.

---

# 21. Next Category

**Category 11 – Data Solution Design Fundamentals**

In the next category, we will move from understanding the overall architecture to designing a complete solution for a specific business requirement.

Topics will include:

- What solution design means.
- Business requirements to technical design.
- Functional and non-functional requirements.
- Solution design documents.
- High-level design (HLD).
- Low-level design (LLD).
- Component-level design.
- Source-to-target design.
- Pipeline design.
- Error handling and recovery.
- Data quality design.
- Security design.
- Logging and monitoring design.
- Deployment and operational considerations.
- LogiTrack end-to-end solution design.

**The distinction to remember:**

- Category 08: Model business data.
- Category 09: Model analytical data.
- Category 10: Design the overall data architecture.
- Category 11: Design a specific end-to-end data solution.