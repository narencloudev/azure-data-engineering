# **Delta Lake – Story-Based Revision Notes**

**One continuous story | Simple meaning | Example | Expected output | Important interview points**

- **Story:** Imagine CareSync is a healthcare company that receives patient, hospital, insurance and claim data from multiple systems.
- Every day, thousands of new claims arrive. Existing claims get updated, some get cancelled, and reports must show accurate information.
- We will follow how CareSync uses Delta Lake to manage this data.

*These notes cover the concepts discussed in your uploaded Delta Lake course. The examples are simplified for revision, not a practical implementation guide.*&#x20;

Pasted text(20261222-110559).txt



## **1. Data Warehouse vs Data Lake vs Lakehouse**

Imagine CareSync wants to store all its healthcare data.

### **Data Warehouse**

- **Meaning:** A structured storage system designed for reporting and analytics.
- **Story:** CareSync stores cleaned claim data in fact and dimension tables.
- **Example:**
  - Fact table: claim amount, payment amount, claim count.
  - Dimension tables: patient, hospital, insurance provider.
- **Output:** Structured data that reporting tools can query efficiently.

### **Data Lake**

- **Meaning:** A storage system that can hold structured, semi-structured and unstructured data.
- **Story:** CareSync receives CSV claim files, JSON API responses, Parquet files and medical documents.
- **Example:** Store all these files in cloud storage such as ADLS Gen2.
- **Output:** One central location for different types and volumes of data.

### **Lakehouse**

- **Meaning:** Combines the flexibility of a data lake with the management and analytical capabilities associated with a data warehouse.
- **Story:** CareSync wants to keep data in cloud storage while also supporting reliable tables, updates and reporting.
- **Solution:** Lakehouse architecture with Delta Lake.
- **Output:** Data can be stored in the lake and managed as reliable tables.

**Important points**

- Data warehouse → structured, analytical data.
- Data lake → flexible storage for different data formats.
- Lakehouse → combines capabilities of both.
- Delta Lake is a table format and transaction-management layer that helps enable a lakehouse.

## **2. Why Delta Lake?**

Before Delta Lake, CareSync stored claim data as ordinary Parquet files.

But problems appeared:

- Two pipelines wrote data simultaneously and could create inconsistent results.
- New columns arrived from the source, causing schema mismatches.
- The team could not easily track table versions.
- Correcting bad data and recovering an earlier table state was difficult.

**Meaning:** Delta Lake adds transaction management, schema controls, versioning and other table-management capabilities on top of data files.

**Example**

- CareSync has a claim table with 100 records.
- A pipeline updates 10 records and inserts 5 new records.
- Delta Lake manages the changes as a transaction.

**Expected output**

- Updated records are visible.
- New records are visible.
- The table has a consistent committed state.

**Important points**

- ACID transactions.
- Schema enforcement and evolution.
- Time travel.
- Batch and streaming support.
- Change Data Feed.
- File and query optimizations.

Pasted text(20261222-110559).txt

## **3. Delta Lake Architecture**

Imagine CareSync stores claim data in ADLS Gen2.

The actual data files remain in cloud storage. Delta Lake manages how those files represent a table.

**CareSync cloud storage (ADLS Gen2)**

Physical storage location

**Parquet files**

Actual claim records and column values

**\_delta_log**

Transaction history and table metadata

**Delta table**

A reliable, transaction-managed table

### **Parquet files**

- **Meaning:** Store the actual data in columnar format.
- **Story:** Claim IDs, patient IDs, amounts and statuses are stored in Parquet files.
- **Example:** `part-0001.parquet`
- **Output:** Physical data records.

### **Delta Log (**`_delta_log`**)**

- **Meaning:** Maintains transaction information and metadata about the table.
- **Story:** When CareSync inserts or updates claims, Delta Lake records the transaction in the log.
- **Example:** A transaction adds new files and removes old files from the active table state.
- **Output:** A new committed table version.

**Important points**

- Delta Lake does not replace cloud storage.
- Parquet stores the actual data.
- `_delta_log` tracks how the table is managed.
- A Delta table is not simply a Parquet file.
- A Delta table consists of data files plus transaction-log information.

Pasted text(20261222-110559).txt

## **4. ACID Transactions**

Imagine two CareSync pipelines try to update the same claim table.

Delta Lake uses ACID properties to manage reliable transactions.

| Property    | Simple meaning                         | CareSync example                                     |
| ----------- | -------------------------------------- | ---------------------------------------------------- |
| Atomicity   | All or nothing                         | Claim update succeeds completely or does not commit  |
| Consistency | Valid state is maintained              | Table follows its defined rules                      |
| Isolation   | Concurrent transactions are controlled | Two writes do not expose a partially committed state |
| Durability  | Committed data persists                | A successful transaction remains saved               |

**Expected output**

- An incomplete transaction is not treated as a committed table update.
- Readers see a consistent committed version.

**Important interview point**

- Delta Lake uses the transaction log to manage atomic commits and table consistency.
- A data file existing in storage does not automatically mean it belongs to the committed table state.

Pasted text(20261222-110559).txt

## **5. Creating Delta Tables**

CareSync wants to create a table to store claim information.

### **SQL API**

**Meaning:** Create and manage Delta tables using SQL commands.

```
CREATE TABLE caresync.claims (
    claim_id STRING,
    patient_id STRING,
    claim_amount DECIMAL(10,2),
    status STRING
)
USING DELTA;
```

**Expected output**

| claim_id      | patient_id | claim_amount | status |
| ------------- | ---------- | ------------ | ------ |
| Table created |            |              |        |

- `USING DELTA` identifies the table format.
- In Databricks, Delta is the default format for tables in many configurations, so explicitly specifying it is optional in those cases.

### **Delta API**

**Meaning:** Use the Delta Lake Python API to create and manage Delta tables programmatically.

```
from delta.tables import DeltaTableDeltaTable.createIfNotExists(spark) \    .tableName("caresync.claims_api") \    .addColumn("claim_id", "STRING") \    .addColumn("patient_id", "STRING") \    .execute()
```

**Expected output**

\- A Delta table named `caresync.claims_api` is created if it does not already exist.

**Important points**

- SQL API → SQL-based table operations.
- Delta API → programmatic Delta table operations.
- `spark` represents the Spark session.
- `createIfNotExists()` avoids creating a duplicate table when it already exists.

Pasted text(20261222-110559).txt

## **6. Managed Tables and Storage**

CareSync creates a table and asks: where is the actual data stored?

### **Managed table**

- **Meaning:** Databricks manages both the table metadata and its managed storage location.
- **Story:** CareSync creates a managed claims table without specifying a custom location.
- **Output:** Databricks selects the managed storage location.

### **External table**

- **Meaning:** The data is stored at a location managed outside the table's managed storage lifecycle.
- **Story:** CareSync already has claim files in a specific cloud storage location and registers a table over that data.
- **Output:** The table points to the specified storage location.

**Important points**

- Table metadata is managed through the catalog.
- Managed and external tables differ in storage ownership and lifecycle.
- Dropping a managed table can remove its underlying data after the applicable retention behavior.
- Dropping an external table generally removes its metadata, not the external data files.

## **7. Constraints**

CareSync wants to prevent invalid claim records.

**Meaning:** Constraints define rules that data must follow.

| Constraint | Meaning                                                       | Example           |
| ---------- | ------------------------------------------------------------- | ----------------- |
| NOT NULL   | Value cannot be null                                          | claim_id          |
| CHECK      | Value must satisfy a condition                                | claim_amount >= 0 |
| UNIQUE     | Values must be unique in systems that support this constraint | email             |

Example:

```
CREATE TABLE caresync.claims (
    claim_id STRING NOT NULL,
    claim_amount DECIMAL(10,2),
    CONSTRAINT valid_amount
        CHECK (claim_amount >= 0)
);
```

**Expected output**

- A valid claim amount is accepted.
- A negative claim amount violates the check constraint.

**Important point**

- Delta Lake supports `NOT NULL` and `CHECK` constraints.
- Do not assume traditional database `PRIMARY KEY` or `UNIQUE` enforcement is automatically available in every Delta table environment.

Pasted text(20261222-110559).txt

## **8. Generated Columns and Identity Columns**

CareSync wants to generate values automatically instead of receiving every value from the source.

### **Generated column**

- **Meaning:** A column whose value is calculated from another column or expression.
- **Example:** Calculate a tax amount from the claim amount.

```
CREATE TABLE caresync.claim_tax (
    claim_id STRING,
    claim_amount DECIMAL(10,2),
    tax_amount DECIMAL(10,2)
        GENERATED ALWAYS AS (claim_amount * 0.10)
);
```

**Expected output**

| claim_id | claim_amount | tax_amount |
| -------- | ------------ | ---------- |
| CL101    | 1000         | 100        |

### **Identity column**

- **Meaning:** Automatically generates numeric identity values for new records.
- **Story:** CareSync wants an internal numeric key for its claim records.

Illustrative syntax:

```
id BIGINT GENERATED ALWAYS AS IDENTITY
```

**Expected output**

| id | claim_id |
| -- | -------- |
| 1  | CL101    |
| 2  | CL102    |
| 3  | CL103    |

**Important points**

- Generated columns calculate values from expressions.
- Identity columns generate numeric identifiers.
- Identity column support and restrictions depend on the Delta Lake/Databricks runtime and execution environment.
- Identity columns should not be confused with source-system business keys.

Pasted text(20261222-110559).txt

## **9. Insert, Update and Delete**

CareSync receives claim records and needs to modify the Delta table.

### **INSERT**

\- **Meaning:** Add new records.

```
INSERT INTO caresync.claims
VALUES ('CL101', 'P101', 5000, 'Approved');
```

**Output:** CL101 is added to the table.

### **UPDATE**

\- **Meaning:** Modify existing records.

```
UPDATE caresync.claims
SET status = 'Paid'
WHERE claim_id = 'CL101';
```

**Output:** CL101 status changes from Approved to Paid.

### **DELETE**

\- **Meaning:** Remove matching records from the current table state.

```
DELETE FROM caresync.claims
WHERE claim_id = 'CL101';
```

**Output:** CL101 no longer appears in the current table query.

**Important point**

- Delta Lake records these changes as transactions.
- Deleting a record from the current table does not necessarily mean its old physical data file is immediately removed.

## **10. UPSERT – MERGE**

CareSync receives another batch:

| claim_id | claim_amount | status   |
| -------- | ------------ | -------- |
| CL101    | 6000         | Paid     |
| CL103    | 3000         | Approved |

The existing table already contains CL101 and CL102.

CareSync needs to update CL101 and insert CL103 without creating a duplicate CL101.

**Meaning:** UPSERT combines UPDATE and INSERT.

**SQL syntax**

```
MERGE INTO caresync.claims AS target
USING caresync.new_claims AS source
ON target.claim_id = source.claim_id

WHEN MATCHED THEN
  UPDATE SET *

WHEN NOT MATCHED THEN
  INSERT *;
```

**Expected output**

| claim_id | claim_amount    | status          |
| -------- | --------------- | --------------- |
| CL101    | 6000            | Paid            |
| CL102    | Existing amount | Existing status |
| CL103    | 3000            | Approved        |

**Important points**

- `WHEN MATCHED` → matching record is updated.
- `WHEN NOT MATCHED` → new record is inserted.
- Matching is based on the `ON` condition.
- MERGE is important for incremental loading and SCD Type 1 processing.
- The source should be deduplicated where necessary so multiple source rows do not create ambiguous updates.

Pasted text(20261222-110559).txt

## **11. Schema Enforcement**

CareSync's existing table contains:

`claim_id, patient_id, claim_amount`

But a new source file contains:

`claim_id, patient_id, claim_amount, hospital_id`

**Meaning:** Schema enforcement checks whether incoming data matches the target table's schema.

- Existing table expects three columns.
- Incoming data has an additional column.
- Without an allowed schema change, the write can fail.

**Expected output**

Schema mismatch

\- The write is rejected instead of silently accepting an unexpected schema.

**Important point**

- Schema enforcement protects the table from unintended structural changes.
- It helps maintain consistent data structures across pipeline runs.

Pasted text(20261222-110559).txt

## **12. Schema Evolution**

CareSync decides that `hospital_id` should become part of the claims table.

**Meaning:** Schema evolution allows the table schema to change when new columns are introduced.

**Example – PySpark**

```
df.write \  .format("delta") \  .option("mergeSchema", "true") \  .mode("append") \  .saveAsTable("caresync.claims")
```

**Expected output**

Before:

| claim_id | patient_id | claim_amount |
| -------- | ---------- | ------------ |
| CL101    | P101       | 5000         |

After:

| claim_id | patient_id | claim_amount | hospital_id |
| -------- | ---------- | ------------ | ----------- |
| CL101    | P101       | 5000         | NULL        |
| CL102    | P102       | 3000         | H02         |

- Existing rows can show `NULL` for the newly added column.
- New incoming rows can populate `hospital_id`.

**Important points**

- Schema enforcement → rejects unexpected schema changes.
- Schema evolution → permits supported schema changes.
- `mergeSchema` is used for supported schema merging during writes.
- `overwriteSchema` is used in applicable overwrite operations when replacing a table schema.
- Do not enable schema evolution blindly; source changes should be reviewed.

Pasted text(20261222-110559).txt

## **13. Column Mapping**

CareSync wants to rename `name` to `patient_name`.

**Meaning:** Column mapping allows logical column names to differ from the physical column names stored in the underlying data files.

**Example**

```
ALTER TABLE caresync.claims
RENAME COLUMN name TO patient_name;
```

**Expected output**

Before:

| name |
| ---- |
| Ravi |

After:

| patient_name |
| ------------ |
| Ravi         |

**Important points**

- Column mapping helps support metadata-level column renaming.
- It can avoid rewriting all physical data files just to rename a column.
- The required column-mapping configuration and protocol compatibility depend on the table and runtime.
- Logical schema name and physical file name can differ.

Pasted text(20261222-110559).txt

## **14. Data Versioning and Time Travel**

CareSync accidentally updates the wrong claim amount.

It needs to investigate what the table looked like before the update.

### **Data versioning**

- **Meaning:** Every committed transaction creates a new version of the Delta table.
- **Story:** CareSync inserts claims, updates a claim and then deletes a record.
- **Output:** The table has a history of committed versions.

```
DESCRIBE HISTORY caresync.claims;
```

Example output:

| version | operation |
| ------- | --------- |
| 0       | WRITE     |
| 1       | WRITE     |
| 2       | UPDATE    |
| 3       | DELETE    |

### **Time travel**

\- **Meaning:** Read an older version of the table without changing the current table state.

```
SELECT *
FROM caresync.claims VERSION AS OF 1;
```

Or:

```
SELECT *
FROM caresync.claims
TIMESTAMP AS OF '2026-12-20 10:00:00';
```

**Expected output**

- The query returns the data as it existed at the specified version or timestamp.
- The current table is not changed by the SELECT query.

### **RESTORE**

\- **Meaning:** Change the current table state back to an earlier version.

```
RESTORE TABLE caresync.claims
TO VERSION AS OF 1;
```

**Expected output**

- The current table is restored to the selected historical state.
- The restore operation itself creates a new table version.

**Important points**

- `DESCRIBE HISTORY` → view transaction history.
- `VERSION AS OF` → read an older version.
- `TIMESTAMP AS OF` → read data from a historical timestamp.
- `RESTORE` → restore the current table state.
- Time travel depends on the required historical files still being available.



Pasted text(20261222-110559).txt

Pasted text(20261222-110559).txt



## **15. VACUUM**

CareSync has updated and deleted claim records over several months.

Old Parquet files may no longer be required by the current table version.

**Meaning:** VACUUM physically removes eligible old, unreferenced data files.

```
VACUUM caresync.claims;
```

**Expected output**

- Eligible old files are removed from storage.
- The current table data remains available.

**Important points**

- UPDATE and DELETE do not necessarily physically remove old files immediately.
- VACUUM is a storage-cleanup operation.
- The commonly used default retention threshold is seven days, subject to configuration and platform behavior.
- Never use a zero-hour retention period casually.
- Removing old files can make historical versions unavailable for time travel.

Pasted text(20261222-110559).txt

## **16. Deep Clone and Shallow Clone**

CareSync wants to create a copy of its claims table for testing.

### **Deep clone**

- **Meaning:** Copies the table data and metadata.
- **Story:** CareSync wants an independent copy for testing.
- **Output:** The cloned table has its own copied data.

```
CREATE TABLE caresync.claims_backup
DEEP CLONE caresync.claims;
```

### **Shallow clone**

- **Meaning:** Copies the table metadata and references the source data files rather than copying all the data.
- **Story:** CareSync wants a quick copy for temporary analysis.
- **Output:** A new table is created that references the source files.

```
CREATE TABLE caresync.claims_test
SHALLOW CLONE caresync.claims;
```

**Important points**

| Deep clone               | Shallow clone                               |
| ------------------------ | ------------------------------------------- |
| Copies data and metadata | Copies metadata and references source files |
| Independent data copy    | Depends on source files remaining available |
| More storage required    | Usually faster and cheaper to create        |

- Clone syntax and supported table types depend on the platform.
- A shallow clone can become unusable if the referenced source files are removed.



Pasted text(20261222-110559).txt

Pasted text(20261222-110559).txt



## **17. Change Data Feed (CDF)**

CareSync does not want to process the entire claims table every time a few records change.

It wants to identify only inserted, updated and deleted records.

**Meaning:** Change Data Feed tracks row-level changes made to a Delta table.

### **Enable CDF**

```
ALTER TABLE caresync.claims
SET TBLPROPERTIES (
  delta.enableChangeDataFeed = true
);
```

### **Read changes**

```
changes_df = (    spark.read    .format("delta")    .option("readChangeFeed", "true")    .option("startingVersion", 1)    .table("caresync.claims"))
```

**Expected output**

| claim_id | status   | \_change_type    |
| -------- | -------- | ---------------- |
| CL101    | Paid     | update_postimage |
| CL102    | Approved | insert           |
| CL103    | NULL     | delete           |

**Important points**

- CDF captures row-level changes.
- Common change types include `insert`, `delete`, `update_preimage` and `update_postimage`.
- It can be read using batch and streaming APIs.
- Useful for incremental processing, downstream Silver/Gold updates and audit use cases.
- CDF must be enabled before the changes you want to capture.



Pasted text(20261222-110559).txt

Pasted text(20261222-110559).txt



## **18. Deletion Vectors**

CareSync updates a few claim records in a large Parquet file.

Traditionally, changing records in a Parquet file can require rewriting data files.

**Meaning:** Deletion vectors allow Delta Lake to mark rows as removed without immediately rewriting the entire underlying Parquet file.

**Story**

- One Parquet file contains 1,000 claim records.
- CareSync deletes 10 records.
- Instead of immediately rewriting the whole file, deletion information can be stored separately.

**Expected output**

- Deleted records are excluded from normal table queries.
- The original physical file may remain until a later rewrite or cleanup operation.

**Important points**

- Deletion vectors help reduce the cost of certain UPDATE and DELETE operations.
- They are a table feature and require compatible readers and writers.
- They are not the same as VACUUM.
- OPTIMIZE can rewrite files and materialize changes.

Pasted text(20261222-110559).txt

## **19. OPTIMIZE – Small File Problem**

CareSync receives small claim batches every few minutes.

Each batch creates additional small Parquet files.

**Problem:** Reading many small files can increase query overhead.

**Meaning:** OPTIMIZE reorganizes data files, commonly by compacting smaller files into fewer, larger files.

```
OPTIMIZE caresync.claims;
```

**Expected output**

Before:

Many small files

F1

F2

F3

F4

F5

F6

After:

Fewer compacted files

F1

F2

**Important points**

- OPTIMIZE improves file layout.
- It reduces small-file overhead.
- It can improve query performance.
- It creates a new table version when it commits changes.
- It is different from VACUUM: OPTIMIZE reorganizes data; VACUUM removes eligible old files.

Pasted text(20261222-110559).txt

## **20. Z-ORDER**

CareSync frequently searches claims using `patient_id`.

**Meaning:** Z-Ordering colocates related data values to improve data skipping for queries.

```
OPTIMIZE caresync.claims
ZORDER BY (patient_id);
```

**Story**

- A query searches for patient P101.
- Delta Lake can use file statistics and data layout to avoid reading files that cannot contain P101.
- Less unnecessary data is scanned.

**Expected output**

- The query can scan fewer files.
- Performance may improve for suitable filtering patterns.

**Important points**

- Z-Ordering is a data-layout optimization.
- It works with data skipping.
- Choose columns based on common filtering conditions.
- It is not the same as sorting every row globally.
- Z-Ordering and liquid clustering are different approaches.

Pasted text(20261222-110559).txt

## **21. Liquid Clustering**

CareSync has a large claims table and frequently queries by `patient_id` and `hospital_id`.

Traditional partitioning may not be suitable for every query pattern.

**Meaning:** Liquid clustering organizes data dynamically around selected clustering columns.

### **Create a table with clustering**

```
CREATE TABLE caresync.claims_clustered (
    claim_id STRING,
    patient_id STRING,
    hospital_id STRING
)
CLUSTER BY (patient_id, hospital_id);
```

### **Alter an existing table**

```
ALTER TABLE caresync.claims
CLUSTER BY (patient_id);
```

**Expected output**

- The table has clustering columns defined.
- Data layout can be optimized around those columns as supported by the platform.

**Important points**

- Liquid clustering is designed to provide flexible data organization.
- Clustering columns should reflect common query filters.
- Clustering is not the same as traditional static partitioning.
- `CLUSTER BY AUTO` is available in supported Databricks environments.
- Clustering configuration and actual data reorganization are separate considerations.



Pasted text(20261222-110559).txt

Pasted text(20261222-110559).txt



## **22. Auto Compaction**

CareSync receives frequent small claim batches.

It wants to reduce the number of small files without relying only on manually scheduled OPTIMIZE operations.

**Meaning:** Auto compaction automatically combines eligible small files after writes.

**Example table property**

```
ALTER TABLE caresync.claims
SET TBLPROPERTIES (
  'delta.autoOptimize.autoCompact' = 'true'
);
```

**Expected output**

- Eligible small files can be compacted automatically after writes.
- The number of small files can be reduced.

**Important points**

- Auto compaction helps manage small files.
- It is different from manually running OPTIMIZE.
- Exact availability and behavior depend on the Databricks environment and table configuration.

## **23. Batch and Streaming with Delta Lake**

CareSync receives data in two ways:

- Batch: A hospital sends a file containing 10,000 claims every night.
- Streaming: An application continuously sends claim status events.

**Meaning:** Delta Lake supports both batch and streaming workloads over Delta tables.

**Batch example**

```
df = spark.read.format("delta") \    .table("caresync.claims")
```

**Streaming example**

```
stream_df = spark.readStream \    .format("delta") \    .table("caresync.claims")
```

**Expected output**

- Batch → reads the available table data as a bounded dataset.
- Streaming → processes new table changes as a stream, subject to supported source and runtime behavior.

**Important points**

- Batch processing handles bounded data.
- Streaming processing handles continuously arriving data.
- Delta Lake provides a common table format for both.
- Streaming reads and writes have additional checkpointing and operational considerations.

Pasted text(20261222-110559).txt

## **24. Table Utility Commands**

CareSync's data engineer needs to inspect the claims table before troubleshooting a pipeline.

| Command              | Meaning                            | Purpose                                              |
| -------------------- | ---------------------------------- | ---------------------------------------------------- |
| `DESCRIBE`           | Shows table columns and types      | Understand schema                                    |
| `DESCRIBE EXTENDED`  | Shows additional table information | Inspect metadata                                     |
| `DESCRIBE DETAIL`    | Shows detailed table information   | Inspect location, format, files and other properties |
| `DESCRIBE HISTORY`   | Shows table versions               | Review transactions                                  |
| `SHOW TBLPROPERTIES` | Shows table properties             | Inspect configuration                                |
| `RESTORE`            | Restores an earlier version        | Recover table state                                  |
| `VACUUM`             | Removes eligible old files         | Storage cleanup                                      |
| `OPTIMIZE`           | Reorganizes files                  | Improve layout                                       |

Examples:

```
DESCRIBE caresync.claims;

DESCRIBE DETAIL caresync.claims;

DESCRIBE HISTORY caresync.claims;

SHOW TBLPROPERTIES caresync.claims;
```

**Expected output**

- `DESCRIBE` → column names and data types.
- `DESCRIBE DETAIL` → table metadata and storage information.
- `DESCRIBE HISTORY` → versions and operations.
- `SHOW TBLPROPERTIES` → configuration values.



Pasted text(20261222-110559).txt

Pasted text(20261222-110559).txt



# **Final revision: Connect everything in one story**

CareSync receives healthcare claim data from hospitals.

1. **Store the data**

   Data Lake stores raw files; Lakehouse provides a way to manage and analyze them.
2. **Create Delta tables**

   SQL API or Delta API creates tables over Delta-formatted data.
3. **Protect data**

   ACID transactions and constraints help maintain reliable data.
4. **Load new claims**

   INSERT adds records; MERGE performs UPSERT.
5. **Manage schema changes**

   Schema enforcement rejects unexpected changes; schema evolution permits supported changes.
6. **Track table history**

   Delta Log records committed versions; time travel reads historical data.
7. **Recover data**

   RESTORE returns the current table to a previous state.
8. **Track changed records**

   CDF captures row-level inserts, updates and deletes.
9. **Improve storage and performance**

   Deletion vectors, OPTIMIZE, Z-Ordering, liquid clustering and auto compaction help manage data operations and layout.
10. **Clean old data**

    VACUUM removes eligible unreferenced files.

## **Important interview differences**

| Concept A   | Concept B         | Main difference                                           |
| ----------- | ----------------- | --------------------------------------------------------- |
| Data Lake   | Delta Lake        | Storage location vs table format/transaction layer        |
| Parquet     | Delta             | Data file format vs table format with transaction log     |
| Enforcement | Evolution         | Reject unexpected schema vs allow supported changes       |
| UPDATE      | MERGE             | Modify matching rows vs update and insert                 |
| History     | Time travel       | View transactions vs read older data                      |
| Time travel | RESTORE           | Read historical state vs change current state             |
| RESTORE     | VACUUM            | Recover table state vs remove old files                   |
| CDF         | History           | Row-level changes vs table-level transaction history      |
| OPTIMIZE    | VACUUM            | Reorganize files vs remove eligible old files             |
| Z-ORDER     | Liquid clustering | Data colocation technique vs flexible clustering approach |
| Deep clone  | Shallow clone     | Copy data and metadata vs reference source data           |

## **Interview-ready answer: What is Delta Lake?**

- Delta Lake is an open-source storage framework and table format used to build reliable lakehouse tables on cloud object storage.
- It stores data in Parquet files and maintains a transaction log in `_delta_log` to manage table versions and transactions.
- It provides capabilities such as ACID transactions, schema enforcement, schema evolution, time travel, MERGE, Change Data Feed and file optimization.

**Revision priority:** Understand the Delta Log, ACID, MERGE, schema enforcement vs evolution, time travel vs restore, VACUUM, CDF and OPTIMIZE particularly well. These concepts connect directly to real data engineering pipeline work.