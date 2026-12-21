# Delta Lake 4.0 — Category-wise Revision Points

## 1. Data Storage Fundamentals
- **Data warehouse**
  - Stores curated, structured data for reporting and analytics.
  - Uses defined schemas and organized data models.
  - Commonly supports BI dashboards and analytical queries.
- **Data lake**
  - Stores structured, semi-structured, and unstructured data.
  - Supports formats such as CSV, JSON, Parquet, images, and logs.
  - Provides flexible storage, but plain files do not automatically provide database transactions.
- **Data lake challenges**
  - Concurrent write conflicts.
  - Inconsistent reads during file changes.
  - Schema drift and unexpected source changes.
  - Difficult row-level updates and deletes.
  - No built-in table version history.
  - Small-file performance problems.
- **Lakehouse**
  - Combines data-lake flexibility with warehouse-style data management and analytics.
  - Supports data engineering, SQL analytics, BI, and data science workloads.
- **Delta Lake**
  - Open table format and transaction-management layer for data lakes.
  - Commonly stores data in Parquet files.
  - Adds a transaction log and table-level reliability features.

## 2. Parquet and Open Table Formats
- **Parquet**
  - Columnar file format.
  - Efficient for analytical scans and compression.
  - Stores data; does not independently provide Delta-style transaction management.
- **Open table formats**
  - Define how data files and table metadata work together.
  - Examples: Delta Lake, Apache Iceberg, Apache Hudi.
  - Feature support differs across engines and versions.
- **Parquet vs Delta Lake**
  - Parquet = physical columnar file format.
  - Delta Lake = table format and transaction layer, commonly using Parquet underneath.
  - Delta adds transaction history, schema controls, DML, and versioned snapshots.

## 3. Delta Lake Architecture
- **Main components**
  - Parquet data files: contain table rows.
  - `_delta_log`: records committed table changes and metadata.
  - JSON commit files: record actions for table versions.
  - Checkpoints: summarize log state to speed up snapshot reconstruction.
- **Transaction log**
  - Tracks added and removed files.
  - Stores table metadata and schema information.
  - Records protocol and feature information.
  - Determines which files belong to a table snapshot.
- **Important rule**
  - A Delta table is not simply every Parquet file in a folder.
  - The transaction log determines the active files for each version.

## 4. ACID Transactions and Concurrency
- **ACID**
  - Atomicity: transaction is all-or-nothing.
  - Consistency: valid table state is maintained.
  - Isolation: concurrent operations are coordinated.
  - Durability: committed changes persist.
- **Optimistic concurrency control**
  - Writer reads a table snapshot.
  - Writer prepares changes.
  - Writer attempts to commit a new version.
  - Delta validates whether conflicting changes occurred.
  - Conflicting transactions may fail and require retry or reconciliation.
- **Why it matters**
  - Prevents incompatible concurrent updates from silently producing an invalid table state.
  - Important when multiple jobs write to overlapping data.

## 5. Databricks and Unity Catalog
- **Databricks**
  - Data and AI platform.
  - Integrates compute, governance, workflows, SQL, and data engineering capabilities.
- **Apache Spark**
  - Distributed processing engine.
- **Delta Lake**
  - Table format and transaction layer.
- **Unity Catalog hierarchy**
  - Metastore
  - Catalog
  - Schema
  - Tables, views, functions, volumes, and models
- **Three-part table name**
  - `catalog.schema.table`
- **Volumes**
  - Governed file storage access.
  - Useful for CSV, JSON, documents, images, and other files.
  - Different from structured Delta tables.

## 6. Delta Table Creation and Management
- **SQL table creation**
  - Use `CREATE TABLE`.
  - Specify `USING DELTA`.
  - Define columns and data types.
- **CTAS**
  - `CREATE TABLE AS SELECT`.
  - Creates a table from a query result.
- **PySpark writing**
  - Use `.format("delta")`.
  - Use `.saveAsTable()` for catalog tables.
  - Use `.save(path)` for path-based storage.
- **Write modes**
  - `append`: add rows.
  - `overwrite`: replace existing data according to operation settings.
  - `error` / `errorifexists`: fail if target exists.
  - `ignore`: skip write if target exists.
- **Managed tables**
  - Catalog manages table metadata and managed storage lifecycle.
  - Dropping the table may remove managed data, subject to platform behavior.
- **External tables**
  - Reference data at an external storage location.
  - Dropping the catalog entry generally does not delete the external files.
- **Operational caution**
  - Confirm table type, location, permissions, and drop behavior before deleting production objects.

## 7. Constraints and Generated Columns
- **NOT NULL**
  - Prevents null values in a required column.
- **CHECK**
  - Enforces a Boolean condition on written rows.
  - Example rule: claim amount must be zero or greater.
- **Uniqueness**
  - Do not assume ordinary relational unique constraints are universally available.
  - Validate business-key uniqueness with supported features or data-quality logic.
- **Generated columns**
  - Derive values from expressions.
  - Example: derive claim year from claim date.
  - Supported expressions and syntax depend on runtime/version.
- **Identity columns**
  - Generate numeric identifiers in supported environments.
  - Check runtime support and concurrency/write-pattern limitations.
  - Do not automatically treat identity values as distributed business keys.

## 8. Schema Enforcement and Schema Evolution
- **Schema enforcement**
  - Validates incoming data against the target schema.
  - Rejects incompatible writes.
  - Helps prevent accidental schema corruption.
- **Schema evolution**
  - Allows controlled changes to the table schema.
  - Example: adding a newly approved source column.
- **`mergeSchema`**
  - Allows supported schema additions during a write.
- **`overwriteSchema`**
  - Replaces the table schema during an overwrite operation.
  - Potentially destructive; use carefully.
- **Best practices**
  - Review source schema changes.
  - Validate data types and business meaning.
  - Check downstream dependencies.
  - Do not enable schema evolution blindly for every pipeline.

## 9. Reading and Writing Delta Data
- **Read by table name**
  - Use Spark catalog table reference.
- **Read by path**
  - Use `spark.read.format("delta").load(path)`.
  - Path must point to a valid Delta table.
- **Append**
  - Adds records.
  - Does not automatically deduplicate business keys.
- **Overwrite**
  - Replaces existing data according to write configuration.
  - Confirm full replacement is intended before using in production.

## 10. DML Operations
- **INSERT**
  - Adds new rows.
- **UPDATE**
  - Changes values in matched existing rows.
- **DELETE**
  - Removes matching rows from the current logical table.
  - Does not necessarily erase underlying bytes immediately.
- **MERGE**
  - Matches source and target using a condition.
  - Can update matched rows.
  - Can insert unmatched source rows.
  - Can perform conditional deletes when explicitly designed.
- **MERGE workflow**
  - Identify business key.
  - Validate and deduplicate source records.
  - Match source to target.
  - Update matched records.
  - Insert unmatched records.
  - Apply deletes only when business rules require them.
- **MERGE use cases**
  - Upsert.
  - Incremental loading.
  - Applying source corrections.
  - Implementing SCD Type 1 patterns.
- **SCD Type 2**
  - Requires additional history/expiry logic.
  - A simple update-and-insert MERGE is not automatically a complete SCD2 solution.

## 11. Deletion Vectors
- Record rows that are logically deleted without immediately rewriting the entire data file.
- Can reduce write amplification for supported operations.
- Deleted row bytes may remain in the underlying Parquet file temporarily.
- Later maintenance may rewrite files and remove obsolete data.
- Not equivalent to immediate secure physical erasure.
- Support depends on protocol features and engine compatibility.

## 12. Column Mapping
- Separates logical column names from physical file-level column representation.
- Can support metadata-level column renames without rewriting all data files.
- Helps with certain special characters and schema operations.
- Has protocol and compatibility implications.
- Confirm that all readers and writers support the required table features.

## 13. Table Metadata and History
- **`DESCRIBE TABLE`**
  - Shows schema and column information.
- **`DESCRIBE DETAIL`**
  - Shows table details such as format, location, size, files, partitions, and properties where available.
- **`DESCRIBE HISTORY`**
  - Shows committed operations and table versions.
  - Helps investigate when and how a table changed.
- **Table properties**
  - Store table configuration and feature settings.
  - Use only properties supported by the target runtime and table protocol.

## 14. Time Travel and RESTORE
- **Time Travel**
  - Reads an earlier committed table version.
  - Can query by version or timestamp.
  - Useful for auditing, comparisons, and investigations.
- **RESTORE**
  - Makes a previous version the current table state.
  - Creates a new commit representing the restored state.
- **Difference**
  - Time Travel = read historical data.
  - RESTORE = change the current logical table state to a previous state.
- **Dependency**
  - Required log and data files must still be available.
  - Retention and VACUUM can limit historical access.

## 15. VACUUM and Retention
- Removes eligible obsolete data files no longer needed by the current table snapshot.
- Helps control storage growth.
- Retention period determines how old files must be before cleanup.
- A commonly discussed default safety window is seven days, but configuration and platform behavior can vary.
- VACUUM can remove files needed for older Time Travel queries.
- Coordinate with long-running readers, streams, and recovery requirements.
- Do not disable retention safety checks casually.

## 16. Deep Clone and Shallow Clone
- **Deep clone**
  - Copies data files and metadata.
  - More independent from source storage.
  - Uses more storage.
  - Useful for isolated testing or copies.
- **Shallow clone**
  - Copies table metadata while referencing source data files.
  - Faster and uses less immediate storage.
  - Depends on source files remaining available.
  - Source cleanup or VACUUM can affect clone availability.
- **Selection**
  - Choose deep clone when an independent copy is required.
  - Choose shallow clone only when source-file dependency is acceptable.

## 17. Change Data Feed (CDF)
- Exposes row-level changes made to a Delta table.
- Must be enabled for the relevant changes to be captured.
- Common change types:
  - `insert`
  - `update_preimage`
  - `update_postimage`
  - `delete`
- Supports downstream incremental processing.
- Can help process only changed records rather than rereading the full table.
- CDF does not automatically reconstruct changes from before it was enabled.
- Retention and table history determine how long changes remain available.
- **CDF vs transaction history**
  - History describes commits and operations.
  - CDF exposes row-level changes.
- **CDF vs CDC**
  - CDC is the general concept of capturing source-system changes.
  - Delta CDF exposes changes committed to a Delta table.

## 18. UniForm
- Delta capability for interoperability with compatible Iceberg readers.
- Can generate Iceberg metadata for supported access patterns.
- Delta remains the primary table format and transaction protocol.
- Does not mean every Iceberg feature or reader is automatically compatible.
- Validate protocol, feature, and reader support before enabling.

## 19. Small Files and OPTIMIZE
- **Small-file problem**
  - Too many tiny files increase file-open overhead.
  - Increase metadata and query-planning work.
  - Increase task scheduling overhead.
  - Can reduce scan efficiency.
- **OPTIMIZE**
  - Compacts files into a more efficient layout.
  - Helps reduce small-file overhead.
  - Can be combined with supported layout strategies.
- **Maintenance**
  - Do not run after every write without reason.
  - Decide frequency based on workload, file sizes, query patterns, and platform features.

## 20. Partitioning, Z-Ordering, and Data Skipping
- **Partitioning**
  - Organizes data by partition-column values.
  - Can help skip irrelevant partitions for selective filters.
  - High-cardinality partition columns can create too many small partitions.
  - Avoid over-partitioning.
- **Z-Ordering**
  - Reorganizes data to colocate related values.
  - Can improve file-level data skipping for selected columns.
  - Is not equivalent to SQL `ORDER BY`.
  - Does not guarantee sorted query output.
- **Data skipping**
  - Uses file-level statistics to avoid scanning files that cannot match a filter.
  - Benefits from suitable data layout and useful statistics.
- **Liquid Clustering**
  - Clusters data around selected columns in supported environments.
  - Can adapt layout as data changes.
  - Reduces the need for some manual partitioning/Z-Ordering maintenance patterns.
  - Availability and behavior depend on runtime and protocol support.
- **Quick distinction**
  - Partitioning = coarse separation by values.
  - Z-Ordering = file-layout optimization for data skipping.
  - Liquid Clustering = supported clustering strategy.
  - OPTIMIZE = file maintenance/compaction operation.

## 21. Auto Compaction and Predictive Optimization
- **Auto compaction**
  - Automatically compacts small files after writes in supported environments.
  - Can reduce separate manual compaction work.
- **Predictive Optimization**
  - Databricks capability that automates selected maintenance decisions for eligible tables/configurations.
  - Eligibility and supported operations depend on platform settings and product behavior.
- **Manual maintenance**
  - Gives engineers direct control.
  - Requires scheduling and monitoring.
- **Automated maintenance**
  - Reduces operational work.
  - Requires understanding eligibility, scope, and platform behavior.

## 22. Healthcare Claims Lakehouse Application
- **Business context**
  - Multiple hospitals send insurance claim records.
  - Data may contain new claims, duplicates, corrections, late updates, and invalid identifiers.
- **Bronze**
  - Preserve ingested source records.
  - Keep source traceability.
- **Silver**
  - Validate and standardize fields.
  - Deduplicate claims.
  - Resolve corrections and late-arriving updates.
  - Apply data-quality rules.
- **Gold**
  - Build claim facts and dimensions.
  - Aggregate claim cost by hospital, month, or status.
  - Prepare BI-ready datasets.
- **Delta feature mapping**
  - ACID: reliable commits.
  - Schema enforcement: protect table structure.
  - Schema evolution: add approved new fields.
  - MERGE: insert new claims and update changed claims.
  - Time Travel: investigate previous states.
  - RESTORE: recover from an unwanted table change when history is available.
  - CDF: process changed claims downstream.
  - OPTIMIZE/clustering: improve file layout and query performance.

## 23. Databricks Terminology: Delta Lake, Lakehouse, Lakeflow, Lakebase
- **Delta Lake**
  - Table format and transaction-management layer.
- **Lakehouse**
  - Overall data architecture.
- **Lakeflow**
  - Databricks data engineering and pipeline product family.
  - Related to ingestion, transformation, orchestration, and pipeline operations.
  - Not a storage format.
- **Lakebase**
  - Databricks managed PostgreSQL database offering.
  - Intended for operational database workloads.
  - Not the same as a data lake or Delta table.
- **Remember**
  - Data lake = storage approach.
  - Delta Lake = reliable table layer.
  - Lakehouse = architecture.
  - Lakeflow = data engineering product family.
  - Lakebase = managed PostgreSQL database offering.

## 24. Important Comparisons
- **Data lake vs data warehouse vs Lakehouse**
  - Data lake: flexible storage for varied data.
  - Warehouse: curated structured analytics.
  - Lakehouse: data-lake flexibility plus managed analytical capabilities.
- **Parquet vs Delta**
  - Parquet: columnar file format.
  - Delta: table format and transaction layer, commonly backed by Parquet.
- **Managed vs external table**
  - Managed: catalog manages table lifecycle and managed storage.
  - External: table points to separately managed storage.
- **Schema enforcement vs evolution**
  - Enforcement validates against current schema.
  - Evolution allows controlled schema changes.
- **UPDATE vs DELETE vs MERGE**
  - UPDATE changes matched rows.
  - DELETE removes matching rows from the logical table.
  - MERGE conditionally updates/inserts/deletes based on matching logic.
- **Time Travel vs RESTORE vs VACUUM**
  - Time Travel reads historical version.
  - RESTORE makes an earlier version current.
  - VACUUM removes eligible obsolete data files.
- **CDF vs history**
  - CDF = row-level changes.
  - History = committed operations and versions.
- **Deep vs shallow clone**
  - Deep = copies data.
  - Shallow = references source files.
- **Partitioning vs Z-Ordering vs Liquid Clustering**
  - Partitioning = partition-based organization.
  - Z-Ordering = data-skipping layout.
  - Liquid Clustering = adaptive clustering approach in supported environments.

## 25. Interview Revision Points
- Explain what Delta Lake adds beyond Parquet.
- Explain the role of `_delta_log`.
- Explain how Delta provides ACID transactions.
- Describe optimistic concurrency control.
- Explain the difference between a Lakehouse and Delta Lake.
- Compare schema enforcement and schema evolution.
- Explain when to use INSERT, UPDATE, DELETE, and MERGE.
- Explain why MERGE source data should be deduplicated.
- Describe Time Travel and RESTORE.
- Explain how VACUUM affects historical reads.
- Compare deep and shallow clone.
- Explain CDF and its change types.
- Compare CDF with transaction history and CDC.
- Explain deletion vectors.
- Explain why small files reduce performance.
- Compare partitioning, Z-Ordering, and Liquid Clustering.
- Explain how Delta features support Bronze, Silver, and Gold layers.
- Use a real claims pipeline scenario to explain design decisions.
- Only claim hands-on or production experience with features actually implemented and tested.

## 26. Common Mistakes to Avoid
- Treating every Parquet folder as a Delta table.
- Assuming every file in a Delta directory is active.
- Using overwrite without confirming the impact.
- Enabling schema evolution without reviewing source changes.
- Running MERGE with duplicate or ambiguous source keys.
- Assuming DELETE immediately erases physical bytes.
- Treating deletion vectors as secure erasure.
- Running VACUUM without understanding retention impact.
- Assuming Time Travel is available forever.
- Assuming a shallow clone is independent.
- Over-partitioning high-cardinality data.
- Confusing Z-Ordering with SQL sorting.
- Assuming every engine supports every Delta feature.
- Assuming every feature is available in every Databricks Runtime or Delta version.

## 27. Topics for Separate Study
- Dedicated Lakeflow product capabilities and latest naming.
- Lakebase architecture and PostgreSQL operations.
- Spark execution internals, query plans, and shuffles.
- Complete SCD Type 1 and Type 2 implementation.
- Source-system CDC ingestion.
- Structured Streaming, checkpoints, and watermarks.
- Unity Catalog permissions, governance, and lineage.
- Databricks CI/CD and deployment.
- Production monitoring, alerting, data quality, and recovery.

## 28. Final Quick Recall
- Lakehouse = architecture.
- Delta Lake = table format and transaction layer.
- Parquet = columnar data file format.
- `_delta_log` = record of table commits and actions.
- ACID = Atomicity, Consistency, Isolation, Durability.
- Schema enforcement = validate incoming structure.
- Schema evolution = controlled schema change.
- MERGE = conditional upsert pattern.
- Deletion vector = logical row-deletion metadata.
- Time Travel = read an older version.
- RESTORE = make an older version current.
- VACUUM = remove eligible obsolete data files.
- Deep clone = independent data copy.
- Shallow clone = metadata copy with source-file dependency.
- CDF = row-level table changes.
- OPTIMIZE = compact/reorganize files.
- Z-Ordering = improve data skipping through file layout.
- Liquid Clustering = clustering strategy in supported environments.
- Lakeflow = Databricks data engineering product family.
- Lakebase = Databricks managed PostgreSQL offering.

## Version and Scope Reminder
- Delta Lake and Databricks features evolve.
- Syntax, availability, protocol requirements, and behavior can differ by runtime and version.
- Verify feature support in the actual environment before production use.
- These notes distinguish the Delta Lake course topics from brief terminology clarification and related study topics.
