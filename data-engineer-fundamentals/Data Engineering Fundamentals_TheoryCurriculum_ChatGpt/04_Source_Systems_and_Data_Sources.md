# 04 – Source Systems and Data Sources
## LogiTrack Data Engineering Fundamentals

---

## 1. Learning Objectives

By completing this category, you should understand:

- What source systems and data sources are.
- Why businesses use multiple operational systems.
- Different types of source systems.
- OLTP applications and operational databases.
- Relational and non-relational data sources.
- Files, APIs, databases, logs and event streams.
- Structured, semi-structured and unstructured data.
- Source-system ownership and responsibilities.
- Source data formats and storage types.
- Full and incremental data extraction.
- Batch and real-time data sources.
- Source-system analysis and assessment.
- Source-to-target mapping fundamentals.
- Challenges when integrating multiple source systems.

**Continuous case study:** LogiTrack – Logistics and Shipment Management Platform.

**Scope:** Theory and solution analysis only. No physical database creation, DDL, data loading or pipeline implementation.

---

# 2. What Is a Data Source?

## 2.1 Meaning

A data source is any system, application, file, service, device or location from which data can be obtained.

In simple words:

A data source is where data comes from.

### LogiTrack examples

- Customer Management System.
- Order Management System.
- Warehouse Management System.
- Transportation Management System.
- Shipment Tracking Platform.
- Payment Application.
- Delivery Partner API.
- GPS devices.
- CSV files.
- JSON files.
- Database tables.

Each source provides information about a particular business activity.

### Why does this matter?

A Data Engineer must identify where the required information exists before designing how to extract and integrate it.

**Importance: Critical.**

## 2.2 Source System vs Data Source

These terms are related but not identical.

| Concept | Meaning | LogiTrack example |
|---|---|---|
| Source System | Application or system responsible for business operations | Order Management System |
| Data Source | Specific origin from which data is obtained | Orders database table |
| Source Data | Actual information obtained | Order ID, customer ID and order date |

A source system may contain multiple data sources.

For example, the Order Management System may expose:

- Orders table.
- Order Items table.
- Customer reference data.
- Order status API.
- Application event logs.

**Importance: High.**

---

# 3. Why Businesses Have Multiple Source Systems

Organizations use different applications to manage different business functions.

These systems are often developed at different times and may use different technologies.

### LogiTrack example

| Business function | Source system | Information managed |
|---|---|---|
| Customer Management | Customer System | Customer details |
| Order Processing | OMS | Orders and order items |
| Inventory | Inventory System | Product stock |
| Warehouse | WMS | Picking and packing |
| Transportation | TMS | Carrier and transportation |
| Shipment Tracking | Tracking Platform | Shipment status and movement |
| Payments | Payment System | Payment transactions |
| Returns | Returns System | Return information |

### Why not store everything in one system?

Different systems are designed to support different business responsibilities.

For example:

- OMS manages order processing.
- WMS manages warehouse operations.
- TMS manages transportation.
- Payment systems manage financial transactions.

Each system may have different performance, security and operational requirements.

### Data Engineering challenge

Management may need one report combining information from all these systems.

A Data Engineer must integrate the relevant information while preserving its business meaning.

**Importance: Critical.**

---

# 4. Types of Source Systems

## 4.1 Operational Systems

Operational systems support day-to-day business activities.

Examples:

- Order Management System.
- Inventory Management System.
- Warehouse Management System.
- Customer Management System.
- Payment System.

These systems usually create and update business records as transactions happen.

### LogiTrack example

When a customer places an order, the OMS records the order.

When warehouse employees pick products, the WMS records picking activities.

When a shipment is dispatched, the transportation system records dispatch information.

**Importance: Critical.**

## 4.2 Transactional Systems

Transactional systems process business transactions.

Examples:

- Order placement.
- Payment processing.
- Inventory allocation.
- Shipment creation.

They commonly use databases designed to support reliable transactions.

Transactional systems are frequently OLTP systems, although the terms describe different aspects:

- Transactional system describes the business and technical purpose.
- OLTP describes an online transaction processing workload.

**Importance: High.**

## 4.3 Analytical Systems

Analytical systems support reporting, historical analysis and decision-making.

Examples:

- Data warehouse.
- Data lakehouse.
- Business intelligence platform.
- Reporting database.

These systems often receive integrated data from multiple operational sources.

### LogiTrack example

A delivery performance platform combines shipment, tracking and delivery partner information to calculate on-time delivery rates.

**Importance: High.**

## 4.4 External Systems

External systems are operated outside the organization's direct application environment.

Examples:

- Delivery partner APIs.
- Third-party mapping services.
- External weather services.
- Payment gateways.
- Customer notification providers.

### LogiTrack example

A delivery partner provides tracking updates through an API.

LogiTrack consumes those updates to understand shipment movement.

External systems may introduce additional challenges such as API limits, availability, authentication and changing data formats.

**Importance: High.**

---

# 5. Database-Based Data Sources

## 5.1 What Is a Database?

A database is an organized collection of data that can be stored, managed and accessed electronically.

Databases provide mechanisms for storing and retrieving information.

### LogiTrack example

The OMS may store information in database tables:

- Customers.
- Orders.
- Order Items.
- Products.

The shipment system may store:

- Shipments.
- Delivery Partners.
- Tracking Events.
- Delivery Attempts.

A Data Engineer may extract required information from these databases.

## 5.2 Relational Databases

A relational database organizes data into tables consisting of rows and columns.

Tables can be connected through relationships.

Examples:

- SQL Server.
- PostgreSQL.
- MySQL.
- Oracle Database.
- Azure SQL Database.

### LogiTrack example

**Orders**

| OrderID | CustomerID | OrderDate |
|---|---|---|
| 1001 | C101 | 2026-12-01 |
| 1002 | C102 | 2026-12-02 |

**Customers**

| CustomerID | CustomerName |
|---|---|
| C101 | Arun |
| C102 | Priya |

CustomerID connects the two tables.

This allows us to combine order information with customer information.

**Importance: Critical.**

## 5.3 Non-Relational Databases

Non-relational databases store data using models other than traditional relational tables.

Common models include:

- Document databases.
- Key-value databases.
- Wide-column databases.
- Graph databases.

Examples:

- MongoDB.
- Redis.
- Apache Cassandra.
- Neo4j.

### LogiTrack example

A tracking platform might store shipment events as documents containing:

- Shipment ID.
- Event type.
- Location.
- Timestamp.
- Additional event attributes.

Document databases can be useful when records have flexible or evolving structures.

### Relational vs Non-Relational Databases

| Area | Relational | Non-relational |
|---|---|---|
| Data organization | Tables | Documents, key-values, graphs or wide columns |
| Structure | Usually predefined schemas | May support flexible structures |
| Relationships | Often represented through keys and joins | Depends on database model |
| Query approach | Commonly SQL | Varies by database |
| Example | SQL Server | MongoDB |
| LogiTrack use | Orders and customers | Flexible tracking documents |

Neither model is universally better. Selection depends on workload and application requirements.

**Importance: High.**

---

# 6. File-Based Data Sources

## 6.1 What Are File-Based Sources?

File-based sources store data in files rather than exposing it only through database tables.

Businesses often exchange files with partners, applications and external organizations.

### LogiTrack examples

- Daily order CSV exports.
- Product JSON files.
- Warehouse inventory files.
- Delivery partner reports.
- Historical shipment Parquet files.

## 6.2 CSV Files

CSV stands for Comma-Separated Values.

It stores tabular data as rows of values separated by delimiters.

Example:

```csv
ShipmentID,OrderID,Status,Region
S1001,O1001,Delivered,South
S1002,O1002,InTransit,North
```

Characteristics:

- Human-readable.
- Easy to exchange.
- Commonly used for data exports.
- Does not inherently enforce database-style data types.
- May contain delimiter, encoding and formatting inconsistencies.

**Importance: Critical.**

## 6.3 JSON Files

JSON stands for JavaScript Object Notation.

It represents data using objects, arrays and key-value pairs.

Example:

```json
{
  "shipment_id": "S1001",
  "status": "Delivered",
  "location": {
    "city": "Hyderabad",
    "region": "South"
  },
  "events": [
    {
      "event_type": "Dispatched",
      "timestamp": "2026-12-18T08:30:00Z"
    },
    {
      "event_type": "Delivered",
      "timestamp": "2026-12-19T10:15:00Z"
    }
  ]
}
```

Characteristics:

- Supports nested structures.
- Supports arrays and objects.
- Commonly used in APIs.
- Useful for event and application data.
- May contain optional or evolving attributes.

**Importance: Critical.**

## 6.4 XML Files

XML stands for Extensible Markup Language.

It represents structured information using tags.

Example:

```xml
<shipment>
    <shipment_id>S1001</shipment_id>
    <status>Delivered</status>
    <region>South</region>
</shipment>
```

Characteristics:

- Uses opening and closing tags.
- Supports nested elements.
- Supports attributes.
- Common in enterprise integrations and older systems.

**Importance: Medium.**

## 6.5 Parquet Files

Parquet is a columnar storage file format designed for analytical workloads.

It stores data by column rather than storing complete rows together as in traditional row-oriented formats.

Characteristics:

- Columnar storage.
- Supports data types and schema information.
- Efficient for analytical queries.
- Supports compression and encoding.
- Common in data lakes and lakehouses.

### LogiTrack example

Historical shipment records may be stored as Parquet files to support analytical queries.

**Importance: Critical.**

## 6.6 Avro Files

Avro is a row-oriented serialization format that uses schemas to describe data.

It is often used for data exchange and event-based systems.

Characteristics:

- Schema-based.
- Supports schema evolution.
- Suitable for serialized records.
- Common in distributed data systems and event platforms.

### LogiTrack example

Shipment events may be exchanged between applications using Avro records.

**Importance: Medium.**

## 6.7 File Format Comparison

| Format | Data structure | Storage orientation | Common use |
|---|---|---|---|
| CSV | Tabular | Text rows | Simple data exchange |
| JSON | Objects and arrays | Text-based hierarchical structure | APIs and events |
| XML | Nested tags | Text-based hierarchical structure | Enterprise integration |
| Parquet | Typed columns | Columnar | Analytics |
| Avro | Schema-based records | Row-oriented | Data exchange and events |

### Important distinction

A file format describes how data is represented.

A storage system describes where data is stored.

For example:

- Parquet is a file format.
- Cloud object storage is a storage service.
- ADLS Gen2 is a storage platform.
- A Databricks Volume provides governed access to files.

**Importance: Critical.**

---

# 7. API-Based Data Sources

## 7.1 What Is an API?

API stands for Application Programming Interface.

An API allows different applications to communicate and exchange information through defined interfaces.

In simple words:

An API is a controlled way for one application to request information or services from another application.

### LogiTrack example

LogiTrack wants the latest shipment status from a delivery partner.

It sends a request to the partner's API.

The API returns a response containing shipment information.

Example response:

```json
{
  "shipment_id": "S1001",
  "status": "OutForDelivery",
  "last_updated": "2026-12-19T09:30:00Z"
}
```

## 7.2 REST APIs

REST is an architectural style commonly used for web APIs.

REST APIs commonly use HTTP methods.

| HTTP method | Common purpose | LogiTrack example |
|---|---|---|
| GET | Retrieve information | Get shipment status |
| POST | Submit or create information | Submit a delivery event |
| PUT | Replace a resource | Replace shipment details |
| PATCH | Partially update a resource | Update shipment status |
| DELETE | Delete a resource | Remove a permitted test record |

Actual API behavior depends on the API contract.

## 7.3 API Request and Response

A typical API interaction includes:

1. Client sends a request.
2. API validates the request.
3. Server processes the request.
4. Server returns a response.
5. Client interprets the response.

Common response information includes:

- Status code.
- Headers.
- Response body.
- Error information.

## 7.4 Common HTTP Status Codes

| Code | Meaning | Example |
|---|---|---|
| 200 | OK | Shipment details retrieved |
| 201 | Created | New record created |
| 400 | Bad Request | Invalid request parameters |
| 401 | Unauthorized | Missing or invalid authentication |
| 403 | Forbidden | Insufficient permission |
| 404 | Not Found | Shipment does not exist |
| 429 | Too Many Requests | API rate limit exceeded |
| 500 | Internal Server Error | Server-side failure |

## 7.5 API Authentication

APIs often require authentication to verify the identity of the caller.

Common mechanisms include:

- API keys.
- OAuth 2.0.
- Bearer tokens.
- Client certificates.

Authentication and authorization are different:

- Authentication identifies who is making the request.
- Authorization determines what that identity is allowed to access.

## 7.6 API Challenges

Data Engineers must consider:

- Rate limits.
- Pagination.
- Authentication expiry.
- Network failures.
- API availability.
- Response schema changes.
- Duplicate responses.
- Late-arriving information.
- Retry behavior.

### Importance

API integration is common in modern Data Engineering, particularly when integrating external business partners.

**Importance: Critical.**

---

# 8. Event-Based and Streaming Sources

## 8.1 What Is an Event Source?

An event source generates records when business activities occur.

### LogiTrack examples

- ShipmentDispatched.
- ShipmentLocationUpdated.
- DeliveryAttempted.
- ShipmentDelivered.

Events can be sent to messaging or streaming platforms.

## 8.2 Messaging and Streaming Platforms

Common technologies include:

- Apache Kafka.
- Azure Event Hubs.
- Amazon Kinesis.
- Google Cloud Pub/Sub.

These platforms help applications exchange events asynchronously.

### LogiTrack example

A delivery vehicle sends location updates.

The tracking application produces location events.

An event platform distributes those events to interested consumers.

A Data Engineering platform may consume the events for near-real-time analytics.

## 8.3 Event vs Message

| Concept | Meaning |
|---|---|
| Event | A record that something happened |
| Message | A unit of information communicated between systems |

An event may be transported as a message.

The concepts overlap, but an event emphasizes the business occurrence while a message emphasizes communication.

## 8.4 Streaming Source Characteristics

- Continuous or frequent data arrival.
- Event timestamps.
- Variable event volume.
- Possible duplicate events.
- Out-of-order events.
- Late-arriving events.
- Consumer processing requirements.

**Importance: High.**

---

# 9. Logs and Machine-Generated Data

## 9.1 Application Logs

Application logs record activities and events generated by software.

Examples:

- Application started.
- API request received.
- Database connection failed.
- Pipeline execution completed.
- Authentication failed.

## 9.2 Infrastructure Logs

Infrastructure logs record information about infrastructure and system operations.

Examples:

- Server resource utilization.
- Network connection failures.
- Storage errors.
- Service availability.

## 9.3 Device and Sensor Data

Devices and sensors can generate machine data.

### LogiTrack examples

- GPS coordinates.
- Vehicle temperature.
- Vehicle speed.
- Route information.
- Warehouse scanner activity.

### Why these sources matter

Machine-generated data can provide operational visibility that is not available from ordinary business transactions alone.

**Importance: Medium to High, depending on the project.**

---

# 10. Structured, Semi-Structured and Unstructured Data

## 10.1 Structured Data

Structured data follows a predefined organization, often rows and columns.

Example:

| ShipmentID | Status | Region |
|---|---|---|
| S1001 | Delivered | South |
| S1002 | InTransit | North |

Common sources:

- Relational databases.
- CSV files with defined columns.
- Structured Parquet datasets.

## 10.2 Semi-Structured Data

Semi-structured data does not always follow a fixed tabular structure but contains organizational elements such as keys, tags or nested fields.

Examples:

- JSON.
- XML.
- Many event records.
- Some application logs.

## 10.3 Unstructured Data

Unstructured data does not follow a consistent tabular or predefined record structure.

Examples:

- Delivery photographs.
- Proof-of-delivery documents.
- Audio recordings.
- Video footage.
- Free-form customer complaint text.

## 10.4 Comparison

| Area | Structured | Semi-Structured | Unstructured |
|---|---|---|---|
| Organization | Fixed tabular structure | Flexible organized structure | No consistent tabular structure |
| Schema | Usually predefined | Often flexible or embedded | May require interpretation |
| Example | SQL table | JSON document | Delivery photograph |
| Processing | SQL and structured processing | Parsing and transformation | Specialized processing |
| LogiTrack use | Shipment records | Tracking events | Delivery images |

### Important distinction

File format and data structure are not identical.

For example:

- CSV is a file format commonly used for structured data.
- JSON is a file format commonly used for semi-structured data.
- An image file commonly contains unstructured content.

**Importance: Critical.**

---

# 11. Source-System Ownership

## 11.1 What Is Source-System Ownership?

Source-system ownership identifies who is responsible for maintaining, managing and controlling a source system or its data.

### LogiTrack example

| Source system | Possible owner |
|---|---|
| Customer Management System | Customer Operations / IT |
| Order Management System | Order Operations / IT |
| Warehouse Management System | Warehouse Operations / IT |
| Transportation System | Logistics Operations / IT |
| Payment System | Finance / IT |
| Tracking Platform | Transportation Technology Team |

Actual ownership must be confirmed within the organization.

## 11.2 Why Ownership Matters

A Data Engineer may need to know:

- Who can grant access?
- Who can explain business definitions?
- Who maintains source schemas?
- Who approves data changes?
- Who resolves source-data problems?
- Who communicates system outages?

Without ownership information, source integration can become difficult.

**Importance: High.**

---

# 12. Source-System Assessment

Before integrating a source, a Data Engineer should evaluate its suitability.

## 12.1 Assessment Areas

| Assessment area | Questions |
|---|---|
| Business purpose | What business activity does the system support? |
| Ownership | Who owns and maintains it? |
| Data availability | Is the required information available? |
| Data structure | What tables, fields or formats exist? |
| Data volume | How much data is generated? |
| Data velocity | How frequently does data arrive? |
| Data quality | Are values accurate and complete? |
| Data history | How much historical information exists? |
| Access | How can the data be accessed? |
| Security | Does the data contain sensitive information? |
| Refresh | How frequently can information be extracted? |
| Reliability | How available is the source? |
| Limitations | Are there API limits or extraction restrictions? |

## 12.2 Source Data Availability

A source system may contain the information but not expose it in a usable way.

Examples:

- A required field is unavailable through the API.
- Historical records are archived.
- Database access is restricted.
- Data is only available through daily file exports.
- A partner API has strict rate limits.

These limitations must be identified before solution design.

**Importance: Critical.**

---

# 13. Data Extraction Methods

## 13.1 What Is Data Extraction?

Data extraction is the process of retrieving information from source systems so it can be processed or integrated elsewhere.

Common methods include:

- Database queries.
- File transfers.
- API requests.
- Change Data Capture.
- Event subscriptions.
- Log collection.

## 13.2 Full Extraction

Full extraction retrieves the complete selected dataset from a source.

### Example

Retrieve all shipment records from the shipment system.

Advantages:

- Simple conceptual approach.
- Can provide a complete source snapshot.
- Useful for initial loads or small datasets.

Limitations:

- May consume significant resources.
- Can be slow for large datasets.
- Repeated extraction may be unnecessary.

## 13.3 Incremental Extraction

Incremental extraction retrieves only records that are new or changed since a previous extraction point.

### Example

Retrieve shipment records updated after the last successful extraction timestamp.

Advantages:

- Reduces repeated data movement.
- Can improve efficiency.
- Suitable for ongoing data integration.

Limitations:

- Requires reliable change identification.
- Must handle late-arriving changes.
- Requires careful recovery and checkpoint management.

## 13.4 Change Data Capture (CDC)

CDC identifies changes made to source data and makes those changes available for downstream processing.

Common change types:

- Insert.
- Update.
- Delete.

### LogiTrack example

A shipment's status changes from `InTransit` to `Delivered`.

CDC can capture the update so the analytical platform can process it.

CDC implementation methods vary by database and platform.

## 13.5 Full vs Incremental vs CDC

| Area | Full Extraction | Incremental Extraction | CDC |
|---|---|---|---|
| Data retrieved | Entire selected dataset | New or changed records based on a strategy | Captured source changes |
| Change identification | Not required for each record | Requires watermark or other logic | Uses source change mechanisms |
| Typical use | Initial load or small sources | Scheduled data integration | Continuous or frequent change processing |
| Complexity | Often lower | Medium | Depends on source and implementation |
| LogiTrack example | All shipment records | Shipments updated since last run | Shipment inserts, updates and deletes |

### Important distinction

Incremental extraction is a broad approach. CDC is a method for identifying and capturing changes.

A CDC-based solution may support incremental downstream processing.

**Importance: Critical.**

---

# 14. Batch and Real-Time Data Sources

## 14.1 Batch Sources

Batch sources provide data in groups at scheduled or defined intervals.

Examples:

- Daily CSV export.
- Hourly shipment file.
- Nightly database extraction.
- Weekly partner report.

### LogiTrack example

A delivery partner sends one shipment-status file every hour.

The Data Engineer processes the file as a batch.

## 14.2 Real-Time or Streaming Sources

Streaming sources provide events continuously or with very low delay.

Examples:

- GPS location updates.
- Shipment tracking events.
- Vehicle telemetry.
- Live delivery status updates.

### LogiTrack example

A tracking platform emits shipment-location events as vehicles move.

A streaming consumer processes those events for near-real-time visibility.

## 14.3 Comparison

| Area | Batch | Streaming |
|---|---|---|
| Data arrival | Groups | Continuous event flow |
| Processing | Scheduled or triggered | Ongoing |
| Latency | Usually higher | Can be lower |
| Complexity | Often simpler | Requires event-time and state handling |
| Example | Daily shipment file | GPS location events |

Not every business needs streaming. The required latency and business value should determine the design.

**Importance: Critical.**

---

# 15. Source Data Formats and Data Types

## 15.1 Data Types

A source system may represent values using different data types.

Common categories:

| Type | Meaning | Example |
|---|---|---|
| Integer | Whole number | Quantity = 10 |
| Decimal | Numeric value with fractional precision | ShipmentCost = 125.75 |
| String | Text | ShipmentID = S1001 |
| Boolean | True or false | IsDelivered = true |
| Date | Calendar date | 2026-12-19 |
| Timestamp | Date and time | 2026-12-19 10:15:00 |
| Binary | Raw bytes | Image content |

## 15.2 Data Type Mismatch

Different source systems may represent the same business value differently.

Example:

- OMS stores OrderID as an integer.
- Shipment system stores OrderID as a string.
- Partner API returns OrderID with leading zeros.

These differences can create integration problems.

A Data Engineer must understand source data types and define appropriate standardization rules.

**Importance: Critical.**

---

# 16. Source Data Challenges

## 16.1 Inconsistent Formats

Different systems may represent the same information differently.

Example:

- `Delivered`
- `DELIVERED`
- `DEL`
- `Completed`

These values may represent the same or different business states. The business must confirm the mapping.

## 16.2 Missing Data

Example:

A delivered shipment has no actual delivery timestamp.

This may affect delivery performance calculations.

## 16.3 Duplicate Data

Example:

The same shipment record is delivered multiple times through an API.

The integration process must distinguish legitimate repeated events from duplicate records.

## 16.4 Late-Arriving Data

Example:

A delivery event occurs at 10:00 AM but reaches the analytical platform at 10:20 AM.

Event time and ingestion time are different.

## 16.5 Schema Changes

A source system adds a new field or changes an existing field.

Example:

A tracking API introduces a new `delivery_exception_code` field.

Downstream processing may need to accommodate the change.

## 16.6 Source Availability

A source system may be unavailable because of maintenance, network problems or service failures.

A data solution must account for such conditions.

**Importance: Critical.**

---

# 17. Source-to-Target Mapping Fundamentals

## 17.1 What Is Source-to-Target Mapping?

Source-to-target mapping describes how information from source systems is mapped to destination data structures.

It identifies:

- Source system.
- Source table or file.
- Source column.
- Target entity or table.
- Target column.
- Transformation logic.
- Data type.
- Business rules.

### LogiTrack example

| Source system | Source field | Target field | Mapping logic |
|---|---|---|---|
| Shipment System | shipment_id | shipment_id | Direct mapping |
| Shipment System | shipment_status | shipment_status | Standardize approved status values |
| Delivery System | delivered_at | actual_delivery_timestamp | Convert to agreed timestamp standard |
| Order System | order_id | order_id | Standardize identifier format |
| Customer System | customer_region | region | Apply approved region mapping |

This is a conceptual example. Physical target structures will be designed in later categories.

## 17.2 Direct Mapping vs Transformation Mapping

| Type | Meaning | Example |
|---|---|---|
| Direct Mapping | Source value is transferred without business transformation | shipment_id to shipment_id |
| Transformation Mapping | Source value is changed according to defined logic | Standardize status values |

Mapping must preserve business meaning.

**Importance: Critical.**

---

# 18. Source System Inventory

A source system inventory is a structured list of systems and their important characteristics.

### LogiTrack example

| Source ID | Source System | Data | Source Type | Refresh |
|---|---|---|---|---|
| SRC-001 | Customer System | Customer | Relational DB | Daily |
| SRC-002 | OMS | Orders | Relational DB | Frequent |
| SRC-003 | WMS | Warehouse activity | Relational DB | Frequent |
| SRC-004 | TMS | Shipments | Relational DB | Frequent |
| SRC-005 | Tracking Platform | Tracking events | API / Event source | Near real-time |
| SRC-006 | Payment System | Payments | API / Relational DB | Scheduled |
| SRC-007 | Partner Export | Delivery updates | CSV / JSON | Hourly |

Refresh frequencies are illustrative and must be confirmed during source assessment.

### Why an inventory matters

It provides a clear view of:

- All source systems.
- Business ownership.
- Data availability.
- Extraction options.
- Dependencies.
- Potential integration challenges.

**Importance: High.**

---

# 19. Source System Analysis Deliverables

Typical outputs from source-system analysis include:

| Deliverable | Purpose |
|---|---|
| Source System Inventory | Lists source applications |
| Source Ownership Matrix | Identifies responsible owners |
| Source Data Catalogue | Documents available datasets |
| Source Schema Documentation | Describes tables, fields and data types |
| Data Format Catalogue | Documents file and event formats |
| Data Access Assessment | Documents access methods |
| Data Volume Assessment | Estimates source data size |
| Data Freshness Assessment | Understands data availability and delay |
| Source Quality Assessment | Identifies source-data problems |
| Source-to-Target Mapping | Defines field-level mapping |
| Source Limitations Register | Documents extraction and integration constraints |

These deliverables become inputs to profiling, data requirements and solution design.

---

# 20. Common Mistakes

1. Assuming all data comes from databases.
2. Confusing a source system with a data source.
3. Ignoring external APIs and partner systems.
4. Assuming all source data is structured.
5. Ignoring source ownership.
6. Failing to assess source access restrictions.
7. Using full extraction repeatedly without considering cost and volume.
8. Confusing incremental extraction with CDC.
9. Ignoring schema changes.
10. Ignoring event-time versus ingestion-time differences.
11. Assuming a file format determines its storage location.
12. Ignoring source-system limitations.
13. Mapping columns without understanding business definitions.
14. Ignoring source-system data quality.

---

# 21. Interview Preparation

### Q1. What is a data source?

A data source is any application, database, file, API, event platform or device from which data can be retrieved.

### Q2. What is the difference between a source system and a data source?

A source system is the application that supports business operations. A data source is a specific origin of information exposed by that system, such as a table, API or file.

### Q3. What are common data source types?

Databases, files, APIs, event streams, application logs, external systems and device-generated data.

### Q4. What is the difference between structured and semi-structured data?

Structured data follows a defined tabular structure. Semi-structured data uses flexible organizational elements such as keys, tags and nested objects.

### Q5. What is Parquet?

Parquet is a columnar file format commonly used for analytical workloads because it supports efficient column-based reading and compression.

### Q6. What is an API?

An API is an interface that allows applications to communicate and exchange information through defined requests and responses.

### Q7. What is the difference between full and incremental extraction?

Full extraction retrieves the entire selected dataset. Incremental extraction retrieves only new or changed records according to a defined change-detection strategy.

### Q8. What is CDC?

Change Data Capture identifies changes such as inserts, updates and deletes in source data and makes them available for downstream processing.

### Q9. What is the difference between batch and streaming?

Batch processing handles data in groups at scheduled or triggered intervals. Streaming processing handles ongoing event flows.

### Q10. Why is source-system assessment important?

It identifies data availability, ownership, access methods, volume, freshness, quality, security and technical limitations before integration design.

### Q11. What is source-to-target mapping?

It documents how source fields are transferred or transformed into target fields, including data types and business rules.

### Q12. What is a schema change?

A schema change occurs when the structure of source data changes, such as adding, removing or modifying a field.

### Q13. Why are external data sources challenging?

They may introduce authentication, availability, rate-limit, network, schema and data-quality challenges.

---

# 22. Category Completion Checklist

- [ ] Explain data sources and source systems.
- [ ] Understand why businesses use multiple systems.
- [ ] Identify operational, transactional, analytical and external systems.
- [ ] Understand relational databases.
- [ ] Understand non-relational databases.
- [ ] Understand file-based sources.
- [ ] Explain CSV, JSON, XML, Parquet and Avro.
- [ ] Understand APIs and REST methods.
- [ ] Understand API authentication and HTTP response codes.
- [ ] Understand event-based and streaming sources.
- [ ] Understand logs and device-generated data.
- [ ] Distinguish structured, semi-structured and unstructured data.
- [ ] Understand source-system ownership.
- [ ] Perform conceptual source-system assessment.
- [ ] Understand full extraction.
- [ ] Understand incremental extraction.
- [ ] Understand CDC.
- [ ] Distinguish batch and streaming sources.
- [ ] Understand source data types.
- [ ] Identify source data challenges.
- [ ] Understand source-to-target mapping.
- [ ] Understand source-system inventory.
- [ ] Identify source-system analysis deliverables.

---

# 23. Category Summary

The central principle of this category is:

**Before moving data, a Data Engineer must understand where the data originates, how it is represented, who owns it and how it can be accessed.**

For LogiTrack, information comes from multiple operational systems, databases, APIs, files, tracking platforms and devices.

The next step is to understand the fundamentals of data itself: how it is represented, organized, stored, processed and managed.

## Next Category

**05 – Data and Database Fundamentals**

We will study data concepts, data types, records, fields, schemas, database fundamentals, relational concepts, keys, constraints, indexes, transactions, ACID properties, normalization and the foundations required before data modelling.