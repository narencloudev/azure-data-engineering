# Delta Lake 4.0 --- Complete Theory Notes & Revision Guide

> **Study basis:** The Delta Lake 4.0 course transcript shared in this
> conversation.\
> **Purpose:** Beginner-friendly, in-depth theory notes for learning,
> revision, and Data Engineer interviews.\
> **Scope note:** The transcript focuses on Delta Lake and the Lakehouse
> ecosystem. Lakeflow and Lakebase are clarified briefly because they
> were part of the original terminology question; they are not treated
> as full course chapters.

------------------------------------------------------------------------

## Navigation

1.  [Learning objectives](#1-learning-objectives)
2.  [Data warehouse, data lake, and Delta
    Lake](#2-data-warehouse-data-lake-and-delta-lake)
3.  [What is a Lakehouse?](#3-what-is-a-lakehouse)
4.  [Open table formats and Parquet](#4-open-table-formats-and-parquet)
5.  [Delta Lake architecture](#5-delta-lake-architecture)
6.  [Databricks, Unity Catalog, and storage
    objects](#6-databricks-unity-catalog-and-storage-objects)
7.  [Creating and managing Delta
    tables](#7-creating-and-managing-delta-tables)
8.  [Constraints and generated
    columns](#8-constraints-and-generated-columns)
9.  [Schema enforcement and schema
    evolution](#9-schema-enforcement-and-schema-evolution)
10. [Reading and writing Delta data](#10-reading-and-writing-delta-data)
11. [DML: INSERT, UPDATE, DELETE, and
    MERGE](#11-dml-insert-update-delete-and-merge)
12. [Deletion vectors](#12-deletion-vectors)
13. [Column mapping](#13-column-mapping)
14. [Table metadata, properties, and
    history](#14-table-metadata-properties-and-history)
15. [Time Travel and RESTORE](#15-time-travel-and-restore)
16. [VACUUM and retention](#16-vacuum-and-retention)
17. [Deep clone and shallow clone](#17-deep-clone-and-shallow-clone)
18. [Change Data Feed](#18-change-data-feed)
19. [UniForm](#19-uniform)
20. [Small files and table
    optimization](#20-small-files-and-table-optimization)
21. [Partitioning, Z-Ordering, and Liquid
    Clustering](#21-partitioning-z-ordering-and-liquid-clustering)
22. [Auto compaction and Predictive
    Optimization](#22-auto-compaction-and-predictive-optimization)
23. [Healthcare claims Lakehouse
    example](#23-healthcare-claims-lakehouse-example)
24. [Terminology clarification: Lakeflow and
    Lakebase](#24-terminology-clarification-lakeflow-and-lakebase)
25. [Important comparisons](#25-important-comparisons)
26. [Interview preparation](#26-interview-preparation)
27. [Common mistakes and
    troubleshooting](#27-common-mistakes-and-troubleshooting)
28. [Final revision sheet](#28-final-revision-sheet)
29. [Knowledge-check questions](#29-knowledge-check-questions)
30. [Topics requiring separate
    study](#30-topics-requiring-separate-study)

------------------------------------------------------------------------

# 1. Learning objectives

After studying these notes, you should be able to:

-   Explain why a data lake alone does not provide all the guarantees
    expected from a database.
-   Distinguish a data warehouse, data lake, Delta Lake, and Lakehouse.
-   Explain the role of Parquet files and the Delta transaction log.
-   Describe how Delta Lake provides ACID transactions and consistent
    table versions.
-   Create and manage Delta tables using SQL and PySpark.
-   Explain managed and external tables.
-   Distinguish schema enforcement from schema evolution.
-   Explain INSERT, UPDATE, DELETE, and MERGE.
-   Describe Time Travel, RESTORE, VACUUM, clone, and Change Data Feed.
-   Explain small-file problems and the purpose of OPTIMIZE, Z-Ordering,
    and Liquid Clustering.
-   Relate Delta Lake to Bronze, Silver, and Gold data engineering
    layers.
-   Answer practical interview questions using a clear production
    example.

------------------------------------------------------------------------

# 2. Data warehouse, data lake, and Delta Lake

## 2.1 Data warehouse

A **data warehouse** is a system designed to store organized, structured
data for reporting, analytics, and business intelligence.

Typical characteristics:

-   Data is modelled before or during loading.
-   Tables commonly have defined schemas.
-   Data is queried for reporting and analytical workloads.
-   Governance, consistency, and SQL querying are important.
-   Storage and compute may be managed together or separately, depending
    on the platform.

**Example:** An insurance company stores curated claim, policy,
hospital, and payment data in dimensional tables for monthly claim-cost
reporting.

## 2.2 Data lake

A **data lake** is a storage environment that can hold large quantities
of data in many formats, including structured, semi-structured, and
unstructured data.

Examples include:

-   CSV files
-   JSON files
-   Parquet files
-   Images and documents
-   Application logs
-   Event data

A data lake offers flexibility, but raw files by themselves do not
automatically provide database-style table management.

Potential challenges when using plain files:

-   Concurrent writers may conflict.
-   A reader may observe partially written data if the process is not
    coordinated.
-   Schema changes may be difficult to govern.
-   Updating or deleting individual records is not naturally supported
    by immutable file formats.
-   Keeping a reliable history of table versions requires additional
    management.
-   Small files can reduce query performance.

## 2.3 Why a data lake needs a table layer

Think of a folder containing thousands of CSV or Parquet files. The
files contain data, but the folder does not inherently know:

-   Which files form the current table version.
-   Whether a write completed successfully.
-   Which schema should be applied.
-   Whether two writers conflicted.
-   Which earlier version should be read.
-   Which files are no longer part of the current table.

A table-management layer supplies this missing information.

## 2.4 Delta Lake

**Delta Lake is an open-source storage and table-management framework
that adds reliability features to data stored in data-lake storage.**

A Delta table commonly consists of:

1.  Data files, usually Parquet.
2.  A transaction log directory named `_delta_log`.
3.  Metadata that describes the table and its committed changes.

Delta Lake supports capabilities such as:

-   ACID transactions.
-   Schema enforcement.
-   Schema evolution.
-   UPDATE, DELETE, and MERGE.
-   Version history and Time Travel.
-   Scalable metadata management.
-   Change Data Feed, when enabled.
-   Performance features such as data skipping and optimized file
    layouts.

**Important:** Delta Lake is not the same thing as a data lake. A data
lake is the storage environment; Delta Lake is a table format and
transaction-management layer that can operate on top of that storage.

------------------------------------------------------------------------

# 3. What is a Lakehouse?

A **Lakehouse** is a data architecture that combines the flexible,
cost-effective storage approach of a data lake with important
data-management and analytical capabilities traditionally associated
with data warehouses.

A simplified flow:

``` text
Operational systems / applications
              |
              v
        Data ingestion
              |
              v
       Data lake storage
              |
       Delta Lake tables
              |
     +--------+--------+
     |                 |
   BI / SQL        Data science
   analytics       / ML workloads
```

The Lakehouse is the architecture. Delta Lake is one technology that can
provide reliable tables within that architecture.

## 3.1 Medallion architecture

A common Lakehouse organization is the Medallion architecture:

  -----------------------------------------------------------------------
  Layer                   Purpose                 Example
  ----------------------- ----------------------- -----------------------
  Bronze                  Preserve ingested       Raw claim events
                          source data with        
                          minimal changes         

  Silver                  Clean, validate,        One validated record
                          standardize, and        per claim version
                          deduplicate             

  Gold                    Prepare business-ready  Monthly claim cost by
                          aggregates and models   hospital
  -----------------------------------------------------------------------

The layers are logical data-quality stages. They do not mean that every
project must use a particular number of physical storage accounts or
catalogs.

## 3.2 Why use a Lakehouse?

-   It can keep data in open storage formats.
-   It supports both raw and curated data.
-   It can support SQL analytics and data science workloads.
-   Transactional table features improve reliability.
-   Teams can use a consistent data foundation across multiple
    workloads.

------------------------------------------------------------------------

# 4. Open table formats and Parquet

## 4.1 Parquet

**Apache Parquet is a columnar file format.** It stores data by column
rather than simply storing each row as a line of text.

Why columnar storage helps analytics:

-   Queries often read only a subset of columns.
-   Column values can be compressed efficiently.
-   Analytical engines can scan relevant column chunks rather than
    reading every field.

Parquet is a file format. It does not, by itself, provide a complete
transaction log or table-level ACID management.

## 4.2 Open table formats

An open table format defines how data files and table metadata work
together so engines can identify a consistent table.

Examples discussed in the course context:

-   **Delta Lake**
-   **Apache Iceberg**
-   **Apache Hudi**

They address overlapping table-management needs, but their metadata
designs, feature sets, integrations, and ecosystem support differ.

Do not assume that every engine supports every feature of every format
in the same way.

## 4.3 Parquet versus Delta

  -----------------------------------------------------------------------
  Area                    Parquet alone           Delta Lake table
  ----------------------- ----------------------- -----------------------
  Data storage            Columnar files          Usually Parquet data
                                                  files

  Table transaction log   Not provided by Parquet `_delta_log`
                          itself                  

  ACID table transactions Not provided by the     Supported through Delta
                          file format alone       protocol

  Schema enforcement      Must be implemented by  Supported by Delta
                          surrounding system      

  UPDATE / DELETE / MERGE Requires rewriting or   Supported by Delta
                          additional tooling      operations

  Version history         Not inherently provided Transaction history and
                                                  Time Travel

  File format             Parquet                 Delta table format
                                                  using data files plus
                                                  log
  -----------------------------------------------------------------------

**Interview point:** Delta Lake does not replace Parquet. It commonly
uses Parquet for the actual data and adds a transaction log and table
protocol around those files.

------------------------------------------------------------------------

# 5. Delta Lake architecture

## 5.1 Main components

A Delta table directory can be visualized as:

``` text
claims_delta/
|
|-- part-00000-....parquet
|-- part-00001-....parquet
|
|-- _delta_log/
    |-- 00000000000000000000.json
    |-- 00000000000000000001.json
    |-- 00000000000000000002.json
    |-- ... checkpoint files ...
```

-   **Parquet data files:** Hold the actual table rows.
-   **`_delta_log`:** Holds the sequence of committed table changes and
    metadata actions.
-   **JSON commit files:** Record actions for individual committed
    versions.
-   **Checkpoint files:** Summarize log state so readers do not need to
    replay every historical JSON commit from the beginning.

The exact file names and auxiliary files depend on the Delta version and
enabled features.

## 5.2 Transaction log

The transaction log is the foundation of Delta Lake table correctness.

It records actions such as:

-   Adding data files.
-   Removing data files from the current logical table snapshot.
-   Table metadata changes.
-   Schema information.
-   Protocol and feature information.
-   Transaction-related information.

A Delta reader uses the log to determine which files belong to a
particular committed table version.

**Important:** The current table is not simply "all Parquet files in the
folder." The transaction log determines the active files for the table
snapshot.

## 5.3 ACID transactions

ACID stands for:

  -----------------------------------------------------------------------
  Property                Meaning                 Practical
                                                  interpretation
  ----------------------- ----------------------- -----------------------
  Atomicity               All-or-nothing          A failed write should
                          transaction             not appear as a
                                                  partially committed
                                                  table update

  Consistency             Valid state before and  Table rules and
                          after a transaction     metadata remain valid

  Isolation               Concurrent transactions Readers and writers
                          are coordinated         work with consistent
                                                  snapshots

  Durability              Committed changes       A successful commit
                          persist                 remains recorded
  -----------------------------------------------------------------------

Delta Lake uses a transaction protocol and optimistic concurrency
control to coordinate writes.

## 5.4 Optimistic concurrency control

A simplified transaction sequence:

1.  A writer reads the current table snapshot.
2.  It prepares the files and proposed changes.
3.  It attempts to commit a new version.
4.  Delta checks whether conflicting changes occurred.
5.  If there is no conflict, the commit succeeds.
6.  If there is a conflict, the operation may fail and need to be
    retried or reconciled.

This is called optimistic concurrency because the writer proceeds
assuming conflicts are not inevitable, then validates at commit time.

**Production example:** Two jobs attempt to update overlapping claim
records. Delta's concurrency checks help prevent both jobs from silently
publishing incompatible table states.

------------------------------------------------------------------------

# 6. Databricks, Unity Catalog, and storage objects

## 6.1 Databricks and Delta Lake

Databricks is a data and AI platform. Apache Spark is a distributed
processing engine. Delta Lake is a table format and transaction layer.

These are related but not interchangeable:

-   Spark processes data.
-   Delta Lake manages reliable table storage and transactions.
-   Databricks provides a platform that integrates compute, data
    governance, workflows, SQL, and related capabilities.

Delta Lake is not exclusive to Databricks; it is an open-source project
with integrations across supported engines.

## 6.2 Unity Catalog hierarchy

A simplified Unity Catalog namespace:

``` text
Metastore
   |
 Catalog
   |
 Schema
   |
 Table / View / Function / Volume / Model
```

A three-part table name commonly looks like:

``` sql
catalog_name.schema_name.table_name
```

For example:

``` sql
workspace.default.claims_silver
```

Actual catalog and schema names depend on the workspace configuration
and permissions.

## 6.3 Volumes

A Unity Catalog **Volume** provides a governed way to access files in
storage.

A table is intended for structured tabular data with a schema. A volume
is used for file-oriented data such as:

-   Incoming CSV or JSON files.
-   Documents.
-   Images.
-   Model artifacts.
-   Other non-tabular files.

Do not confuse a volume with a Delta table.

------------------------------------------------------------------------

# 7. Creating and managing Delta tables

## 7.1 Create a Delta table with SQL

Example:

``` sql
CREATE TABLE workspace.default.claims (
    claim_id STRING,
    patient_id STRING,
    hospital_id STRING,
    claim_amount DECIMAL(12,2),
    claim_status STRING
)
USING DELTA;
```

The `USING DELTA` clause identifies the table format.

## 7.2 Create from a query

``` sql
CREATE TABLE workspace.default.high_value_claims
USING DELTA
AS
SELECT *
FROM workspace.default.claims
WHERE claim_amount >= 100000;
```

This is CTAS: Create Table As Select.

## 7.3 Create or write using PySpark

``` python
claims_df.write \
    .format("delta") \
    .mode("overwrite") \
    .saveAsTable("workspace.default.claims")
```

Common write modes:

  -----------------------------------------------------------------------
  Mode                                Meaning
  ----------------------------------- -----------------------------------
  `append`                            Add rows to the existing table

  `overwrite`                         Replace existing table data,
                                      subject to the operation and
                                      options

  `error` / `errorifexists`           Fail if the target already exists

  `ignore`                            Do not write if the target already
                                      exists
  -----------------------------------------------------------------------

Be careful with overwrite in production. Confirm whether the intention
is to replace all data, replace a partition, or evolve the schema.

## 7.4 Managed and external tables

  -----------------------------------------------------------------------
  Managed table                       External table
  ----------------------------------- -----------------------------------
  The catalog manages table metadata  The table references data at a
  and typically the table's managed   specified external location
  storage lifecycle                   

  Dropping the table can remove its   Dropping the catalog entry
  managed data, subject to platform   generally does not delete the
  behavior and retention              external data files

  Convenient lifecycle management     Useful when storage lifecycle is
                                      managed separately
  -----------------------------------------------------------------------

Always verify the platform's exact behavior, permissions, and storage
configuration before dropping production objects.

------------------------------------------------------------------------

# 8. Constraints and generated columns

## 8.1 Constraints

Constraints help prevent invalid data from being committed.

### NOT NULL

``` sql
CREATE TABLE workspace.default.valid_claims (
    claim_id STRING NOT NULL,
    claim_amount DECIMAL(12,2)
)
USING DELTA;
```

`claim_id` must not be null.

### CHECK

``` sql
CREATE TABLE workspace.default.claim_amounts (
    claim_id STRING,
    claim_amount DECIMAL(12,2),
    CONSTRAINT valid_amount CHECK (claim_amount >= 0)
)
USING DELTA;
```

The check condition must be satisfied by written rows.

**Important:** Do not assume a standard relational uniqueness constraint
is automatically available in the same way as in every OLTP database.
Validate uniqueness through an appropriate data-quality process or
supported feature.

## 8.2 Generated columns

A generated column derives its value from an expression rather than
requiring every writer to supply the value independently.

Conceptual example:

``` sql
-- Illustrative syntax; supported expressions and syntax depend on runtime/version.
CREATE TABLE workspace.default.claims_by_year (
    claim_id STRING,
    claim_date DATE,
    claim_year INT GENERATED ALWAYS AS (YEAR(claim_date))
)
USING DELTA;
```

This can standardize a derived value such as a year extracted from a
date.

## 8.3 Identity columns

Identity columns can generate numeric identifiers automatically in
supported environments.

Use them only after checking runtime and platform support. Identity
behavior can have concurrency and write-pattern limitations, and should
not be casually treated as a universal replacement for distributed
business keys.

------------------------------------------------------------------------

# 9. Schema enforcement and schema evolution

## 9.1 Schema enforcement

**Schema enforcement** means incoming data must conform to the target
table's expected schema and compatible types.

Example: A target expects `claim_amount` to be a decimal, but the
incoming data supplies an incompatible structure. The write may be
rejected.

Why this matters:

-   Prevents accidental structural corruption.
-   Makes downstream queries more predictable.
-   Surfaces upstream source changes early.

## 9.2 Schema evolution

**Schema evolution** means the table schema can be changed in a
controlled way to accommodate new source columns or compatible changes.

For example, a source introduces `claim_channel`.

Schema evolution should be intentional. Automatically accepting every
source change can introduce unexpected columns or incompatible
downstream behavior.

## 9.3 `mergeSchema` and `overwriteSchema`

Illustrative PySpark examples:

``` python
# Allow compatible schema additions during a write.
incoming_df.write \
    .format("delta") \
    .mode("append") \
    .option("mergeSchema", "true") \
    .saveAsTable("workspace.default.claims")
```

``` python
# Replace table data and use the incoming schema.
# Use with care: this can be a destructive schema replacement.
incoming_df.write \
    .format("delta") \
    .mode("overwrite") \
    .option("overwriteSchema", "true") \
    .saveAsTable("workspace.default.claims")
```

  -----------------------------------------------------------------------
  Schema enforcement                  Schema evolution
  ----------------------------------- -----------------------------------
  Checks incoming data against the    Allows approved schema changes
  table schema                        

  Protects the target structure       Adapts the target structure

  Helps reject unexpected changes     Helps accommodate expected changes
  -----------------------------------------------------------------------

------------------------------------------------------------------------

# 10. Reading and writing Delta data

## 10.1 Read by table name

``` python
claims_df = spark.table("workspace.default.claims")
display(claims_df)
```

## 10.2 Read by path

``` python
claims_df = spark.read \
    .format("delta") \
    .load("/some/storage/path/claims")
```

The path must point to a valid Delta table location, not merely a folder
of unrelated Parquet files.

## 10.3 Append data

``` python
new_claims_df.write \
    .format("delta") \
    .mode("append") \
    .saveAsTable("workspace.default.claims")
```

Append adds records. It does not automatically deduplicate business
keys.

## 10.4 Overwrite data

``` python
replacement_df.write \
    .format("delta") \
    .mode("overwrite") \
    .saveAsTable("workspace.default.claims")
```

Overwrite can replace the existing data. Use it only when full
replacement is intended.

------------------------------------------------------------------------

# 11. DML: INSERT, UPDATE, DELETE, and MERGE

Delta tables support common data manipulation operations.

## 11.1 INSERT

Adds new rows.

``` sql
INSERT INTO workspace.default.claims
VALUES ('CLM1001', 'PAT2001', 'HOSP10', 25000.00, 'SUBMITTED');
```

## 11.2 UPDATE

Changes values in rows that match a condition.

``` sql
UPDATE workspace.default.claims
SET claim_status = 'APPROVED'
WHERE claim_id = 'CLM1001';
```

## 11.3 DELETE

Removes matching rows from the current logical table.

``` sql
DELETE FROM workspace.default.claims
WHERE claim_id = 'CLM1001';
```

A logical delete does not necessarily mean the underlying bytes are
immediately erased from storage. See deletion vectors and VACUUM.

## 11.4 MERGE

**MERGE** combines source data with a target table using a match
condition. It can update existing rows and insert new rows.

It is commonly used for upsert patterns and incremental processing.

``` sql
MERGE INTO workspace.default.claims AS target
USING workspace.default.claim_updates AS source
ON target.claim_id = source.claim_id

WHEN MATCHED THEN
  UPDATE SET
    target.claim_status = source.claim_status,
    target.claim_amount = source.claim_amount

WHEN NOT MATCHED THEN
  INSERT (
    claim_id, patient_id, hospital_id, claim_amount, claim_status
  )
  VALUES (
    source.claim_id, source.patient_id, source.hospital_id,
    source.claim_amount, source.claim_status
  );
```

### How to reason about MERGE

1.  Define the business key used to match source and target.
2.  Make sure the source does not contain multiple ambiguous rows for
    the same key unless the logic explicitly handles them.
3.  Match source rows to target rows.
4.  Update matched records according to the business rule.
5.  Insert unmatched source records.
6.  Consider whether target records absent from the source should be
    retained or deleted. Do not delete them unless the business
    requirement says so.

### MERGE and incremental loading

A typical incremental pipeline:

``` text
New source records / changed records
               |
               v
       Validate and deduplicate
               |
               v
       MERGE into Delta target
          /             \
     Matched           Unmatched
      UPDATE             INSERT
```

MERGE can implement an SCD Type 1 style overwrite of changed attributes.
SCD Type 2 requires additional logic to expire the old version and
insert a new version; a simple update/insert MERGE is not automatically
a complete SCD2 implementation.

------------------------------------------------------------------------

# 12. Deletion vectors

Deletion vectors are a Delta feature that can record which rows in a
data file are logically deleted without immediately rewriting the entire
file.

Why useful:

-   A DELETE or UPDATE may otherwise require rewriting data files.
-   Deletion vectors can reduce write amplification for supported
    operations.
-   They can improve performance for certain modification patterns.

Conceptually:

``` text
Parquet data file:  [row 1] [row 2] [row 3] [row 4]
Deletion vector:                 X

Logical table view: [row 1] [row 2] [row 4]
```

The physical row may remain in the Parquet file until later file
rewriting and cleanup.

**Important:** Deletion vectors are not the same as immediate secure
physical erasure. Their support and behavior depend on Delta protocol
features and engine compatibility.

------------------------------------------------------------------------

# 13. Column mapping

Column mapping separates a column's logical name in the table schema
from its physical representation in the underlying files.

Why this matters:

-   A logical column can sometimes be renamed without rewriting every
    data file.
-   Certain special characters and metadata operations can be supported.
-   It helps decouple logical schema changes from physical storage
    names.

This feature has protocol and compatibility implications. Before
enabling it, confirm that all engines and downstream readers support the
table's required protocol features.

------------------------------------------------------------------------

# 14. Table metadata, properties, and history

Delta provides commands to inspect table information.

## 14.1 DESCRIBE TABLE

``` sql
DESCRIBE TABLE workspace.default.claims;
```

Shows column definitions and related schema information.

## 14.2 DESCRIBE DETAIL

``` sql
DESCRIBE DETAIL workspace.default.claims;
```

Can provide details such as:

-   Format.
-   Table location.
-   Table size.
-   Number of files.
-   Partition columns.
-   Table properties and related metadata.

Available fields vary by environment/version.

## 14.3 DESCRIBE HISTORY

``` sql
DESCRIBE HISTORY workspace.default.claims;
```

Shows committed operations and version history, including information
such as operation type and timestamp.

## 14.4 Table properties

Table properties store configuration metadata for a Delta table. They
can control supported behavior and features.

Do not copy properties from an example blindly. Check the relevant Delta
and Databricks documentation for the runtime in use.

------------------------------------------------------------------------

# 15. Time Travel and RESTORE

## 15.1 Time Travel

Time Travel allows a reader to query an earlier committed version of a
Delta table, provided the required log and data files are still
available.

Read a version:

``` sql
SELECT *
FROM workspace.default.claims VERSION AS OF 5;
```

Read by timestamp:

``` sql
SELECT *
FROM workspace.default.claims TIMESTAMP AS OF '2026-12-01T10:00:00';
```

PySpark example:

``` python
old_df = spark.read \
    .format("delta") \
    .option("versionAsOf", 5) \
    .load("/some/storage/path/claims")
```

## 15.2 RESTORE

RESTORE changes the current table state to match a previous version.

``` sql
RESTORE TABLE workspace.default.claims TO VERSION AS OF 5;
```

This creates a new commit representing the restored state. It does not
simply move the table's version number backward.

## 15.3 Time Travel versus RESTORE

  -----------------------------------------------------------------------
  Time Travel                         RESTORE
  ----------------------------------- -----------------------------------
  Reads an older snapshot             Makes an older snapshot the current
                                      table state

  Does not itself change current      Commits a change to current table
  table contents                      state

  Useful for investigation and        Useful for recovery from an
  comparison                          unwanted change
  -----------------------------------------------------------------------

**Example:** A developer accidentally updates claim statuses. Use Time
Travel to inspect the earlier values. If recovery is required and
appropriate, RESTORE can bring the table back to the earlier state.

------------------------------------------------------------------------

# 16. VACUUM and retention

Delta can retain old data files to support historical reads and
recovery. VACUUM removes unreferenced data files that are older than the
configured retention threshold.

Example:

``` sql
VACUUM workspace.default.claims;
```

A retention option may be available in supported environments:

``` sql
VACUUM workspace.default.claims RETAIN 168 HOURS;
```

`168 HOURS` equals seven days.

## 16.1 Why VACUUM matters

-   Removes obsolete files.
-   Helps control storage growth.
-   Can permanently remove files required for older Time Travel
    versions.

## 16.2 Safety

-   Understand the retention requirement before running VACUUM.
-   Do not disable retention safety checks casually.
-   Coordinate VACUUM with long-running readers, streams, and recovery
    requirements.
-   Retention defaults and configuration can vary by platform and
    runtime.

**Critical distinction:** RESTORE and Time Travel depend on the
historical files still being available. VACUUM may remove obsolete files
and reduce the history that can be queried.

------------------------------------------------------------------------

# 17. Deep clone and shallow clone

Cloning creates a new table based on an existing Delta table.

## 17.1 Deep clone

A deep clone copies the source table's data files and metadata into the
clone's storage location.

Typical uses:

-   Independent testing.
-   Creating an isolated copy for development.
-   Creating a point-in-time copy for a separate workflow.

## 17.2 Shallow clone

A shallow clone copies table metadata while continuing to reference the
source table's existing data files.

Typical benefits:

-   Faster creation.
-   Lower immediate storage use.

Risks and dependencies:

-   The clone depends on source data files remaining available.
-   Source cleanup or VACUUM can affect the availability of files needed
    by the shallow clone.
-   Confirm exact behavior and support for the platform/version.

  -----------------------------------------------------------------------
  Deep clone                          Shallow clone
  ----------------------------------- -----------------------------------
  Copies data files                   References source data files

  More independent                    Depends on source files

  More storage at creation            Lower immediate storage overhead

  Useful for isolated copies          Useful for fast test copies where
                                      dependency is acceptable
  -----------------------------------------------------------------------

------------------------------------------------------------------------

# 18. Change Data Feed

## 18.1 What is CDF?

**Change Data Feed (CDF)** exposes row-level changes made to a Delta
table between versions.

It can help downstream systems process only changed records rather than
repeatedly reading the full table.

Common change types include:

-   `insert`
-   `update_preimage`
-   `update_postimage`
-   `delete`

The exact metadata column names and usage should be checked for the
environment/version.

## 18.2 Enable Change Data Feed

Illustrative SQL:

``` sql
ALTER TABLE workspace.default.claims
SET TBLPROPERTIES (delta.enableChangeDataFeed = true);
```

CDF must be enabled for the relevant changes to be recorded. Do not
assume that enabling it later reconstructs every earlier row-level
change.

## 18.3 Read changes by version

Illustrative PySpark:

``` python
changes_df = (
    spark.read.format("delta")
    .option("readChangeFeed", "true")
    .option("startingVersion", 10)
    .option("endingVersion", 15)
    .table("workspace.default.claims")
)
```

The exact combination of table/path and reader options depends on the
API and runtime. Confirm syntax in the environment being used.

## 18.4 CDF use case

An insurance claims Silver table changes throughout the day:

-   New claim arrives.
-   Claim amount is corrected.
-   Claim status changes.
-   Invalid claim is deleted.

A downstream Gold process can use the change feed to identify what
changed and update affected aggregates.

## 18.5 CDF versus transaction history

  -----------------------------------------------------------------------
  Transaction history                 Change Data Feed
  ----------------------------------- -----------------------------------
  Describes table operations and      Exposes row-level changes
  commits                             

  Helps audit what operation occurred Helps process changed records

  Does not automatically provide all  Can expose insert, delete, and
  row-level before/after data         update images
  -----------------------------------------------------------------------

## 18.6 CDF versus CDC

-   **CDC** is the general idea of capturing changes from a source
    system.
-   **Delta CDF** is a Delta table capability for exposing changes
    committed to a Delta table.

CDF retention is subject to table history and data-file retention. Plan
downstream processing so it does not fall behind the available change
history.

------------------------------------------------------------------------

# 19. UniForm

UniForm refers to Delta's Universal Format capability, which can make
Delta table data interoperable with Iceberg readers through generated
metadata.

Conceptually:

-   Delta remains the table's primary format and transaction protocol.
-   UniForm can generate metadata for compatible Iceberg readers.
-   It can help different engines access shared data without maintaining
    a completely separate copy.

Important cautions:

-   Not every Iceberg feature or reader is necessarily compatible.
-   Compatibility depends on protocol versions, feature support, and
    reader implementation.
-   UniForm is not simply a command that converts every Delta table into
    a fully independent Iceberg table.
-   Confirm current platform requirements before enabling it.

------------------------------------------------------------------------

# 20. Small files and table optimization

## 20.1 Small-file problem

Distributed processing can produce many small output files, especially
when data is written frequently or with too many partitions.

Why small files hurt:

-   More file-open and metadata operations.
-   More scheduling overhead.
-   More work for query planning.
-   Inefficient scans when many tiny files must be processed.

## 20.2 OPTIMIZE

`OPTIMIZE` compacts data files into a more efficient layout.

``` sql
OPTIMIZE workspace.default.claims;
```

It is commonly used to reduce small-file overhead and improve query
performance.

Do not assume OPTIMIZE must run after every write. Frequency should be
based on workload, file growth, query patterns, and platform
capabilities.

------------------------------------------------------------------------

# 21. Partitioning, Z-Ordering, and Liquid Clustering

## 21.1 Partitioning

Partitioning organizes data into separate directory or logical
partitions based on column values.

Example: partition claims by claim year.

Benefits:

-   Queries filtering on partition columns may skip irrelevant
    partitions.
-   Can help with certain large, predictable workloads.

Risks:

-   Too many distinct partition values can create many small partitions.
-   Partitioning by a high-cardinality column is often a poor choice.
-   Partitioning is not automatically beneficial for every table.

## 21.2 Z-Ordering

Z-Ordering reorganizes data to colocate related values across one or
more columns, helping data skipping for filters on those columns.

Illustrative SQL:

``` sql
OPTIMIZE workspace.default.claims
ZORDER BY (hospital_id);
```

Z-Ordering is a data-layout optimization. It is not the same as SQL
`ORDER BY`, and it does not guarantee that query output is returned in
sorted order.

## 21.3 Data skipping

Delta can use file-level statistics to skip files that cannot contain
matching rows.

For example, if a query filters `claim_date` to a small range, file
statistics may show that some files contain only dates outside that
range. Those files can be skipped.

A good data layout and useful statistics improve the chance of skipping
irrelevant files.

## 21.4 Liquid Clustering

Liquid Clustering is a data-layout approach that organizes table data
around chosen clustering columns and can adapt as data changes.

Illustrative syntax (availability and exact syntax depend on runtime):

``` sql
CREATE TABLE workspace.default.claims_clustered (
    claim_id STRING,
    hospital_id STRING,
    claim_date DATE,
    claim_amount DECIMAL(12,2)
)
USING DELTA
CLUSTER BY (hospital_id, claim_date);
```

It is designed to reduce the need to manually manage traditional
partitioning and repeated Z-Ordering in supported environments.

Do not assume Liquid Clustering is available in every Delta deployment
or that it automatically replaces every partitioning strategy. Check the
runtime, protocol, and workload requirements.

## 21.5 Comparison

  -----------------------------------------------------------------------
  Technique               Main idea               Best understood as
  ----------------------- ----------------------- -----------------------
  Partitioning            Separate data by        Coarse data
                          partition-column values organization

  Z-Ordering              Colocate values in file Multi-column data
                          layout                  skipping optimization

  Liquid Clustering       Manage clustering       Adaptive clustering
                          layout around chosen    strategy
                          columns                 

  OPTIMIZE                Rewrite/compact files   File-layout maintenance
  -----------------------------------------------------------------------

------------------------------------------------------------------------

# 22. Auto compaction and Predictive Optimization

## 22.1 Auto compaction

Auto compaction can compact small files after writes in supported
environments. It reduces the need for a separate manually scheduled
compaction step in some workloads.

## 22.2 Predictive Optimization

Predictive Optimization is a Databricks capability that can automate
certain table maintenance decisions for supported managed tables and
configurations.

The precise operations, eligibility, and controls depend on the
Databricks product and runtime. Do not assume it applies to every
external table or every Delta deployment.

## 22.3 Manual versus automated optimization

  -----------------------------------------------------------------------
  Manual maintenance                  Automated maintenance
  ----------------------------------- -----------------------------------
  Engineer decides when and how to    Platform makes supported
  run maintenance                     maintenance decisions

  More direct control                 Less operational effort

  Requires monitoring and scheduling  Requires understanding eligibility,
                                      scope, and platform behavior
  -----------------------------------------------------------------------

------------------------------------------------------------------------

# 23. Healthcare claims Lakehouse example

This section connects the Delta Lake concepts to a practical insurance
claims pipeline.

## 23.1 Business scenario

A healthcare insurer receives claim data from multiple hospitals. The
data may contain:

-   New claims.
-   Duplicate claim submissions.
-   Corrected claim amounts.
-   Status changes.
-   Late-arriving updates.
-   Invalid patient or hospital identifiers.

The business needs reliable reporting on claim volume, claim cost,
hospital performance, and claim status.

## 23.2 Architecture

``` text
Hospital systems / Claims platform
              |
              v
         Ingestion
              |
              v
       BRONZE DELTA
  Raw claim source records
              |
              v
        SILVER DELTA
  Validate, standardize, deduplicate,
  resolve updates, enforce quality
              |
              v
         GOLD DELTA
  Claim facts and dimensions,
  hospital/monthly aggregates
              |
       +------+------+
       |             |
   BI reports    Downstream data
                 products / ML
```

## 23.3 Where Delta features fit

  -----------------------------------------------------------------------
  Requirement                         Delta capability or design
  ----------------------------------- -----------------------------------
  Reliable commits                    ACID transactions and transaction
                                      log

  Prevent unexpected columns          Schema enforcement

  Accept a planned new source field   Controlled schema evolution

  Update existing claim status        UPDATE or MERGE

  Insert new claims and update        MERGE
  existing claims                     

  Investigate an earlier table state  Time Travel

  Recover from an accidental table    RESTORE, if historical files remain
  change                              

  Process only changed rows           Change Data Feed
  downstream                          

  Reduce excessive small files        OPTIMIZE / supported automatic
                                      maintenance

  Improve selective filters           Data skipping and suitable
                                      clustering/layout
  -----------------------------------------------------------------------

## 23.4 Example MERGE business rule

Business key: `claim_id`.

-   If the claim already exists, update the status and amount according
    to the source's correction rules.
-   If it does not exist, insert it.
-   If the source contains multiple rows for the same claim, resolve the
    latest valid record before MERGE.
-   Do not delete target claims merely because they are absent from one
    incremental source batch.

This illustrates why data engineering requires business rules in
addition to syntax.

------------------------------------------------------------------------

# 24. Terminology clarification: Lakeflow and Lakebase

These names are related to the broader Databricks ecosystem but are not
synonyms for Delta Lake.

## 24.1 Delta Lake

A table format and transaction-management layer for reliable data-lake
tables.

## 24.2 Lakehouse

An architecture that combines data-lake flexibility with
data-warehouse-style management and analytics.

## 24.3 Lakeflow

**Lakeflow is Databricks' data engineering product family** for building
and operating data pipelines and workflows. It is associated with
capabilities for ingestion, transformation, orchestration, and pipeline
operations. The exact product names and packaging can evolve, so consult
current Databricks documentation for the latest terminology.

Lakeflow is not a storage format and does not replace Delta Lake.

## 24.4 Lakebase

**Lakebase is Databricks' managed PostgreSQL database offering** for
operational database workloads. It is conceptually different from a
Delta Lake analytical table.

Lakebase is not the same as a data lake, Lakehouse, or Delta Lake.

## 24.5 One-line distinction

  Term         What it is
  ------------ ---------------------------------------------------------
  Data lake    Flexible storage for files and data
  Delta Lake   Reliable table format and transaction layer
  Lakehouse    Overall data architecture
  Lakeflow     Databricks data engineering and pipeline product family
  Lakebase     Databricks managed PostgreSQL database offering

------------------------------------------------------------------------

# 25. Important comparisons

## 25.1 Data lake versus warehouse versus Lakehouse

  ------------------------------------------------------------------------
  Dimension         Data lake          Data warehouse    Lakehouse
  ----------------- ------------------ ----------------- -----------------
  Main purpose      Store varied data  Curated analytics Flexible storage
                                                         plus managed
                                                         analytics

  Data types        Structured,        Primarily         Broad data types
                    semi-structured,   structured        
                    unstructured                         

  Schema            Often applied      Usually strongly  Flexible with
                    during processing  modelled          table-level
                                                         controls

  Transactions      Not inherent to    Commonly          Supported through
                    plain files        supported         table layer such
                                                         as Delta

  Typical users     Data engineers,    BI and analytics  Multiple data and
                    data scientists    teams             analytics teams
  ------------------------------------------------------------------------

## 25.2 Delta Lake versus Parquet

-   Parquet is a columnar file format.
-   Delta Lake is a table format and transaction layer that commonly
    stores data in Parquet files.
-   Parquet alone does not provide Delta's transaction log, table
    history, or DML semantics.

## 25.3 Schema enforcement versus evolution

-   Enforcement protects the existing schema.
-   Evolution changes the schema in a controlled way.
-   Evolution should not be used as an excuse to accept unreviewed
    source changes.

## 25.4 UPDATE versus DELETE versus MERGE

  -----------------------------------------------------------------------
  Operation                           Purpose
  ----------------------------------- -----------------------------------
  UPDATE                              Change values in matched existing
                                      rows

  DELETE                              Remove matching rows from the
                                      current logical table

  MERGE                               Match source and target to perform
                                      conditional updates/inserts/deletes
  -----------------------------------------------------------------------

## 25.5 Time Travel versus RESTORE versus VACUUM

  -----------------------------------------------------------------------
  Feature                 Purpose                 Changes current table?
  ----------------------- ----------------------- -----------------------
  Time Travel             Read an earlier version No

  RESTORE                 Make an earlier version Yes, creates a new
                          current                 commit

  VACUUM                  Remove eligible         Does not restore data;
                          obsolete data files     can reduce historical
                                                  availability
  -----------------------------------------------------------------------

## 25.6 Deep clone versus shallow clone

-   Deep clone copies data files.
-   Shallow clone references source files.
-   Shallow clone is faster and lighter initially, but has a dependency
    on source-file availability.

## 25.7 CDF versus history

-   History tells you about commits and operations.
-   CDF exposes row-level changes for supported table versions.

## 25.8 Partitioning versus Z-Ordering versus Liquid Clustering

-   Partitioning separates data by partition values.
-   Z-Ordering reorganizes file layout to help data skipping.
-   Liquid Clustering provides a clustering strategy managed by
    supported Delta/Databricks environments.
-   OPTIMIZE performs file maintenance and can apply supported layout
    strategies.

------------------------------------------------------------------------

# 26. Interview preparation

## 26.1 Basic questions

### Q1. What is Delta Lake?

Delta Lake is an open table format and transaction-management layer that
adds ACID transactions, schema enforcement, schema evolution, DML
operations, and version history to data stored in a data lake. It
commonly stores the actual data in Parquet files and tracks table
changes in `_delta_log`.

### Q2. What is the difference between Delta Lake and a Lakehouse?

Delta Lake is a technology for reliable tables. A Lakehouse is the
overall architecture that combines data-lake storage flexibility with
data-warehouse-style management and analytics.

### Q3. Why does Delta Lake use a transaction log?

The transaction log records committed table changes and identifies which
files belong to each table version. It enables consistent snapshots,
transaction coordination, and historical reads.

### Q4. Does Parquet provide ACID transactions?

Parquet is a columnar file format. It does not by itself provide the
Delta transaction log and table-level ACID management.

### Q5. What is schema enforcement?

It checks incoming data against the table's schema and rejects
incompatible writes, helping protect table consistency.

## 26.2 Intermediate questions

### Q6. Explain optimistic concurrency control.

A writer reads a snapshot, prepares its changes, and validates the
transaction at commit time. If a conflicting concurrent change is
detected, the commit can fail and the operation may need to be retried
or reconciled.

### Q7. What is the difference between schema enforcement and schema evolution?

Enforcement protects the existing schema. Evolution allows approved
schema changes, such as adding a new column, under supported rules.

### Q8. Explain MERGE with a real example.

A daily claims feed contains both new claims and corrections to existing
claims. MERGE matches rows by `claim_id`, updates matched records, and
inserts new ones. The source should be deduplicated or otherwise
resolved so that a target key does not match multiple ambiguous source
rows.

### Q9. What is Time Travel?

Time Travel reads an earlier committed table version. It is useful for
audits, comparisons, and investigating accidental changes, as long as
required historical files remain available.

### Q10. What is VACUUM?

VACUUM removes eligible obsolete data files that are no longer
referenced by the current table snapshot and are beyond the retention
threshold. It can affect the ability to read older versions.

## 26.3 Advanced questions

### Q11. What are deletion vectors?

Deletion vectors record row-level deletions logically so supported
operations can avoid rewriting an entire data file immediately. Physical
bytes may remain until later maintenance and cleanup.

### Q12. What is Change Data Feed?

CDF exposes row-level changes committed to a Delta table, including
inserts, deletes, and update preimages/postimages where supported.
Downstream pipelines can use it to process incremental changes.

### Q13. What is the difference between CDF and CDC?

CDC is the broad concept of capturing changes from a source system.
Delta CDF is a feature that exposes changes made to a Delta table.

### Q14. Why do small files hurt performance?

They increase file-open, metadata, scheduling, and query-planning
overhead. Compaction with OPTIMIZE or supported automatic maintenance
can reduce the problem.

### Q15. What is the difference between Z-Ordering and SQL ORDER BY?

Z-Ordering reorganizes data files to improve data skipping. SQL ORDER BY
sorts query output. Z-Ordering does not guarantee sorted query results.

## 26.4 Scenario-based questions

### Q16. A source adds a new column. What do you do?

First determine whether the new field is expected and whether downstream
consumers can support it. Validate the data type and business meaning.
If approved, use a controlled schema-evolution approach and test
downstream transformations. Do not automatically accept every new field.

### Q17. A job accidentally changes claim statuses. How do you investigate?

Inspect `DESCRIBE HISTORY`, identify the relevant commit, and use Time
Travel to compare the current data with an earlier version. If the
previous state should become current, consider RESTORE after validating
the impact and ensuring the required historical files still exist.

### Q18. A table query is slow because it contains many tiny files. What do you investigate?

Inspect file count, file sizes, write frequency, partitioning, and query
filters. Consider OPTIMIZE or supported automatic compaction. Check
whether the data layout and statistics support data skipping.

### Q19. A downstream job needs only changed claims. What can you use?

Use Change Data Feed if it is enabled, supported, and the required
versions remain within retention. Define how the consumer tracks its
last processed version and handles retries.

### Q20. A shallow clone suddenly cannot read its data. What might have happened?

A shallow clone references source data files. If the source's obsolete
files were removed by maintenance or VACUUM, files needed by the clone
may no longer be available. Use deep clone when an independent data copy
is required.

## 26.5 A strong interview explanation

**Question: How have you used Delta Lake in a data engineering
project?**

A clear answer structure:

1.  Explain the business pipeline.
2.  Explain the Bronze, Silver, and Gold tables.
3.  Explain why Delta was selected over plain Parquet files.
4.  Describe schema enforcement and controlled evolution.
5.  Describe incremental processing using MERGE or another appropriate
    method.
6.  Explain how you handle duplicates and late-arriving updates.
7.  Describe how you investigate failures using table history and Time
    Travel.
8.  Explain how you maintain table performance and retention.

Only describe implementation details you have actually built or tested.
Do not claim production experience with a feature just because you
studied it.

------------------------------------------------------------------------

# 27. Common mistakes and troubleshooting

  -----------------------------------------------------------------------
  Mistake                 Why it is a problem     Better approach
  ----------------------- ----------------------- -----------------------
  Treating every Parquet  A Delta table requires  Confirm the table
  folder as a Delta table valid Delta metadata    format and location
                          and transaction log     

  Assuming all files in a The log defines the     Read through a
  Delta directory are     current snapshot        Delta-aware engine
  active                                          

  Using overwrite without Can replace existing    Confirm full
  checking impact         data                    replacement is intended

  Enabling schema         Can silently expand     Review source changes
  evolution for every     schemas                 and approve evolution
  write                                           

  MERGE with duplicate    Can create ambiguous    Deduplicate or resolve
  source keys             matches or fail         source records first

  Treating DELETE as      Old bytes may remain    Understand deletion
  immediate physical                              vectors, retention, and
  erasure                                         VACUUM

  Running VACUUM with an  Can remove files needed Follow retention and
  unsafe retention        for historical reads    safety guidance

  Assuming Time Travel is Historical files can be Align retention with
  permanent               removed                 recovery requirements

  Assuming shallow clone  It can depend on source Use deep clone when
  is independent          files                   independence is
                                                  required

  Over-partitioning       Can create many small   Choose partition
                          files                   columns based on
                                                  workload and
                                                  cardinality

  Confusing Z-Ordering    It is a layout          Use SQL ORDER BY when
  with sorting            optimization, not       ordered output is
                          output ordering         required

  Assuming all engines    Protocol features may   Verify reader and
  support every feature   limit compatibility     writer compatibility
  -----------------------------------------------------------------------

------------------------------------------------------------------------

# 28. Final revision sheet

## 28.1 Key definitions

-   **Data lake:** Flexible storage for data in different formats.
-   **Data warehouse:** Curated data platform for analytics and
    reporting.
-   **Lakehouse:** Architecture combining data-lake flexibility with
    warehouse-style capabilities.
-   **Delta Lake:** Open table format and transaction-management layer.
-   **Parquet:** Columnar data file format.
-   **Transaction log:** Ordered record of Delta table commits and
    actions.
-   **ACID:** Atomicity, Consistency, Isolation, Durability.
-   **Schema enforcement:** Validate incoming writes against the table
    schema.
-   **Schema evolution:** Controlled modification of the table schema.
-   **MERGE:** Match source and target to apply conditional changes.
-   **Time Travel:** Read an earlier table version.
-   **RESTORE:** Commit a change that returns the table to an earlier
    state.
-   **VACUUM:** Remove eligible obsolete data files.
-   **CDF:** Row-level change feed for a Delta table.
-   **Deletion vector:** Metadata identifying logically deleted rows.
-   **Z-Ordering:** Data-layout optimization for data skipping.
-   **Liquid Clustering:** Supported clustering strategy for organizing
    table data.
-   **Lakeflow:** Databricks data engineering and pipeline product
    family.
-   **Lakebase:** Databricks managed PostgreSQL database offering.

## 28.2 Essential mental model

``` text
Lakehouse = Architecture
Delta Lake = Table format + transaction management
Parquet = Common physical data file format
_delta_log = Table version and transaction record
Spark = Distributed processing engine
Databricks = Platform integrating data and AI capabilities
```

## 28.3 Essential commands

``` sql
-- Create a Delta table
CREATE TABLE catalog.schema.table_name (
  id STRING,
  amount DECIMAL(12,2)
)
USING DELTA;

-- Inspect schema
DESCRIBE TABLE catalog.schema.table_name;

-- Inspect table details
DESCRIBE DETAIL catalog.schema.table_name;

-- Inspect commits
DESCRIBE HISTORY catalog.schema.table_name;

-- Update a row
UPDATE catalog.schema.table_name
SET amount = 100
WHERE id = 'A1';

-- Delete a row
DELETE FROM catalog.schema.table_name
WHERE id = 'A1';

-- Read an earlier version
SELECT *
FROM catalog.schema.table_name VERSION AS OF 3;

-- Restore an earlier version
RESTORE TABLE catalog.schema.table_name TO VERSION AS OF 3;

-- Compact files
OPTIMIZE catalog.schema.table_name;

-- Remove eligible obsolete files (under the configured retention rules)
VACUUM catalog.schema.table_name;
```

## 28.4 Revision sequence

Study in this order:

1.  Data lake versus warehouse.
2.  Lakehouse architecture.
3.  Parquet versus Delta.
4.  Delta table directory and `_delta_log`.
5.  ACID and optimistic concurrency.
6.  Table creation and managed/external tables.
7.  Schema enforcement and evolution.
8.  INSERT, UPDATE, DELETE, and MERGE.
9.  Deletion vectors and column mapping.
10. History, Time Travel, and RESTORE.
11. VACUUM and retention.
12. Deep and shallow clone.
13. CDF and incremental downstream processing.
14. UniForm.
15. Small files, OPTIMIZE, data skipping.
16. Partitioning, Z-Ordering, Liquid Clustering.
17. Auto compaction and Predictive Optimization.
18. Apply every concept to a Bronze/Silver/Gold claims pipeline.

------------------------------------------------------------------------

# 29. Knowledge-check questions

Try answering these without looking at the notes.

1.  What problem does Delta Lake solve that Parquet alone does not?
2.  What is the difference between a data lake and a Lakehouse?
3.  What two major components make up a typical Delta table?
4.  Why is `_delta_log` important?
5.  What does ACID stand for?
6.  What happens during optimistic concurrency control?
7.  What is the difference between schema enforcement and schema
    evolution?
8.  When would you use MERGE instead of INSERT?
9.  Why should the source be deduplicated before MERGE?
10. Does a DELETE always physically erase the row bytes immediately?
11. What is the difference between Time Travel and RESTORE?
12. Why can VACUUM affect historical queries?
13. How does a shallow clone differ from a deep clone?
14. What does Change Data Feed provide?
15. How is CDF different from transaction history?
16. Why do small files reduce performance?
17. What is the difference between partitioning and Z-Ordering?
18. Does Z-Ordering guarantee sorted query output?
19. What is Liquid Clustering intended to improve?
20. Explain the difference between Delta Lake, Lakehouse, Lakeflow, and
    Lakebase.

## Suggested self-assessment

-   **Beginner:** You can define the concepts and explain the basic
    architecture.
-   **Intermediate:** You can choose the right feature for a pipeline
    scenario and explain the trade-offs.
-   **Interview-ready:** You can explain transaction behavior, retention
    risks, incremental processing, compatibility, and production
    troubleshooting without relying on memorized definitions.

------------------------------------------------------------------------

# 30. Topics requiring separate study

The transcript's Delta Lake coverage should not be mistaken for a
complete course on every part of modern data engineering. Study these
separately when relevant:

-   Dedicated Lakeflow product capabilities and current naming.
-   Lakebase architecture, PostgreSQL operations, and integration
    patterns.
-   Spark execution internals, query plans, shuffles, and distributed
    performance.
-   Complete SCD Type 1 and Type 2 implementation patterns.
-   CDC ingestion from operational databases.
-   Structured Streaming checkpointing, watermarks, and exactly-once
    design.
-   Unity Catalog permissions, governance, lineage, and security.
-   CI/CD and deployment practices for Databricks projects.
-   Production monitoring, alerting, data-quality frameworks, and
    recovery design.

**Version caution:** Delta Lake and Databricks capabilities evolve. SQL
syntax, feature availability, protocol requirements, and operational
behavior can vary by Delta version, Databricks Runtime, table type, and
enabled features. Validate examples in the actual target environment
before using them in production.

------------------------------------------------------------------------

## End of notes
