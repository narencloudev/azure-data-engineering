# **Physical Database Design — Lesson 6: Delta Table Properties and Storage**

So far, we have learned how to design tables, choose data types, define keys and constraints, and establish naming conventions.

Now we need to understand something important:

**When we create a table in Databricks, where is the actual data stored, and how does Databricks manage it?**

Let's use our LogiTrack `customers` table as the example. We are still learning the concepts; we are not creating anything yet.

## **1. What is a Delta table?**

A Delta table is a table format built on top of Parquet files, with an additional transaction log that manages changes to the data.

It has two important components:

## **Delta table**

**Parquet data files**

Actual data stored in columnar files.

Example: customer records and their column values.

**Delta transaction log**

Records table changes and the versions of the table.

Tracks which data files belong to each committed version.

Think of a warehouse:

- Parquet files are the actual goods stored in the warehouse.
- The Delta transaction log is the official inventory and transaction record that tells us which goods are currently valid.

Without the transaction log, Parquet files alone do not provide Delta's transaction-management capabilities.

## **2. What is Parquet?**

Parquet is a columnar file format.

Imagine our customers table:

| customer_id | first_name | city      |
| ----------- | ---------- | --------- |
| C001        | Ravi       | Hyderabad |
| C002        | Priya      | Chennai   |
| C003        | Arun       | Bengaluru |

A row-oriented format stores values together by row.

A columnar format stores values organized by column:

**Conceptual Parquet organization**

**customer_id**

C001

C002

C003

**first_name**

Ravi

Priya

Arun

**city**

Hyderabad

Chennai

Bengaluru

Why is this useful?

Suppose an analyst runs:

```
SELECT city
FROM customers;
```

The engine can read the relevant column data rather than needing to read every column in the table.

This can improve analytical query performance.

**Important distinction:**

- Parquet = file format.
- Delta = table format and transaction-management layer built around Parquet and the Delta log.

## **3. What is the Delta transaction log?**

A Delta table has a special directory called `_delta_log`.

Conceptually:

```
customers/
│
├── part-00000.parquet
├── part-00001.parquet
│
└── _delta_log/
    ├── 00000000000000000000.json
    ├── 00000000000000000001.json
    └── 00000000000000000002.json
```

The JSON files represent committed transaction changes. Checkpoint files may also appear as the log grows.

Let's understand the versions:

| Version | Operation        | Meaning                      |
| ------- | ---------------- | ---------------------------- |
| 0       | Initial creation | Customers table created      |
| 1       | INSERT           | New customers added          |
| 2       | UPDATE           | Customer information changed |
| 3       | DELETE           | A customer record removed    |

The transaction log allows Delta to identify the correct set of data files for each table version.

It also enables features such as:

- ACID transactions
- Consistent reads
- Time travel
- Reliable concurrent writes

## **4. What happens during INSERT, UPDATE and DELETE?**

Let's use a simple example.

Initial customer record:

| customer_id | city      |
| ----------- | --------- |
| C001        | Hyderabad |

**INSERT**

A new customer arrives.

| customer_id | city      |
| ----------- | --------- |
| C001        | Hyderabad |
| C002        | Chennai   |

Delta writes new data files and records the committed changes in its transaction log.

**UPDATE**

C001 moves to Bengaluru.

| customer_id | city      |
| ----------- | --------- |
| C001        | Bengaluru |
| C002        | Chennai   |

Delta generally uses copy-on-write behavior: it writes replacement data files and updates the log to identify the active files.

**DELETE**

C002 is removed from the current table.

| customer_id | city      |
| ----------- | --------- |
| C001        | Bengaluru |

The log records that the relevant data file is no longer part of the current table snapshot.

The old files may remain physically present until cleanup through `VACUUM`, subject to retention and safety rules.

**Remember:** An UPDATE or DELETE does not necessarily mean Delta edits a single value directly inside an existing Parquet file.

## **5. Managed versus external tables**

This is an important database-design decision.

| Topic            | Managed table                         | External table                                   |
| ---------------- | ------------------------------------- | ------------------------------------------------ |
| Storage location | Managed by Databricks/Unity Catalog   | Specified external storage location              |
| Data lifecycle   | Platform manages table data lifecycle | Data lifecycle is more independent               |
| Typical use      | Tables managed within the platform    | Data stored in an independently managed location |
| Ownership        | Catalog/platform manages the table    | Storage location may be managed separately       |

For LogiTrack, imagine:

- `logitrack.silver.customers` is a managed table.
- `logitrack.bronze.customers_raw` is an external table pointing to a designated storage location.

These are examples, not decisions we have finalized.

One important warning: dropping a managed table can delete its underlying data after the applicable retention behavior, while dropping an external table generally removes the catalog registration without deleting the underlying files.

Exact behavior depends on the table type, Unity Catalog configuration and storage setup.

## **6. How Unity Catalog organizes tables**

Remember the hierarchy:

**Metastore**

**Catalog:&#x20;**`logitrack`

**bronze**

**silver**

**gold**

Each schema contains tables and other database objects.

For example:

```
logitrack.silver.customers
```

- `logitrack` = catalog
- `silver` = schema
- `customers` = table

Unity Catalog also provides governance capabilities such as permissions, ownership, discovery and lineage.

## **7. Check your understanding**

One question at a time.

**Question 1**

In a Delta table, what is the primary responsibility of the `_delta_log`?

A. It stores all customer records in CSV format.

B. It tracks table transactions and identifies the active data files for each version.

C. It stores only the table's column names.

D. It replaces the Parquet files.

Check answer



Correct

Exactly. The transaction log tracks committed changes and helps Delta reconstruct the correct table snapshot.



After this, we'll continue with physical storage locations, file layout, partitions and how these decisions affect LogiTrack performance.