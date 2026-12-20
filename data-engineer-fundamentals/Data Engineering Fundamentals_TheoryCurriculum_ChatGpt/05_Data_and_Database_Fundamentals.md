# Category 05 – Data and Database Fundamentals

## 1. Purpose of This Category

Before designing a data engineering solution, a Data Engineer must understand what data is, how it is represented, how databases organize it, and how applications store and retrieve it.

In the LogiTrack case study, shipment information may come from operational databases, delivery partner APIs, CSV files and tracking systems. To combine and process this information correctly, we first need to understand the fundamentals of data and database systems.

By the end of this category, you should be able to:

- Explain fundamental data concepts.
- Understand how data is represented and organized.
- Understand databases and database management systems.
- Explain relational database structures.
- Understand keys, constraints, indexes and views.
- Understand SQL and database transactions.
- Explain ACID properties and transaction isolation.
- Understand normalization and denormalization.
- Compare OLTP and OLAP systems.
- Compare relational and non-relational databases.
- Explain how database fundamentals support data engineering.

---

# 2. What Is Data?

## 2.1 Definition

Data is a collection of raw facts, values, observations or measurements that can be stored, processed and analyzed.

Examples:

- Shipment ID: SHP1001
- Customer name: Ravi
- Shipment status: In Transit
- Delivery date: 2026-12-19
- Package weight: 5.5 kg
- Delivery location: Hyderabad

Each value represents a piece of information about something in the real world.

## 2.2 Data vs Information vs Knowledge

These terms are related but have different meanings.

| Term | Meaning | LogiTrack example |
|---|---|---|
| Data | Raw facts | Shipment status = Delayed |
| Information | Processed or organized data with meaning | 120 shipments are delayed today |
| Knowledge | Understanding derived from information | A particular delivery region frequently experiences delays |
| Insight | An actionable understanding | Add delivery capacity in that region during peak periods |

### Why does this matter?

A Data Engineer primarily builds systems that collect, organize, transform and deliver data so that business users can generate information, knowledge and insights.

**Important distinction:** Data Engineers build reliable data foundations. Business analysts and data analysts often use those foundations to investigate business performance and generate insights.

---

# 3. Fundamental Data Elements

## 3.1 Data Element

A data element is an individual piece of data that represents a specific business fact or property.

Examples:

- Shipment ID
- Customer ID
- Shipment date
- Delivery status
- Package weight

A data element should have a clear meaning and an appropriate data type.

## 3.2 Field and Column

A column represents a particular attribute in a tabular dataset.

Example:

| Shipment_ID | Customer_ID | Status | Weight |
|---|---|---|---:|
| SHP1001 | CUST101 | Delivered | 5.5 |
| SHP1002 | CUST102 | In Transit | 8.0 |

Here:

- `Shipment_ID` is a column.
- `Customer_ID` is a column.
- `Status` is a column.
- `Weight` is a column.

A field can also refer to an individual named data element in a record, form or file.

## 3.3 Record and Row

A record represents one instance of an entity.

A row in a table typically represents one record.

Example:

| Shipment_ID | Customer_ID | Status |
|---|---|---|
| SHP1001 | CUST101 | Delivered |

This row represents one shipment record.

## 3.4 Dataset

A dataset is an organized collection of related data.

Examples:

- Customer dataset
- Shipment dataset
- Delivery event dataset
- Payment dataset
- Warehouse dataset

A dataset may be stored as a database table, CSV file, JSON file, Parquet file or another format.

## 3.5 Entity, Attribute and Relationship

These are foundational database concepts.

**Entity:** A real-world object or concept about which we store data.

Examples:
- Customer
- Shipment
- Warehouse
- Delivery Partner
- Vehicle

**Attribute:** A property describing an entity.

For a Shipment entity:

- Shipment ID
- Shipment date
- Weight
- Status
- Destination

**Relationship:** An association between entities.

For example:

- One customer can create many shipments.
- One delivery partner can handle many shipments.
- One warehouse can process many shipments.

These concepts become important when we study data modelling in a later category.

---

# 4. Data Types

## 4.1 What Is a Data Type?

A data type defines the kind of value that a data element can store.

It helps a database or processing engine understand how to interpret and process a value.

For example:

- Shipment ID: String
- Shipment date: Date
- Package weight: Decimal
- Delivery count: Integer
- Is delivered: Boolean

## 4.2 Common Data Types

| Data type | Meaning | Example |
|---|---|---|
| Integer | Whole numbers | 100 |
| Big Integer | Large whole numbers | 9876543210 |
| Decimal | Numbers with decimal precision | 125.75 |
| Float / Double | Approximate decimal values | 25.678 |
| String / VARCHAR | Text | Hyderabad |
| CHAR | Fixed-length text | IN |
| DATE | Calendar date | 2026-12-19 |
| TIME | Time of day | 10:30:00 |
| TIMESTAMP | Date and time | 2026-12-19 10:30:00 |
| BOOLEAN | True or false | TRUE |
| BINARY | Binary data | File bytes |
| JSON | Semi-structured data representation | Shipment event payload |

## 4.3 Why Are Data Types Important?

Incorrect data types can create problems in data processing.

Consider:

| Shipment_ID | Weight |
|---|---|
| SHP1001 | 5.5 |
| SHP1002 | 8.0 |
| SHP1003 | Unknown |

If `Weight` is stored as text, calculating average weight becomes more difficult.

If `Weight` is stored as a numeric type, numerical calculations are easier. However, the value `Unknown` must be handled appropriately because it is not a valid numeric weight.

A Data Engineer must understand:

- Source data types.
- Target data types.
- Type conversion.
- Precision and scale.
- Null values.
- Invalid values.
- Date and timestamp formats.

## 4.4 Decimal vs Float

| Decimal | Float / Double |
|---|---|
| Exact decimal representation within its defined precision and scale | Approximate floating-point representation |
| Useful for financial values | Useful for scientific and approximate calculations |
| Suitable for currency and precise quantities | Suitable for measurements where approximation is acceptable |

**LogiTrack example:** Shipment charges should generally use an appropriate decimal type rather than an approximate floating-point type.

---

# 5. What Is a Database?

## 5.1 Definition

A database is an organized collection of data stored electronically so that applications and users can create, read, update and manage it.

Examples of information stored in a LogiTrack database:

- Customers
- Shipments
- Delivery partners
- Warehouse locations
- Shipment tracking events
- Delivery payments

A database provides a structured way to manage related information.

## 5.2 Why Do We Need Databases?

Imagine LogiTrack stores every shipment in separate spreadsheets maintained by different employees.

Problems could include:

- Duplicate records.
- Inconsistent customer information.
- Difficult searching.
- Multiple versions of the same data.
- Poor control over concurrent updates.
- Difficulty enforcing data relationships.
- Challenges with security and access management.

A database helps manage these problems through structured storage, querying, constraints, transactions and access controls.

## 5.3 What Is a DBMS?

DBMS stands for Database Management System.

It is software used to create, store, retrieve, update and manage databases.

Examples:

- Microsoft SQL Server
- PostgreSQL
- MySQL
- Oracle Database
- SQLite

A DBMS provides capabilities such as:

- Data storage and retrieval.
- Query execution.
- Transaction management.
- Concurrency control.
- Security and permissions.
- Backup and recovery.
- Integrity enforcement.

### Database vs DBMS

| Database | DBMS |
|---|---|
| Collection of organized data | Software that manages the data |
| Contains stored information | Provides mechanisms to access and manage information |
| Example: LogiTrack operational database | Example: SQL Server |

A useful analogy:

- Database = A library containing books.
- DBMS = The library management system that organizes, tracks and retrieves those books.

---

# 6. Types of Database Systems

Databases can be classified in different ways based on their data model and usage.

## 6.1 Relational Database

A relational database organizes data into tables containing rows and columns.

Tables can be connected using relationships and keys.

Examples:

- SQL Server
- PostgreSQL
- MySQL
- Oracle Database

LogiTrack example:

- Customer table
- Shipment table
- Warehouse table
- Delivery Partner table

Relational databases are useful when data has well-defined structures and relationships.

## 6.2 Non-Relational Database

A non-relational database does not require all information to be organized into traditional relational tables.

Common categories include:

| Type | Description | Example use |
|---|---|---|
| Document database | Stores document-oriented records | Flexible shipment event payloads |
| Key-value database | Stores key-value pairs | Session or cache information |
| Wide-column database | Organizes data into column families | Large-scale distributed records |
| Graph database | Stores nodes and relationships | Delivery network connections |

Examples of database technologies:

- MongoDB – Document database
- Redis – Key-value database
- Apache Cassandra – Wide-column database
- Neo4j – Graph database

## 6.3 Relational vs Non-Relational Databases

| Relational | Non-relational |
|---|---|
| Typically uses tables | May use documents, key-value pairs, graphs or wide columns |
| Defined schemas are common | Schema flexibility varies by technology |
| Relationships are commonly represented using keys | Relationships may be represented differently |
| SQL is commonly used | Query languages and APIs vary |
| Strong transactional capabilities are common | Transaction capabilities depend on the technology |
| Useful for structured business transactions | Useful for different data structures and access patterns |

**Important:** Non-relational does not automatically mean schema-free, and relational does not automatically mean suitable for every analytical workload.

The correct choice depends on requirements, consistency, access patterns, scale and operational needs.

---

# 7. Relational Database Fundamentals

## 7.1 What Is a Table?

A table is a structured collection of related records.

Example: LogiTrack Shipment table.

| Shipment_ID | Customer_ID | Shipment_Date | Status |
|---|---|---|---|
| SHP1001 | CUST101 | 2026-12-15 | Delivered |
| SHP1002 | CUST102 | 2026-12-16 | In Transit |
| SHP1003 | CUST103 | 2026-12-17 | Pending |

A table contains:

- Table name.
- Columns.
- Rows.
- Data types.
- Constraints.
- Potential keys and indexes.

## 7.2 Schema

A database schema describes the logical organization of database objects.

Depending on the database system, a schema can contain objects such as:

- Tables.
- Views.
- Procedures.
- Functions.
- Other database objects.

For example, a SQL Server database might contain:

- `dbo.Customer`
- `dbo.Shipment`
- `dbo.Warehouse`

Here, `dbo` is the schema name.

### Schema vs Table

| Schema | Table |
|---|---|
| Organizes database objects | Stores structured records |
| Acts as a namespace or logical container | Contains rows and columns |
| Example: dbo | Example: Shipment |

Do not confuse a database schema with the schema of a file. In data engineering, schema can also mean the structure and data types of a dataset.

## 7.3 Metadata

Metadata means data about data.

Examples:

- Table name.
- Column name.
- Data type.
- Column description.
- Table creation date.
- File size.
- Last modified timestamp.
- Data owner.

LogiTrack example:

A Shipment table contains actual shipment records. Its metadata describes the table structure, ownership and other properties.

### Data vs Metadata

| Data | Metadata |
|---|---|
| Shipment ID = SHP1001 | Column name = Shipment_ID |
| Status = Delivered | Data type = VARCHAR |
| Weight = 5.5 | Data type = DECIMAL |

Metadata helps Data Engineers understand, discover, govern and process datasets.

---

# 8. Keys in Relational Databases

Keys help identify records and establish relationships between tables.

## 8.1 Primary Key

A primary key uniquely identifies each row in a table.

Example:

| Shipment_ID | Customer_ID | Status |
|---|---|---|
| SHP1001 | CUST101 | Delivered |
| SHP1002 | CUST102 | In Transit |

`Shipment_ID` can be the primary key if every shipment has a unique identifier.

Important properties:

- Values must be unique.
- A primary key cannot contain NULL.
- A table has one primary key constraint, which may consist of multiple columns.

## 8.2 Foreign Key

A foreign key is a column or combination of columns that references a candidate key, commonly the primary key, in another table.

Example:

**Customer table**

| Customer_ID | Customer_Name |
|---|---|
| CUST101 | Ravi |
| CUST102 | Priya |

**Shipment table**

| Shipment_ID | Customer_ID |
|---|---|
| SHP1001 | CUST101 |
| SHP1002 | CUST102 |

`Customer_ID` in the Shipment table references `Customer_ID` in the Customer table.

This helps enforce referential integrity.

## 8.3 Candidate Key

A candidate key is a minimal set of columns capable of uniquely identifying a record.

A table can have multiple candidate keys.

For example, a Customer table may have:

- Customer_ID.
- A unique registered customer number.

Either could uniquely identify a customer if the business rules guarantee uniqueness.

One candidate key is selected as the primary key.

## 8.4 Alternate Key

An alternate key is a candidate key that was not selected as the primary key.

Example:

- Customer_ID is the primary key.
- Registered_Customer_Number is an alternate key.

## 8.5 Composite Key

A composite key consists of two or more columns used together to uniquely identify a record.

Example:

A Shipment Event table may use:

- Shipment_ID
- Event_Sequence_Number

Together, these values can uniquely identify an event record.

Neither column necessarily needs to be unique by itself.

## 8.6 Natural Key

A natural key is an identifier that comes from a real-world business meaning.

Examples:

- Government-issued business registration number.
- Tracking number.
- Registered customer number.

Natural keys can sometimes change or have external dependencies, so they require careful design.

## 8.7 Surrogate Key

A surrogate key is an artificial identifier created specifically to identify a record.

Examples:

- Customer_Key = 1001
- Shipment_Key = 50001

It has no direct business meaning.

Surrogate keys are widely used in analytical data models, especially dimensional models.

## 8.8 Unique Key

A unique constraint ensures that a column or combination of columns does not contain duplicate values.

The exact handling of NULL values in unique constraints varies by database system.

### Key Comparison

| Key | Meaning | LogiTrack example |
|---|---|---|
| Primary | Selected unique identifier | Shipment_ID |
| Foreign | References a key in another table | Customer_ID in Shipment |
| Candidate | Any minimal unique identifier | Customer_ID or unique customer number |
| Alternate | Candidate key not selected as primary | Registered customer number |
| Composite | Multiple columns identify a record | Shipment_ID + Event_Sequence |
| Natural | Business-derived identifier | Tracking number |
| Surrogate | Artificially generated identifier | Shipment_Key |
| Unique | Enforces uniqueness | Unique tracking number |

### Important Interview Point

A primary key is a type of candidate key selected as the main identifier. A surrogate key is not automatically a primary key; it becomes one only when selected and defined as the table's primary key.

---

# 9. Database Constraints

## 9.1 What Are Constraints?

Constraints are rules applied to database columns or tables to protect data integrity.

They prevent invalid or inconsistent data from being stored.

## 9.2 Common Constraints

| Constraint | Purpose | Example |
|---|---|---|
| NOT NULL | Prevents missing values | Shipment_ID cannot be NULL |
| UNIQUE | Prevents duplicates | Tracking_Number must be unique |
| PRIMARY KEY | Uniquely identifies records | Shipment_ID |
| FOREIGN KEY | Enforces a valid reference | Customer_ID references Customer |
| CHECK | Validates a condition | Weight must be greater than zero |
| DEFAULT | Supplies a default value | Status defaults to Pending |

## 9.3 Why Are Constraints Important?

Suppose LogiTrack receives a shipment record with a negative package weight.

A suitable CHECK constraint can prevent that invalid value from entering a database table.

Constraints are one part of data quality and integrity. They do not replace broader data validation and profiling.

---

# 10. Database Indexes

## 10.1 What Is an Index?

An index is a database structure that helps the database locate records more efficiently.

Imagine a book containing 1,000 pages.

Without an index, you may need to inspect every page to find a topic.

With an index, you can locate the relevant page more quickly.

A database index serves a similar purpose.

## 10.2 LogiTrack Example

Suppose a user frequently searches for shipments using `Shipment_ID`.

An index on `Shipment_ID` may help the database locate matching records more efficiently.

Other possible search columns include:

- Customer_ID.
- Shipment_Date.
- Tracking_Number.
- Delivery_Status.

The usefulness of an index depends on query patterns, table size, selectivity and database design.

## 10.3 Common Index Types

| Index type | Description |
|---|---|
| Clustered index | Organizes table data according to the clustered index key in systems such as SQL Server |
| Non-clustered index | Maintains a separate index structure that points to table rows |
| Unique index | Enforces uniqueness of indexed values |
| Composite index | Uses multiple columns |
| Columnstore index | Stores data in a column-oriented format for analytical workloads in supported databases |

Index behavior and available types differ between database products.

## 10.4 Advantages and Disadvantages

**Advantages**

- Can improve data retrieval.
- Can support filtering and joins.
- Can help enforce uniqueness.
- Can improve some query execution plans.

**Disadvantages**

- Requires additional storage.
- Can slow down INSERT, UPDATE and DELETE operations.
- Requires maintenance.
- Too many indexes can reduce overall performance.

**Data Engineer responsibility:** Understand how source database indexes and target database indexes affect ingestion and query workloads. Do not create indexes without understanding the workload.

---

# 11. Database Views

## 11.1 What Is a View?

A view is a named query that presents data from one or more underlying tables.

Example:

LogiTrack has a Shipment table containing many columns, but a customer support team only needs:

- Shipment_ID.
- Customer_ID.
- Status.
- Expected_Delivery_Date.

A view can expose only the required information.

## 11.2 Why Are Views Used?

- Simplify complex queries.
- Present selected columns.
- Reuse common query logic.
- Support controlled access to data.
- Provide a logical abstraction over underlying tables.

## 11.3 View vs Table

| Table | View |
|---|---|
| Stores data as a database object | Defines a query over underlying objects |
| Contains its own stored records | Usually retrieves data from underlying tables when queried |
| Can be directly modified using supported operations | Updatability depends on the view and database |
| Used for data storage | Used for abstraction and presentation |

Some databases also support materialized views or indexed views, which can store or maintain results for performance. Their behavior differs from ordinary views.

---

# 12. SQL Fundamentals

## 12.1 What Is SQL?

SQL stands for Structured Query Language.

It is used to communicate with relational database systems.

Common SQL operations include:

- Retrieving data.
- Filtering records.
- Sorting results.
- Joining tables.
- Aggregating values.
- Inserting records.
- Updating records.
- Deleting records.
- Defining database objects.

## 12.2 Common SQL Command Categories

| Category | Full form | Purpose | Examples |
|---|---|---|---|
| DDL | Data Definition Language | Defines database objects | CREATE, ALTER, DROP |
| DML | Data Manipulation Language | Modifies data | INSERT, UPDATE, DELETE |
| DQL | Data Query Language | Retrieves data | SELECT |
| DCL | Data Control Language | Controls permissions | GRANT, REVOKE |
| TCL | Transaction Control Language | Controls transactions | COMMIT, ROLLBACK |

Some classifications group SELECT under DML. DQL is a commonly used teaching classification, but the categorization is not universal.

## 12.3 Example SQL Concepts

Consider the Shipment table.

**SELECT – Retrieve data**

Retrieve all shipment records.

**WHERE – Filter data**

Retrieve shipments whose status is Delayed.

**ORDER BY – Sort data**

Sort shipments by shipment date.

**GROUP BY – Aggregate data**

Calculate the number of shipments for each status.

**JOIN – Combine data**

Combine Shipment and Customer information using Customer_ID.

These are foundational SQL operations. Detailed SQL querying and practical exercises should be covered in the dedicated SQL learning category.

---

# 13. Database Transactions

## 13.1 What Is a Transaction?

A transaction is a logical unit of database work.

It may contain one or multiple operations that should be treated as one unit.

Consider a LogiTrack payment process:

1. Record a customer payment.
2. Update the shipment payment status.
3. Record the payment transaction.

These operations may need to succeed together.

If an operation fails, the database may need to roll back the transaction to avoid an inconsistent state.

## 13.2 COMMIT and ROLLBACK

**COMMIT:** Makes the transaction's changes permanent.

**ROLLBACK:** Reverses uncommitted changes.

A transaction helps maintain consistency when several database operations are related.

---

# 14. ACID Properties

ACID describes four important transaction properties.

## 14.1 Atomicity

All operations in a transaction succeed together, or the transaction is rolled back.

LogiTrack example:

If payment recording succeeds but shipment payment status updating fails, the transaction should not leave the system in an inconsistent partial state when both operations belong to the same transaction.

## 14.2 Consistency

A transaction must preserve database rules and constraints.

Example:

A shipment cannot reference a customer that does not exist when the database enforces that foreign key relationship.

## 14.3 Isolation

Concurrent transactions should not interfere with each other in ways that violate the selected isolation guarantees.

Example:

Two employees update the same shipment at approximately the same time. The database must manage the concurrent operations according to its isolation and concurrency rules.

## 14.4 Durability

Once a transaction commits successfully, its changes should persist even if the system subsequently fails, subject to the database's durability guarantees.

### ACID Summary

| Property | Meaning | LogiTrack example |
|---|---|---|
| Atomicity | All or nothing | Payment updates succeed together |
| Consistency | Rules remain valid | Shipment references a valid customer |
| Isolation | Transactions are safely separated | Concurrent shipment updates are controlled |
| Durability | Committed changes persist | Payment record remains after a restart |

---

# 15. Concurrency and Transaction Isolation

## 15.1 What Is Concurrency?

Concurrency means multiple users or processes access or modify data at the same time.

LogiTrack example:

- Customer support checks a shipment.
- A delivery partner updates shipment status.
- A warehouse operator updates dispatch details.

These activities may occur simultaneously.

The database must manage concurrent access without creating unacceptable inconsistencies.

## 15.2 Common Concurrency Problems

| Problem | Meaning | Example |
|---|---|---|
| Dirty read | Reading uncommitted changes from another transaction | Reading a shipment update that is later rolled back |
| Non-repeatable read | Reading the same row twice and receiving different committed values | Shipment status changes between two reads |
| Phantom read | Repeating a query and finding additional or missing rows that meet its condition | A new delayed shipment appears between two queries |
| Lost update | One update overwrites another update | Two users update the same shipment and one change is lost |

## 15.3 Isolation Levels

Common SQL isolation levels include:

| Isolation level | General behavior |
|---|---|
| Read Uncommitted | Allows reading uncommitted changes in systems that support it |
| Read Committed | Prevents dirty reads |
| Repeatable Read | Prevents dirty and non-repeatable reads under its defined guarantees |
| Serializable | Provides the strongest standard isolation level, preventing the relevant serialization anomalies |
| Snapshot | Provides a versioned view of data in systems that support snapshot isolation |

Exact behavior varies by database system and configuration.

### Why Should Data Engineers Understand This?

Data ingestion and extraction can run while operational applications are updating the same databases.

A Data Engineer should understand:

- How source queries interact with active transactions.
- Whether an extraction can read inconsistent data.
- How isolation settings affect concurrency.
- Why long-running queries can affect operational systems.
- How transaction logs and change tracking may be used in data extraction.

---

# 16. Database Normalization

## 16.1 What Is Normalization?

Normalization is a database design technique used to organize relational data to reduce unnecessary duplication and prevent certain data anomalies.

It generally involves splitting data into related tables and defining relationships between them.

## 16.2 Why Is Normalization Needed?

Imagine LogiTrack stores this information in one table:

| Shipment_ID | Customer_ID | Customer_Name | Customer_Phone | Status |
|---|---|---|---|---|
| SHP1001 | CUST101 | Ravi | 9876543210 | Delivered |
| SHP1002 | CUST101 | Ravi | 9876543210 | In Transit |
| SHP1003 | CUST102 | Priya | 9876500000 | Pending |

Customer information is repeated for every shipment.

Problems include:

- Redundant data.
- Inconsistent updates.
- Difficult maintenance.
- Increased storage requirements.
- Insert, update and delete anomalies.

Normalization helps address these problems.

## 16.3 Database Anomalies

**Update anomaly:** A customer's phone number must be updated in multiple shipment records. If one record is missed, the database becomes inconsistent.

**Insert anomaly:** A new customer cannot be stored without creating a shipment record if the table structure requires shipment information.

**Delete anomaly:** Deleting the last shipment for a customer may unintentionally remove the only stored copy of that customer's details.

## 16.4 First Normal Form – 1NF

A table is in First Normal Form when each attribute contains a single value for each row and the table has a well-defined row structure.

Example of a problematic structure:

| Shipment_ID | Package_IDs |
|---|---|
| SHP1001 | PKG01, PKG02, PKG03 |

The `Package_IDs` column contains multiple values.

A more appropriate representation is:

| Shipment_ID | Package_ID |
|---|---|
| SHP1001 | PKG01 |
| SHP1001 | PKG02 |
| SHP1001 | PKG03 |

This represents each package as an individual value in a row.

## 16.5 Second Normal Form – 2NF

A table is in Second Normal Form when:

1. It is in 1NF.
2. Every non-key attribute is fully functionally dependent on the whole candidate key, not just part of a composite candidate key.

Example:

Consider a shipment package table with a composite key:

- Shipment_ID
- Package_ID

If Customer_ID depends only on Shipment_ID, it is partially dependent on the composite key.

The design may be improved by storing shipment-level information separately from package-level information.

## 16.6 Third Normal Form – 3NF

A table is in Third Normal Form when:

1. It is in 2NF.
2. Non-key attributes do not have inappropriate transitive dependencies on candidate keys.

Example:

| Shipment_ID | Customer_ID | Customer_Name |
|---|---|---|
| SHP1001 | CUST101 | Ravi |
| SHP1002 | CUST101 | Ravi |

Customer_Name depends on Customer_ID rather than directly on Shipment_ID.

A more normalized design separates Customer and Shipment information.

## 16.7 Boyce-Codd Normal Form – BCNF

BCNF is a stronger version of 3NF.

For every non-trivial functional dependency, the determinant must be a superkey.

It addresses certain dependency problems that can remain in tables satisfying 3NF.

## 16.8 Fourth Normal Form – 4NF

4NF addresses certain types of independent multi-valued dependencies.

For example, a warehouse may support multiple independent services and multiple independent operating shifts.

If unrelated multi-valued facts are combined into one table, unnecessary combinations can be created.

4NF helps separate these independent relationships.

## 16.9 Fifth Normal Form – 5NF

5NF addresses join dependencies and cases where a relation can be decomposed into smaller relations without losing information or creating incorrect combinations when joined back together.

It is relevant to more complex relational designs.

## 16.10 Normalization Summary

| Normal form | Main focus |
|---|---|
| 1NF | Atomic values and well-defined records |
| 2NF | No partial dependency on a composite candidate key |
| 3NF | No inappropriate transitive dependency of non-key attributes |
| BCNF | Every determinant of a non-trivial functional dependency is a superkey |
| 4NF | Eliminate problematic non-trivial multivalued dependencies |
| 5NF | Address problematic join dependencies |

For most practical introductory database designs, 1NF, 2NF and 3NF are the most frequently discussed. BCNF, 4NF and 5NF are more advanced topics.

---

# 17. Denormalization

## 17.1 What Is Denormalization?

Denormalization is the intentional introduction of redundancy or the combination of related data to simplify queries or improve read performance.

It is often used in analytical systems.

Example:

A normalized operational design may store:

- Customer information in Customer.
- Shipment information in Shipment.
- Delivery information in Delivery.

An analytical dataset may combine relevant information into a wider structure so that reporting queries require fewer joins.

## 17.2 Normalization vs Denormalization

| Normalization | Denormalization |
|---|---|
| Reduces unnecessary redundancy | May intentionally introduce redundancy |
| Common in operational database design | Common in analytical data design |
| Supports data integrity and maintainability | Can simplify analytical queries |
| Often uses multiple related tables | May use wider tables |
| Can require more joins | Can reduce some query joins |
| Updates may be simpler to maintain consistently | Updates may require managing repeated values |

## 17.3 LogiTrack Example

Operational system:

- Customer table.
- Shipment table.
- Delivery Event table.

Analytical system:

A reporting dataset may combine shipment, customer, delivery and location information to answer:

- How many shipments were delivered?
- Which regions have the most delays?
- What is the average delivery duration?
- Which delivery partners perform best?

**Important:** Denormalization does not mean poor design. It is a deliberate decision based on workload requirements.

---

# 18. OLTP vs OLAP

## 18.1 What Is OLTP?

OLTP stands for Online Transaction Processing.

OLTP systems support day-to-day business operations.

LogiTrack examples:

- Registering a customer.
- Creating a shipment.
- Updating shipment status.
- Recording a payment.
- Assigning a delivery partner.

Typical characteristics:

- Frequent inserts and updates.
- Many small transactions.
- Current operational information.
- Transaction integrity.
- Often normalized relational structures.

## 18.2 What Is OLAP?

OLAP stands for Online Analytical Processing.

OLAP systems support analysis of business data.

LogiTrack examples:

- Monthly shipment volume.
- Delivery performance by region.
- Average delivery duration.
- Delayed shipments by partner.
- Revenue by customer segment.

Typical characteristics:

- Complex analytical queries.
- Aggregations across large datasets.
- Historical analysis.
- Read-heavy workloads.
- Often denormalized or dimensional structures.

## 18.3 OLTP vs OLAP

| Feature | OLTP | OLAP |
|---|---|---|
| Main purpose | Run business operations | Analyze business performance |
| Users | Operational applications and employees | Analysts, managers and decision-makers |
| Workload | Transaction processing | Analytical queries |
| Data | Current operational records | Historical and integrated data |
| Operations | INSERT, UPDATE, DELETE, SELECT | Primarily SELECT and aggregation |
| Query type | Often short and targeted | Often complex |
| Design | Commonly normalized | Often dimensional or denormalized |
| Example | Create a shipment | Analyze shipment delays by region |

## 18.4 Why Is This Important in Data Engineering?

Operational databases are often sources for analytical data platforms.

A typical flow:

1. LogiTrack's operational system creates shipment records.
2. Data engineering processes extract those records.
3. Data is stored in an analytical platform.
4. Data is cleaned and integrated.
5. Business users analyze delivery performance.

This is one of the foundational reasons data engineering platforms exist.

---

# 19. Database Storage and Data Access Concepts

## 19.1 Logical vs Physical Data

**Logical data structure** describes how information is organized from the database user's perspective.

Examples:

- Tables.
- Columns.
- Relationships.
- Constraints.

**Physical storage** describes how the database stores and manages information internally.

Examples:

- Data files.
- Pages and blocks.
- Index structures.
- Transaction logs.
- Storage allocation.

The exact physical storage architecture differs across database technologies.

## 19.2 Database Files

A database system may use different files or storage structures for different purposes.

For example, SQL Server uses:

- Data files.
- Transaction log files.

The data files contain database data and objects. Transaction log files record changes needed for transaction management and recovery.

Other database systems use different file and storage mechanisms.

## 19.3 Query Processing

When a user sends a query to a database, the database generally performs activities such as:

1. Parse the SQL statement.
2. Validate referenced objects and permissions.
3. Optimize the query.
4. Choose an execution plan.
5. Execute the plan.
6. Return the result.

The query optimizer uses available information, statistics and estimated costs to choose an execution strategy.

Understanding query processing is useful when investigating slow extraction queries and database performance.

---

# 20. How These Fundamentals Connect to Data Engineering

Data Engineers work with data from different systems and need to understand the structures and behavior of those systems.

Consider the LogiTrack scenario.

| Data engineering activity | Relevant database foundation |
|---|---|
| Reading source data | Tables, columns, data types |
| Extracting shipment records | SQL and query processing |
| Combining customer and shipment data | Keys and relationships |
| Identifying duplicate records | Keys and uniqueness |
| Handling invalid records | Constraints and data types |
| Reading data during updates | Transactions and isolation |
| Designing operational storage | Normalization |
| Preparing analytical datasets | Denormalization and OLAP |
| Understanding source performance | Indexes and query execution |
| Discovering database structures | Schemas and metadata |

A Data Engineer does not need to become a database administrator to work effectively with databases. However, a strong understanding of these concepts helps prevent data loss, inconsistent extraction, poor performance and incorrect transformations.

---

# 21. LogiTrack End-to-End Example

Imagine LogiTrack operates a shipment management application.

Its operational database contains the following conceptual entities:

- Customer
- Shipment
- Warehouse
- Delivery Partner
- Shipment Event
- Payment

A customer creates a shipment. The shipment is assigned to a warehouse and a delivery partner. The shipment's status changes as delivery events are recorded.

A Data Engineer must understand:

**Data:** Shipment ID, customer ID, status and delivery date.

**Data types:** Shipment ID is text, delivery date is a date or timestamp, and package weight is decimal.

**Tables:** Customer, Shipment and Shipment Event.

**Keys:** Shipment_ID identifies a shipment; Customer_ID connects shipments to customers.

**Constraints:** A shipment must reference a valid customer when referential integrity is enforced.

**Indexes:** Shipment_ID may support frequent shipment lookups.

**Transactions:** A group of related payment operations should be managed consistently.

**OLTP:** The operational application creates and updates shipments.

**OLAP:** The analytical platform measures delivery performance across historical shipments.

This foundation helps us understand how to assess, extract and organize data in the next categories.

---

# 22. Common Mistakes

1. Treating data and information as identical concepts.
2. Confusing a database with a DBMS.
3. Assuming every dataset must be stored in a relational database.
4. Treating a column and a row as the same thing.
5. Choosing data types without considering business meaning.
6. Assuming a primary key and foreign key serve the same purpose.
7. Assuming every unique column is automatically a primary key.
8. Believing indexes always improve performance.
9. Assuming a view is always a physically stored copy of data.
10. Ignoring transaction behavior during extraction.
11. Thinking ACID applies only to analytical systems.
12. Assuming normalization is always best for every workload.
13. Assuming denormalization means incorrect database design.
14. Confusing OLTP systems with OLAP systems.
15. Assuming all non-relational databases work in the same way.

---

# 23. Interview Preparation

## Basic Questions

**1. What is data?**

Data is a collection of raw facts, values or observations that can be stored and processed.

**2. What is a database?**

A database is an organized collection of data stored electronically.

**3. What is a DBMS?**

A DBMS is software that manages databases and provides capabilities for storing, retrieving, updating and controlling data.

**4. What is the difference between a row and a column?**

A row represents a record. A column represents an attribute of that record.

**5. What is metadata?**

Metadata is data about data, such as column names, data types, table descriptions and ownership.

## Relational Database Questions

**6. What is a primary key?**

A primary key uniquely identifies each record in a table and cannot contain NULL values.

**7. What is a foreign key?**

A foreign key establishes a reference between tables and helps maintain referential integrity.

**8. What is a composite key?**

A composite key uses multiple columns together to identify a record uniquely.

**9. What is the difference between a natural key and a surrogate key?**

A natural key comes from a business identifier. A surrogate key is an artificial identifier created for database use.

**10. What are constraints?**

Constraints are rules that protect data integrity, such as NOT NULL, UNIQUE, PRIMARY KEY, FOREIGN KEY and CHECK.

**11. What is an index?**

An index is a database structure that can improve record lookup and query performance.

**12. What is a view?**

A view is a named query that presents data from underlying database objects.

## Transaction Questions

**13. What is a transaction?**

A transaction is a logical unit of database work that is managed as one unit.

**14. Explain ACID properties.**

- Atomicity: All or nothing.
- Consistency: Database rules remain valid.
- Isolation: Concurrent transactions follow defined isolation guarantees.
- Durability: Committed changes persist.

**15. What is a dirty read?**

A dirty read occurs when a transaction reads data changed by another transaction before that change is committed.

**16. Why should a Data Engineer understand transaction isolation?**

Because source databases may be updated while extraction is running. Isolation behavior can affect the consistency and impact of extraction queries.

## Database Design Questions

**17. What is normalization?**

Normalization organizes relational data to reduce unnecessary duplication and prevent data anomalies.

**18. Explain 1NF, 2NF and 3NF.**

- 1NF: Each attribute contains a single value in each row.
- 2NF: No non-key attribute has a partial dependency on a composite candidate key.
- 3NF: No inappropriate transitive dependency of non-key attributes on candidate keys.

**19. What is denormalization?**

Denormalization intentionally introduces redundancy or combines data to simplify queries and improve read performance.

**20. What is the difference between OLTP and OLAP?**

OLTP supports operational transactions. OLAP supports analytical queries and historical analysis.

## Scenario-Based Questions

**21. LogiTrack has customer information repeated across millions of shipment records. What database concept can help?**

Normalization can separate customer information from shipment information and reduce unnecessary duplication.

**22. The shipment application frequently searches by Tracking_Number. What database feature may help?**

An appropriate index may improve lookup performance, depending on the workload and query plan.

**23. Two users update the same shipment simultaneously. Which database concepts are relevant?**

Concurrency control, transactions, isolation levels and potentially locking or versioning mechanisms.

**24. Why might an analytical database use denormalized data?**

Analytical workloads often involve complex joins and aggregations. Denormalized structures can simplify queries and improve some read workloads.

**25. Why should a Data Engineer understand OLTP and OLAP?**

Because operational systems are common sources of data, while analytical systems are designed to support reporting and business analysis.

---

# 24. Category Completion Checklist

Before moving to Category 06, confirm that you can explain the following without relying on memorized definitions.

## Data Fundamentals

- [ ] Explain data, information, knowledge and insight.
- [ ] Explain data elements, fields, columns, rows and records.
- [ ] Explain datasets, entities, attributes and relationships.
- [ ] Identify suitable data types for common business fields.
- [ ] Explain why data types matter.

## Database Fundamentals

- [ ] Explain a database and DBMS.
- [ ] Compare relational and non-relational databases.
- [ ] Explain tables, schemas and metadata.
- [ ] Explain primary, foreign, candidate and alternate keys.
- [ ] Explain composite, natural and surrogate keys.
- [ ] Explain database constraints.
- [ ] Explain indexes and their trade-offs.
- [ ] Explain views and tables.

## Database Operations

- [ ] Explain SQL command categories.
- [ ] Explain transactions, COMMIT and ROLLBACK.
- [ ] Explain ACID properties.
- [ ] Explain concurrency and isolation levels.
- [ ] Identify dirty reads, non-repeatable reads and phantom reads.

## Database Design

- [ ] Explain normalization.
- [ ] Explain 1NF, 2NF and 3NF.
- [ ] Understand BCNF, 4NF and 5NF at a conceptual level.
- [ ] Explain denormalization.
- [ ] Compare OLTP and OLAP.
- [ ] Connect these concepts to LogiTrack.

---

# 25. Final Summary

Data and database fundamentals are the foundation of data engineering.

A Data Engineer must understand how data is represented, how databases organize it, how records are identified, how relationships are maintained, how transactions work and how operational databases differ from analytical systems.

For LogiTrack, these concepts explain how customers, shipments, warehouses, delivery partners and shipment events can be represented and managed before data is extracted and transformed.

**The key learning sequence is:**

Data → Data Elements → Data Types → Databases → DBMS → Tables and Schemas → Keys and Constraints → Indexes and Views → SQL → Transactions → ACID → Normalization → Denormalization → OLTP and OLAP.

**Next category:** Category 06 – Data Profiling and Data Quality.

That category will focus on understanding the actual condition of source data: completeness, accuracy, consistency, validity, uniqueness, timeliness, profiling techniques and data quality assessment.