# 00 — Source Management

## Purpose

This phase establishes the source data foundation for the Finora Bank data engineering project.

It identifies available source files, documents their structure, assesses data quality, defines business meanings, and establishes source-to-target mappings before Bronze ingestion begins.

## Folder Structure

| Folder | Responsibility |
|---|---|
| `01_source_files/` | Stores original source CSV files without modification. |
| `02_source_inventory/` | Maintains the source register, including file names, business entities, formats, locations, record counts and source details. |
| `03_source_assessment/` | Contains SQL validation queries, execution results, data quality findings, business observations and source limitations. |
| `04_source_system_schemas/` | Documents original source column definitions, data types and schema structures. |
| `05_data_dictionary/` | Defines the business meaning, descriptions, formats and characteristics of each source column. |
| `06_source_to_target_mapping/` | Documents how source columns map to Bronze, Silver and Gold data layers. |
| `07_source_change_reference/` | Documents source changes, update mechanisms, change detection capabilities and known limitations. |

## Source Data Overview

Finora Bank currently receives four CSV source files.

| Source File | Business Entity | Expected Records |
|---|---|---:|
| `branches.csv` | Branches | 4 |
| `customers.csv` | Customers | 4,000 |
| `accounts.csv` | Accounts | 4,500 |
| `transactions.csv` | Transactions | 15,000 |
| **Total** | **4 entities** | **23,504** |

**Source Location:**

`/Volumes/finora/source/source_files/`

**Source Platform:** Databricks Unity Catalog Volume

**Source Format:** CSV

## Source Phase Workflow

Follow this sequence when completing the source phase.

1. **Source Files:** Identify and preserve the original source files.
2. **Source Inventory:** Register all available source datasets.
3. **Source Assessment:** Examine completeness, uniqueness, formats, relationships, business consistency and data quality.
4. **Source System Schemas:** Document the original source schemas and data types.
5. **Data Dictionary:** Define the meaning of source attributes.
6. **Source-to-Target Mapping:** Establish how source attributes flow into the data architecture.
7. **Source Change Reference:** Document how source changes can be detected and what limitations exist.

## Important Working Rules

- Preserve original source files. Never modify them during source assessment.
- Use SQL for source inspection and validation.
- Record actual query results rather than assuming expected outcomes.
- Avoid repeating validations that have already been completed.
- Distinguish observed source characteristics from confirmed business rules.
- Record data quality issues and investigate them before defining Silver-layer rules.
- Do not start Bronze ingestion until source assessment and mapping are sufficiently complete.
- Keep documentation consistent with the actual implementation.

## Source Phase Completion Criteria

The source phase is considered ready for Bronze implementation when:

- All source files are identified and registered.
- Source assessments are documented for all four entities.
- Source schemas and data types are understood.
- Data dictionary definitions are available.
- Source-to-target mappings are established.
- Source change detection capabilities and limitations are documented.
- Outstanding data quality issues and business decisions are recorded.

## Architecture Position

The source phase is the starting point of the Finora Bank data pipeline.

`Unity Catalog Volume → Bronze → Silver → Gold`

The source phase prepares and documents the data before ingestion and transformation begin.

**Next Phase:** `01_bronze/`

**Project:** Finora Bank — Banking Data Engineering Platform





| Phase                           | Main purpose                                                                                   | Key question                                       | What we examine                                                                                                    | Detailed activities                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           | Example from Finora Bank                                                                                                                                                                                                                                 | Expected output / deliverable                                                                                           | Why is it important?                                                                                                                             |
| ------------------------------- | ---------------------------------------------------------------------------------------------- | -------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------ | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------ |
| **1. Source Inventory**         | Identify and register all source files received by the data engineering team.                  | What files do we receive?                          | Source files, file formats, locations, sizes, record counts, ownership and delivery information.                   | 1. Identify all available source files.<br>2. Record file names and formats (CSV, JSON, Parquet, etc.).<br>3. Identify storage locations and file paths.<br>4. Record file sizes and record counts.<br>5. Identify source system and data owner, if provided.<br>6. Record delivery frequency and ingestion method, if known.<br>7. Identify missing or unexpected files.<br>8. Record unknown information as `Not Provided` or `To Be Confirmed`.                                                                                                                                                                                            | Four source files: `branches.csv`, `customers.csv`, `accounts.csv`, `transactions.csv`.<br>Total records: 23,504.<br>All four expected files were found.                                                                                                 | Source inventory register, file metadata register and source file discovery results.                                    | Establishes what data is available before designing ingestion. Prevents missing files, undocumented sources and incorrect assumptions.           |
| **2. Source Assessment**        | Evaluate source data quality, consistency, relationships and technical risks before ingestion. | Are the records reliable? What risks exist?        | Actual source records, values, relationships, distributions, patterns and timestamps.                              | 1. Check total record counts.<br>2. Check exact duplicate records.<br>3. Check candidate primary-key uniqueness.<br>4. Check NULL and missing values.<br>5. Validate data formats and data types.<br>6. Validate allowed values and domains.<br>7. Check foreign-key relationships and orphan records.<br>8. Examine business rules and cross-entity consistency.<br>9. Profile data distributions and financial values.<br>10. Examine date and timestamp patterns.<br>11. Identify source limitations and potential risks.<br>12. Document findings and readiness recommendations.                                                          | No exact full-row duplicates were found.<br>3,361 accounts have a different branch from their linked customer's branch.<br>Accounts balance is stored as `DOUBLE`, creating a financial precision risk.<br>1,462 transactions are FAILED or PENDING.     | Source assessment report, data quality findings, risk register and source readiness status.                             | Identifies problems before they enter the data pipeline. Helps decide what needs validation, correction, quarantine or stakeholder confirmation. |
| **3. Source System Schemas**    | Document the actual technical structure of every source file.                                  | What columns and data types do we have?            | Column names, source data types, nullability, keys, technical fields and structural differences.                   | 1. Read the actual schema of each source file.<br>2. Record every column name.<br>3. Record the actual source data type.<br>4. Examine nullable information where available.<br>5. Identify candidate primary keys and foreign-key columns.<br>6. Identify date, timestamp and financial columns.<br>7. Identify technical columns such as `_rescued_data`.<br>8. Identify differences between source and expected target data types.<br>9. Compare schemas across related entities.<br>10. Record schema limitations and unknowns.                                                                                                           | Actual Accounts schema includes:<br>`account_id INT`<br>`customer_id INT`<br>`balance DOUBLE`<br>`branch_code STRING`<br>`opened_date DATE`<br>`created_at TIMESTAMP`<br>`_rescued_data STRING`                                                          | Source schema documentation for Branches, Customers, Accounts and Transactions.                                         | Provides the technical structure needed to read, transform, validate and load source data correctly.                                             |
| **4. Data Dictionary**          | Explain the business meaning and usage of every source field.                                  | What does each column mean?                        | Business definitions, descriptions, allowed values, formats, examples, relationships and ownership.                | 1. Document every source column.<br>2. Explain its business meaning.<br>3. Identify whether it is a business or technical attribute.<br>4. Describe valid values and formats where confirmed.<br>5. Record example values.<br>6. Explain primary-key and foreign-key relationships.<br>7. Document units and currency for financial fields.<br>8. Clarify date and timestamp meanings.<br>9. Identify sensitive or confidential fields.<br>10. Record unknown definitions for stakeholder confirmation.                                                                                                                                       | `account_id`: Identifier assigned to an account.<br>`customer_id`: Identifier linking an account to a customer.<br>`balance`: Account balance; source type is DOUBLE, currency is represented separately.<br>`opened_date`: Date the account was opened. | Source data dictionary containing field definitions, business descriptions, technical details and unresolved questions. | Prevents misunderstandings about data meaning. Helps developers, analysts and business teams interpret fields consistently.                      |
| **5. Source-to-Target Mapping** | Define how each source field will be transformed and loaded into the target data architecture. | How will source fields map into our target tables? | Source columns, target columns, transformation rules, data types, defaults, validation rules and loading behavior. | 1. Identify the source entity and column.<br>2. Identify the destination layer and target table.<br>3. Define the target column name.<br>4. Define the target data type.<br>5. Specify direct mapping or transformation logic.<br>6. Define data cleansing and standardization rules.<br>7. Define NULL handling and default values where approved.<br>8. Define financial precision and scale.<br>9. Define key and relationship handling.<br>10. Define audit and ingestion metadata requirements.<br>11. Define rejected-record and quarantine handling.<br>12. Document incremental loading and change-handling requirements where known. | Source: `accounts.csv`<br>Source field: `balance DOUBLE`<br>Potential target field: `balance DECIMAL(18,2)`<br>Transformation: Convert to an approved financial decimal representation, after validating precision and scale requirements.               | Source-to-target mapping document, transformation specifications and target design inputs.                              | Acts as the implementation guide for Bronze, Silver and Gold processing. Ensures transformations are intentional, traceable and testable.        |

| Comparison       | Source Inventory       | Source Assessment                   | Source System Schemas         | Data Dictionary                          | Source-to-Target Mapping             |
| ---------------- | ---------------------- | ----------------------------------- | ----------------------------- | ---------------------------------------- | ------------------------------------ |
| Primary focus    | Files and availability | Quality and risks                   | Technical structure           | Business meaning                         | Transformation and destination       |
| Main evidence    | File metadata          | Actual data records                 | Actual file schemas           | Business definitions and source evidence | Source definitions and target design |
| Main question    | What arrived?          | Can we trust it?                    | What fields exist?            | What do fields mean?                     | What should happen to each field?    |
| Used mainly by   | Data engineers         | Data engineers and data owners      | Data engineers and architects | Engineers, analysts and business teams   | Data engineers and architects        |
| Output           | Inventory              | Assessment findings                 | Schema register               | Data dictionary                          | Mapping specification                |
| Project position | Completed              | Completed with conditions to verify | Next                          | After schemas                            | After data dictionary                |