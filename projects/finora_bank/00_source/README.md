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