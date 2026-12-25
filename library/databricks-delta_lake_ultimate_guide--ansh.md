# Delta Lake: Story-Based Library Notes

| Field | Details |
| --- | --- |
| **Source** | YouTube |
| **Author** | `ansh` |
| **Status** | 🔁 Revisiting |
| **Link** | [▶ Watch on YouTube](https://youtu.be/HQvAl0Bwpu8) |
| **Tags** | `delta-lake` `databricks` `lakehouse` `acid` `merge` `time-travel` `cdf` |
| **Level** | Beginner to Intermediate |
| **Last Revised** | `2026-12-25` |
| **Library Count** | **1** |

> *Imagine CareSync is a healthcare company that receives patient, hospital, insurance and claim data from multiple systems. Every day, thousands of new claims arrive, existing claims get updated, some get cancelled, and reports must show accurate information. We will follow how CareSync uses Delta Lake to manage this data.*

---

## Index

| # | Section | # | Section | # | Section |
| :---: | --- | :---: | --- | :---: | --- |
| 1 | [Architecture](#architecture) | 11 | [10. UPSERT: MERGE](#10-upsert-merge) | 21 | [20. Z-ORDER](#20-z-order) |
| 2 | [1. Data Warehouse vs Data Lake vs Lakehouse](#1-data-warehouse-vs-data-lake-vs-lakehouse) | 12 | [11. Schema Enforcement](#11-schema-enforcement) | 22 | [21. Liquid Clustering](#21-liquid-clustering) |
| 3 | [2. Why Delta Lake?](#2-why-delta-lake) | 13 | [12. Schema Evolution](#12-schema-evolution) | 23 | [22. Auto Compaction](#22-auto-compaction) |
| 4 | [3. Delta Lake Architecture](#3-delta-lake-architecture) | 14 | [13. Column Mapping](#13-column-mapping) | 24 | [23. Batch and Streaming with Delta Lake](#23-batch-and-streaming-with-delta-lake) |
| 5 | [4. ACID Transactions](#4-acid-transactions) | 15 | [14. Data Versioning and Time Travel](#14-data-versioning-and-time-travel) | 25 | [24. Table Utility Commands](#24-table-utility-commands) |
| 6 | [5. Creating Delta Tables](#5-creating-delta-tables) | 16 | [15. VACUUM](#15-vacuum) | 26 | [25. Complete End-to-End Story](#25-complete-end-to-end-story) |
| 7 | [6. Managed Tables and Storage](#6-managed-tables-and-storage) | 17 | [16. Deep Clone and Shallow Clone](#16-deep-clone-and-shallow-clone) | 27 | [Example Data](#example-data) |
| 8 | [7. Constraints](#7-constraints) | 18 | [17. Change Data Feed (CDF)](#17-change-data-feed-cdf) | 28 | [Interview Recall](#interview-recall) |
| 9 | [8. Generated Columns and Identity Columns](#8-generated-columns-and-identity-columns) | 19 | [18. Deletion Vectors](#18-deletion-vectors) | 29 | [5-Minute Library](#5-minute-library) |
| 10 | [9. Insert, Update and Delete](#9-insert-update-and-delete) | 20 | [19. OPTIMIZE: Small File Problem](#19-optimize-small-file-problem) | 30 | [My Mistakes and Doubts](#my-mistakes-and-doubts) |


## Architecture

```text
Hospitals / Applications
        |
        v
Data Lake (ADLS Gen2)
        |
        v
Delta Table
  Parquet files  -> actual data
  _delta_log     -> transaction history and metadata
        |
        v
Reporting / Downstream Pipelines
```

> [!IMPORTANT]
> **Entire story in one line:** Store raw data in the lake -> Create Delta tables -> Protect with ACID and constraints -> Load with INSERT and MERGE -> Manage schema changes -> Track history and time travel -> Capture changes with CDF -> Optimize files -> VACUUM old files

---

## 1. Data Warehouse vs Data Lake vs Lakehouse

Imagine CareSync wants to store all its healthcare data.

| System | Meaning | CareSync Example |
| --- | --- | --- |
| **Data Warehouse** | Structured storage for reporting and analytics | Fact table: claim amount. Dimensions: patient, hospital, insurance |
| **Data Lake** | Storage for structured, semi-structured and unstructured data | CSV claims, JSON API responses, Parquet files, medical documents in ADLS Gen2 |
| **Lakehouse** | Data lake flexibility plus warehouse management and analytics | Data stays in cloud storage, managed as reliable tables |

> [!NOTE]
> Delta Lake is a table format and transaction-management layer that helps enable a lakehouse. It is not the storage location itself.

---

## 2. Why Delta Lake?

Before Delta Lake, CareSync stored claim data as ordinary Parquet files. Problems appeared:

- Two pipelines wrote data simultaneously and could create inconsistent results
- New columns arrived from the source, causing schema mismatches
- The team could not easily track table versions
- Correcting bad data and recovering an earlier table state was difficult

**Meaning:** Delta Lake adds transaction management, schema controls, versioning and table-management capabilities on top of data files.

**Example:** CareSync has 100 claim records. A pipeline updates 10 records and inserts 5 new records. Delta Lake manages the changes as one transaction, so readers see a consistent committed state.

**Important capabilities:** `ACID transactions` `schema enforcement` `schema evolution` `time travel` `batch and streaming` `Change Data Feed` `file and query optimizations`

---

## 3. Delta Lake Architecture

CareSync stores claim data in ADLS Gen2. The actual data files remain in cloud storage. Delta Lake manages how those files represent a table.

| Part | Meaning |
| --- | --- |
| **Cloud storage (ADLS Gen2)** | Physical storage location |
| **Parquet files** | Actual claim records and column values, example `part-0001.parquet` |
| `_delta_log` | Transaction history and table metadata |
| **Delta table** | A reliable, transaction-managed table |

> [!IMPORTANT]
> Delta Lake does not replace cloud storage. Parquet stores the actual data, `_delta_log` tracks how the table is managed. A Delta table is data files plus transaction-log information, not simply a Parquet file.

---

## 4. ACID Transactions

Imagine two CareSync pipelines try to update the same claim table. Delta Lake uses ACID properties to manage reliable transactions.

| Property | Simple Meaning | CareSync Example |
| --- | --- | --- |
| **Atomicity** | All or nothing | Claim update succeeds completely or does not commit |
| **Consistency** | Valid state is maintained | Table follows its defined rules |
| **Isolation** | Concurrent transactions are controlled | Two writes do not expose a partially committed state |
| **Durability** | Committed data persists | A successful transaction remains saved |

> [!NOTE]
> A data file existing in storage does not automatically mean it belongs to the committed table state. The transaction log decides the committed version.

---

## 5. Creating Delta Tables

CareSync wants to create a table to store claim information.

**SQL API:** Create and manage Delta tables using SQL commands.

```sql
CREATE TABLE caresync.claims (
    claim_id STRING,
    patient_id STRING,
    claim_amount DECIMAL(10,2),
    status STRING
)
USING DELTA;
```

`USING DELTA` identifies the table format. In Databricks, Delta is the default format in many configurations, so specifying it is optional there.

**Delta API:** Use the Delta Lake Python API to create and manage tables programmatically.

```python
from delta.tables import DeltaTable

DeltaTable.createIfNotExists(spark) \
    .tableName("caresync.claims_api") \
    .addColumn("claim_id", "STRING") \
    .addColumn("patient_id", "STRING") \
    .execute()
```

| API | Use |
| --- | --- |
| **SQL API** | SQL-based table operations |
| **Delta API** | Programmatic Delta table operations |
| `createIfNotExists()` | Avoids creating a duplicate table |

---

## 6. Managed Tables and Storage

CareSync creates a table and asks: where is the actual data stored?

| Table Type | Meaning | Dropping the Table |
| --- | --- | --- |
| **Managed** | Databricks manages metadata and managed storage location | Can remove underlying data after applicable retention behavior |
| **External** | Data is at a location outside managed storage lifecycle | Generally removes metadata, not the external data files |

> [!NOTE]
> Table metadata is managed through the catalog. Managed and external tables differ in storage ownership and lifecycle.

---

## 7. Constraints

CareSync wants to prevent invalid claim records. Constraints define rules that data must follow.

| Constraint | Meaning | Example |
| --- | --- | --- |
| `NOT NULL` | Value cannot be null | `claim_id` |
| `CHECK` | Value must satisfy a condition | `claim_amount >= 0` |

```sql
CREATE TABLE caresync.claims (
    claim_id STRING NOT NULL,
    claim_amount DECIMAL(10,2),
    CONSTRAINT valid_amount
        CHECK (claim_amount >= 0)
);
```

A negative claim amount violates the check constraint and is rejected.

> [!WARNING]
> Delta Lake supports `NOT NULL` and `CHECK` constraints. Do not assume traditional `PRIMARY KEY` or `UNIQUE` enforcement is automatically available in every Delta environment.

---

## 8. Generated Columns and Identity Columns

CareSync wants to generate values automatically instead of receiving every value from the source.

**Generated Column:** Value is calculated from another column or expression.

```sql
CREATE TABLE caresync.claim_tax (
    claim_id STRING,
    claim_amount DECIMAL(10,2),
    tax_amount DECIMAL(10,2)
        GENERATED ALWAYS AS (claim_amount * 0.10)
);
```

**Identity Column:** Automatically generates numeric identity values for new records.

```sql
id BIGINT GENERATED ALWAYS AS IDENTITY
```

> [!NOTE]
> Identity support and restrictions depend on the runtime. Identity columns are not source-system business keys.

---

## 9. Insert, Update and Delete

```sql
-- INSERT: add new records
INSERT INTO caresync.claims
VALUES ('CL101', 'P101', 5000, 'Approved');

-- UPDATE: modify existing records
UPDATE caresync.claims
SET status = 'Paid'
WHERE claim_id = 'CL101';

-- DELETE: remove matching records from current table state
DELETE FROM caresync.claims
WHERE claim_id = 'CL101';
```

> [!NOTE]
> Delta Lake records these changes as transactions. Deleting a record from the current table does not necessarily mean its old physical data file is immediately removed.

---

## 10. UPSERT: MERGE

CareSync receives another batch. `CL101` already exists, `CL103` is new. CareSync must update `CL101` and insert `CL103` without creating a duplicate `CL101`.

**Meaning:** UPSERT combines UPDATE and INSERT.

```sql
MERGE INTO caresync.claims AS target
USING caresync.new_claims AS source
ON target.claim_id = source.claim_id
WHEN MATCHED THEN
  UPDATE SET *
WHEN NOT MATCHED THEN
  INSERT *;
```

| Clause | Meaning |
| --- | --- |
| `WHEN MATCHED` | Matching record is updated |
| `WHEN NOT MATCHED` | New record is inserted |
| `ON` condition | Matching is based on this condition |

`MERGE` is important for incremental loading and SCD Type 1.

> [!WARNING]
> Deduplicate the source where necessary, so multiple source rows do not create ambiguous updates for one target record.

---

## 11. Schema Enforcement

CareSync's table has `claim_id`, `patient_id`, `claim_amount`. A new source file also has `hospital_id`.

**Meaning:** Schema enforcement checks whether incoming data matches the target table schema. Without an allowed schema change, the write is rejected instead of silently accepting an unexpected schema.

It protects the table from unintended structural changes and keeps data structures consistent across pipeline runs.

---

## 12. Schema Evolution

CareSync decides `hospital_id` should become part of the claims table.

**Meaning:** Schema evolution allows the table schema to change when new columns are introduced.

```python
df.write \
  .format("delta") \
  .option("mergeSchema", "true") \
  .mode("append") \
  .saveAsTable("caresync.claims")
```

Existing rows show NULL for the new column. New rows can populate `hospital_id`.

| Concept | Meaning |
| --- | --- |
| **Schema enforcement** | Rejects unexpected schema changes |
| **Schema evolution** | Permits supported schema changes |
| `mergeSchema` | Merge supported schema during writes |
| `overwriteSchema` | Replace table schema in applicable overwrite operations |

> [!WARNING]
> Do not enable schema evolution blindly. Source changes should be reviewed first.

---

## 13. Column Mapping

CareSync wants to rename `name` to `patient_name`.

**Meaning:** Column mapping allows logical column names to differ from physical column names stored in the data files.

```sql
ALTER TABLE caresync.claims
RENAME COLUMN name TO patient_name;
```

It supports metadata-level renaming and can avoid rewriting all physical data files just to rename a column. Required configuration and protocol compatibility depend on the table and runtime.

---

## 14. Data Versioning and Time Travel

CareSync accidentally updates the wrong claim amount. It needs to see what the table looked like before the update.

**Data Versioning:** Every committed transaction creates a new version of the Delta table.

```sql
DESCRIBE HISTORY caresync.claims;
```

**Time Travel:** Read an older version without changing the current table state.

```sql
SELECT *
FROM caresync.claims VERSION AS OF 1;

SELECT *
FROM caresync.claims
TIMESTAMP AS OF '2026-12-20 10:00:00';
```

**RESTORE:** Change the current table state back to an earlier version. The restore itself creates a new table version.

```sql
RESTORE TABLE caresync.claims
TO VERSION AS OF 1;
```

| Command | Purpose |
| --- | --- |
| `DESCRIBE HISTORY` | View transaction history |
| `VERSION AS OF` | Read an older version |
| `TIMESTAMP AS OF` | Read data from a historical timestamp |
| `RESTORE` | Restore the current table state |

> [!NOTE]
> Time travel depends on the required historical files still being available.

---

## 15. VACUUM

CareSync has updated and deleted claim records over several months. Old Parquet files may no longer be required by the current table version.

**Meaning:** `VACUUM` physically removes eligible old, unreferenced data files.

```sql
VACUUM caresync.claims;
```

- `UPDATE` and `DELETE` do not necessarily remove old files immediately
- `VACUUM` is a storage-cleanup operation
- Commonly used default retention threshold is seven days, subject to configuration
- Removing old files can make historical versions unavailable for time travel

> [!WARNING]
> Never use a zero-hour retention period casually.

---

## 16. Deep Clone and Shallow Clone

CareSync wants a copy of its claims table for testing.

```sql
-- Deep clone: copies data and metadata, independent copy
CREATE TABLE caresync.claims_backup
DEEP CLONE caresync.claims;

-- Shallow clone: copies metadata, references source data files
CREATE TABLE caresync.claims_test
SHALLOW CLONE caresync.claims;
```

| Deep Clone | Shallow Clone |
| --- | --- |
| Copies data and metadata | Copies metadata and references source files |
| Independent data copy | Depends on source files remaining available |
| More storage required | Usually faster and cheaper to create |

> [!WARNING]
> A shallow clone can become unusable if the referenced source files are removed.

---

## 17. Change Data Feed (CDF)

CareSync does not want to process the entire claims table when a few records change. It wants only inserted, updated and deleted records.

**Meaning:** Change Data Feed tracks row-level changes made to a Delta table.

```sql
ALTER TABLE caresync.claims
SET TBLPROPERTIES (
  delta.enableChangeDataFeed = true
);
```

```python
changes_df = (
    spark.read
    .format("delta")
    .option("readChangeFeed", "true")
    .option("startingVersion", 1)
    .table("caresync.claims")
)
```

- Common change types: `insert`, `delete`, `update_preimage`, `update_postimage`
- Can be read using batch and streaming APIs
- Useful for incremental processing, downstream Silver/Gold updates and audit

> [!IMPORTANT]
> CDF must be enabled before the changes you want to capture.

---

## 18. Deletion Vectors

CareSync deletes 10 records from a Parquet file containing 1,000 claim records.

**Meaning:** Deletion vectors mark rows as removed without immediately rewriting the entire underlying Parquet file.

- Deleted records are excluded from normal table queries
- The original physical file may remain until a later rewrite or cleanup
- Helps reduce cost of certain `UPDATE` and `DELETE` operations
- Requires compatible readers and writers
- Not the same as `VACUUM`. `OPTIMIZE` can rewrite files and materialize changes

---

## 19. OPTIMIZE: Small File Problem

CareSync receives small claim batches every few minutes. Each batch creates additional small Parquet files. Reading many small files increases query overhead.

**Meaning:** `OPTIMIZE` reorganizes data files, commonly compacting smaller files into fewer, larger files.

```sql
OPTIMIZE caresync.claims;
```

- Improves file layout and reduces small-file overhead
- Can improve query performance
- Creates a new table version when it commits changes

> [!NOTE]
> `OPTIMIZE` reorganizes data. `VACUUM` removes eligible old files. They are different operations.

---

## 20. Z-ORDER

CareSync frequently searches claims using `patient_id`.

**Meaning:** Z-Ordering colocates related data values to improve data skipping for queries.

```sql
OPTIMIZE caresync.claims
ZORDER BY (patient_id);
```

A query for patient `P101` can use file statistics and data layout to avoid reading files that cannot contain `P101`, so less unnecessary data is scanned.

- Choose columns based on common filtering conditions
- Not the same as sorting every row globally
- Z-Ordering and liquid clustering are different approaches

---

## 21. Liquid Clustering

CareSync has a large claims table and frequently queries by `patient_id` and `hospital_id`. Traditional partitioning may not suit every query pattern.

**Meaning:** Liquid clustering organizes data dynamically around selected clustering columns.

```sql
CREATE TABLE caresync.claims_clustered (
    claim_id STRING,
    patient_id STRING,
    hospital_id STRING
)
CLUSTER BY (patient_id, hospital_id);

ALTER TABLE caresync.claims
CLUSTER BY (patient_id);
```

- Clustering columns should reflect common query filters
- Not the same as traditional static partitioning
- `CLUSTER BY AUTO` is available in supported Databricks environments
- Clustering configuration and actual data reorganization are separate considerations

---

## 22. Auto Compaction

CareSync receives frequent small claim batches and wants fewer small files without relying only on manually scheduled `OPTIMIZE`.

**Meaning:** Auto compaction automatically combines eligible small files after writes.

```sql
ALTER TABLE caresync.claims
SET TBLPROPERTIES (
  'delta.autoOptimize.autoCompact' = 'true'
);
```

> [!NOTE]
> Exact availability and behavior depend on the Databricks environment and table configuration.

---

## 23. Batch and Streaming with Delta Lake

CareSync receives data in two ways: a hospital sends 10,000 claims every night (batch), and an application continuously sends claim status events (streaming).

```python
# Batch: bounded dataset
df = spark.read.format("delta") \
    .table("caresync.claims")

# Streaming: continuously arriving changes
stream_df = spark.readStream \
    .format("delta") \
    .table("caresync.claims")
```

Delta Lake provides a common table format for both. Streaming reads and writes have additional checkpointing and operational considerations.

---

## 24. Table Utility Commands

CareSync's data engineer needs to inspect the claims table before troubleshooting a pipeline.

| Command | Meaning | Purpose |
| --- | --- | --- |
| `DESCRIBE` | Shows table columns and types | Understand schema |
| `DESCRIBE EXTENDED` | Shows additional table information | Inspect metadata |
| `DESCRIBE DETAIL` | Shows detailed table information | Inspect location, format, files |
| `DESCRIBE HISTORY` | Shows table versions | Review transactions |
| `SHOW TBLPROPERTIES` | Shows table properties | Inspect configuration |
| `RESTORE` | Restores an earlier version | Recover table state |
| `VACUUM` | Removes eligible old files | Storage cleanup |
| `OPTIMIZE` | Reorganizes files | Improve layout |

```sql
DESCRIBE caresync.claims;
DESCRIBE DETAIL caresync.claims;
DESCRIBE HISTORY caresync.claims;
SHOW TBLPROPERTIES caresync.claims;
```

---

## 25. Complete End-to-End Story

| Step | Stage | What Happens |
| --- | --- | --- |
| 1 | **Store the data** | Data Lake stores raw files, Lakehouse provides a way to manage and analyze them |
| 2 | **Create Delta tables** | SQL API or Delta API creates tables over Delta-formatted data |
| 3 | **Protect data** | ACID transactions and constraints help maintain reliable data |
| 4 | **Load new claims** | `INSERT` adds records, `MERGE` performs UPSERT |
| 5 | **Manage schema changes** | Schema enforcement rejects unexpected changes, schema evolution permits supported changes |
| 6 | **Track table history** | Delta Log records committed versions, time travel reads historical data |
| 7 | **Recover data** | `RESTORE` returns the current table to a previous state |
| 8 | **Track changed records** | CDF captures row-level inserts, updates and deletes |
| 9 | **Improve storage and performance** | Deletion vectors, `OPTIMIZE`, Z-Ordering, liquid clustering and auto compaction help manage layout |
| 10 | **Clean old data** | `VACUUM` removes eligible unreferenced files |

---

## Example Data

**MERGE example:** existing table has `CL101` and `CL102`, new batch has `CL101` updated and `CL103` new.

| claim_id | claim_amount | status |
| --- | --- | --- |
| CL101 | 6000 | Paid |
| CL102 | Existing amount | Existing status |
| CL103 | 3000 | Approved |

**Generated column example:**

| claim_id | claim_amount | tax_amount |
| --- | --- | --- |
| CL101 | 1000 | 100 |

**Identity column example:**

| id | claim_id |
| --- | --- |
| 1 | CL101 |
| 2 | CL102 |
| 3 | CL103 |

**Schema evolution example, after adding hospital_id:**

| claim_id | patient_id | claim_amount | hospital_id |
| --- | --- | --- | --- |
| CL101 | P101 | 5000 | NULL |
| CL102 | P102 | 3000 | H02 |

**Change Data Feed example:**

| claim_id | status | _change_type |
| --- | --- | --- |
| CL101 | Paid | update_postimage |
| CL102 | Approved | insert |
| CL103 | NULL | delete |

**Table history example:**

| version | operation |
| --- | --- |
| 0 | WRITE |
| 1 | WRITE |
| 2 | UPDATE |
| 3 | DELETE |

---

## Interview Recall

<details>
<summary><b>What is Delta Lake?</b></summary>

Delta Lake is an open-source storage framework and table format used to build reliable lakehouse tables on cloud object storage. It stores data in Parquet files and maintains a transaction log in `_delta_log` to manage table versions and transactions. It provides ACID transactions, schema enforcement, schema evolution, time travel, MERGE, Change Data Feed and file optimization.
</details>

<details>
<summary><b>Data Lake vs Delta Lake?</b></summary>

Data Lake is the storage location for files. Delta Lake is the table format and transaction layer that manages those files as reliable tables.
</details>

<details>
<summary><b>Parquet vs Delta?</b></summary>

Parquet is a data file format. Delta is a table format with Parquet data files plus a transaction log.
</details>

<details>
<summary><b>Schema enforcement vs schema evolution?</b></summary>

Enforcement rejects unexpected schema changes. Evolution allows supported schema changes, such as adding a new column with mergeSchema.
</details>

<details>
<summary><b>UPDATE vs MERGE?</b></summary>

UPDATE modifies matching rows. MERGE updates matching rows and inserts new rows in one operation.
</details>

<details>
<summary><b>History vs time travel vs RESTORE?</b></summary>

DESCRIBE HISTORY views transactions. Time travel reads older data without changing the current table. RESTORE changes the current table state back to an earlier version.
</details>

<details>
<summary><b>RESTORE vs VACUUM?</b></summary>

RESTORE recovers table state. VACUUM removes eligible old, unreferenced files from storage.
</details>

<details>
<summary><b>CDF vs History?</b></summary>

CDF captures row-level inserts, updates and deletes. History shows table-level transaction versions.
</details>

<details>
<summary><b>OPTIMIZE vs VACUUM?</b></summary>

OPTIMIZE reorganizes and compacts files. VACUUM removes eligible old files.
</details>

<details>
<summary><b>Z-ORDER vs Liquid clustering?</b></summary>

Z-ORDER is a data colocation technique used with OPTIMIZE. Liquid clustering is a flexible clustering approach that organizes data dynamically around clustering columns.
</details>

<details>
<summary><b>Deep clone vs Shallow clone?</b></summary>

Deep clone copies data and metadata. Shallow clone copies metadata and references the source data files.
</details>

<details>
<summary><b>Managed table vs External table?</b></summary>

Managed table storage is managed by Databricks, dropping it can remove the data. External table data lives at an external location, dropping it generally removes only metadata.
</details>

---

## 5-Minute Library

- **Delta table** = Parquet data files + `_delta_log` transaction log
- **ACID** means reliable transactions, readers see committed versions only
- `MERGE` means update if matched, insert if not matched
- **Schema enforcement** rejects, **schema evolution** allows supported changes
- **Time travel** reads old data, `RESTORE` changes current table to old state
- **CDF** captures row-level changes, **History** shows table versions
- `OPTIMIZE` compacts small files, `VACUUM` removes old unreferenced files
- **Deep clone** copies data, **shallow clone** references source files
- `Z-ORDER` and **liquid clustering** improve data skipping for frequent filters
- **Library priority:** Delta Log, ACID, MERGE, schema enforcement vs evolution, time travel vs restore, VACUUM, CDF, OPTIMIZE

---

## My Mistakes and Doubts

- [ ] Write your doubt here while revising
- [ ] Mark it done when it becomes clear

> [!IMPORTANT]
> Store raw data in the lake -> Create Delta tables -> Protect with ACID and constraints -> Load with INSERT and MERGE -> Manage schema changes -> Track history and time travel -> Capture changes with CDF -> Optimize files -> VACUUM old files