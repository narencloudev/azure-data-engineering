

# Delta Lake – Technical Terminology

## 1. Delta Lake fundamentals

| Terminology | Simple meaning | Example / purpose |
|---|---|---|
| Delta Lake | Storage layer that adds reliability to data lakes | Reliable claims data storage |
| Parquet | Columnar file format | Stores claim records |
| `_delta_log` | Transaction log containing table changes | Tracks INSERT, UPDATE, DELETE |
| Transaction log | Records each committed table operation | Version 0, 1, 2, 3 |
| ACID | Atomicity, Consistency, Isolation, Durability | Reliable concurrent transactions |
| Snapshot | Table state at a particular version | Claims table at version 3 |
| Checkpoint | Consolidated transaction-log information | Helps rebuild table state efficiently |
| Delta protocol | Rules defining supported table capabilities | Reader and writer compatibility |

## 2. Table management and schema

| Terminology | Simple meaning | Example / purpose |
|---|---|---|
| Managed table | Databricks manages table data and metadata | Managed claims table |
| External table | Data stored at an explicitly specified location | Delta table in a Volume path |
| Schema enforcement | Prevents incompatible incoming schemas | Rejects unexpected data types |
| Schema evolution | Allows supported schema changes | Adding a new column |
| `mergeSchema` | Allows schema evolution during supported writes | Add incoming columns |
| `overwriteSchema` | Replaces schema during overwrite | Change table schema |
| Column mapping | Maps logical columns to physical column identities | Rename columns without rewriting data files |
| Generated column | Column value derived automatically | Calculate a date from a timestamp |
| Identity column | Automatically generates identity values | Generate claim IDs |
| Table properties | Configuration settings attached to a table | Enable CDF |
| Protocol version | Defines reader/writer compatibility requirements | Minimum reader/writer versions |

## 3. Data modification

| Terminology | Simple meaning | Example / purpose |
|---|---|---|
| INSERT | Adds records | Insert new claims |
| UPDATE | Changes existing records | Update claim status |
| DELETE | Removes records logically | Delete a claim |
| MERGE | Combines insert and update logic | Incremental claim loading |
| UPSERT | Update existing or insert new | Synchronize claim records |
| Idempotency | Repeating an operation produces the same intended result | Retry a batch safely |
| Deletion vector | Tracks deleted or modified rows without immediately rewriting the whole data file | Efficient row-level modifications |

## 4. Time travel and recovery

| Terminology | Simple meaning | Syntax / purpose |
|---|---|---|
| Time travel | Access an older table snapshot | Read version 3 |
| Version | Sequential transaction-log number | Version 0, 1, 2 |
| Timestamp | Time associated with a table commit | `2026-12-22 09:24:28` |
| VERSION AS OF | Reads a specific version | `VERSION AS OF 3` |
| TIMESTAMP AS OF | Reads a snapshot by timestamp | `TIMESTAMP AS OF '...'` |
| RESTORE | Creates a new version matching an older snapshot | Restore version 3 |
| DESCRIBE HISTORY | Displays transaction history | View WRITE, MERGE, OPTIMIZE |
| Retention | Period for keeping historical files or logs | 7-day retention |

**Important distinction:**
- Time travel reads an older snapshot.
- RESTORE changes the current table to an older snapshot.
- RESTORE does not erase the later transaction history.

## 5. VACUUM and storage cleanup

| Terminology | Simple meaning | Purpose |
|---|---|---|
| VACUUM | Physically removes eligible obsolete data files | Storage cleanup |
| DRY RUN | Previews files eligible for deletion | Safety check |
| RETAIN | Specifies the retention period | `RETAIN 168 HOURS` |
| Obsolete file | File no longer referenced by the current snapshot | Old file after UPDATE |
| Orphan file | File not referenced by the Delta transaction log | Untracked storage file |

**Important:** VACUUM can make older versions unavailable for time travel if their required data files are deleted.

## 6. Delta Lake cloning

| Terminology | Simple meaning | Purpose |
|---|---|---|
| CLONE | Creates another Delta table from a source | Testing or backup |
| Deep clone | Copies data files and metadata | Independent physical copy |
| Shallow clone | Copies metadata and initially references source data files | Faster testing copy |
| Source table | Original table | Production claims |
| Target table | Newly created clone | Testing claims |
| Independent transaction log | Clone maintains its own transaction history | Clone changes do not automatically affect source |

**Example:**

```sql
CREATE TABLE claims_test
SHALLOW CLONE claims;
```

```sql
CREATE TABLE claims_backup
DEEP CLONE claims;
```

Both clones can be modified independently.

## 7. Change Data Feed (CDF)

| Terminology | Simple meaning | Purpose |
|---|---|---|
| CDF | Captures row-level changes in a Delta table | Track claim changes |
| `insert` | Newly inserted row | New claim |
| `update_preimage` | Row before update | Previous claim status |
| `update_postimage` | Row after update | Updated claim status |
| `delete` | Deleted row | Removed claim |
| `_change_type` | Describes the change type | insert/update/delete |
| `_commit_version` | Version where change occurred | Version 4 |
| `_commit_timestamp` | Commit timestamp | Change time |
| `table_changes()` | Reads CDF changes | Retrieve changes between versions |

**Example:**

```sql
SELECT *
FROM table_changes('delta_lake.default.clonetb1', 1);
```

CDF must be enabled before the changes you want to capture occur.

## 8. Performance optimization

| Terminology | Simple meaning | Purpose |
|---|---|---|
| Small file problem | Too many small data files | Slower queries |
| OPTIMIZE | Combines small files into fewer files | Improve file layout |
| Compaction | Combining smaller files | Reduce file count |
| Z-ORDER | Organizes data using selected columns | Improve data skipping |
| Data skipping | Skips files that cannot match query filters | Read fewer files |
| Liquid Clustering | Modern adaptive data organization technique | Improve query performance |
| `CLUSTER BY` | Defines liquid clustering columns | Cluster by patient_id |
| Auto Compaction | Automatically compacts eligible small files | Reduce small files |
| Optimized Writes | Improves file sizes during writes | Better write layout |

**Examples:**

```sql
OPTIMIZE claims;
```

```sql
OPTIMIZE claims
ZORDER BY (patient_id);
```

```sql
ALTER TABLE claims
CLUSTER BY (patient_id);
```

```sql
OPTIMIZE claims;
```

The last command applies liquid clustering to existing data.

## 9. Advanced Delta interoperability

| Terminology | Simple meaning | Purpose |
|---|---|---|
| UniForm | Provides compatible metadata for other table formats | Iceberg interoperability |
| Iceberg | Open table format | Access Delta data through compatible metadata |
| Hudi | Open table format | Data lake table management |
| Metadata | Information describing data | Schema, file references |
| Shared data files | Same underlying Parquet files referenced by different metadata layers | UniForm interoperability |

## 10. Important comparisons for interviews

| Compare | Key difference |
|---|---|
| Data Lake vs Lakehouse | Raw data storage vs data lake with table-management capabilities |
| Parquet vs Delta | File format vs table format built on data files and transaction log |
| Time Travel vs RESTORE | Read old state vs change current state |
| RESTORE vs VACUUM | Recover an older snapshot vs physically clean obsolete files |
| OPTIMIZE vs VACUUM | Reorganize data files vs remove eligible old files |
| Deep vs Shallow Clone | Copy data files vs initially reference source files |
| View vs Shallow Clone | Saved query vs separate Delta table |
| Z-ORDER vs Liquid Clustering | Z-order-based layout vs adaptive clustering |
| CDF vs DESCRIBE HISTORY | Row-level changes vs table-operation history |
| Schema evolution vs Column mapping | Schema changes vs logical-to-physical column identification |

---

## Connected project story

1. CareSync receives hospital and insurance claim data.
2. Data is stored as Parquet files and managed using Delta Lake.
3. `_delta_log` tracks transactions and table versions.
4. MERGE performs incremental inserts and updates.
5. CDF captures row-level changes.
6. Time travel helps inspect older snapshots.
7. RESTORE recovers a previous snapshot.
8. CLONE creates separate testing or backup tables.
9. OPTIMIZE improves file organization.
10. Z-ORDER and Liquid Clustering improve data skipping.
11. VACUUM removes eligible obsolete files.

**Revision principle:** For every terminology, understand its meaning, why it exists, how it works, where it is used, and how it differs from related concepts.

