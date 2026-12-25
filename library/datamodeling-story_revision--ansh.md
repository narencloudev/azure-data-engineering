# Data Modeling Masterclass: Story-Based Library Notes

| Field | Details |
| --- | --- |
| **Source** | YouTube |
| **Author** | `ansh` |
| **Status** | 🔁 Revisiting |
| **Link** | [▶ Watch on YouTube](https://youtu.be/_jf7KZqne-8) |
| **Tags** | `data-modeling` `oltp` `olap` `scd` `star-schema` `dimensional-modeling` |
| **Level** | Beginner to Intermediate |
| **Last Revised** | `2026-12-25` |
| **Library Count** | **1** |

> *Imagine an online shopping company called ShopEasy. The company wants to build a system to manage customers, products, orders, payments, shipments, and business reports. We will connect every data modeling concept through this one business story.*

---

## Index

| # | Section | # | Section | # | Section |
| :---: | --- | :---: | --- | :---: | --- |
| 1 | [Architecture](#architecture) | 11 | [10. Keys in Dimensional Modeling](#10-keys-in-dimensional-modeling) | 21 | [Interview Recall](#interview-recall) |
| 2 | [1. Why Do We Need Data Modeling?](#1-why-do-we-need-data-modeling) | 12 | [11. Star Schema and Snowflake Schema](#11-star-schema-and-snowflake-schema) | 22 | [5-Minute Library](#5-minute-library) |
| 3 | [2. Start with Business Requirements](#2-start-with-business-requirements) | 13 | [12. Types of Fact Tables](#12-types-of-fact-tables) | 23 | [My Mistakes and Doubts](#my-mistakes-and-doubts) |
| 4 | [3. Convert Requirements into Data Models](#3-convert-requirements-into-data-models) | 14 | [13. Types of Dimensions](#13-types-of-dimensions) |  |  |
| 5 | [4. Build the OLTP Database](#4-build-the-oltp-database) | 15 | [14. Slowly Changing Dimensions](#14-slowly-changing-dimensions) |  |  |
| 6 | [5. Normalize the OLTP Database](#5-normalize-the-oltp-database) | 16 | [15. Incremental Loading and MERGE](#15-incremental-loading-and-merge) |  |  |
| 7 | [6. Now the Business Wants Reports: OLAP](#6-now-the-business-wants-reports-olap) | 17 | [16. SQL and Databricks Implementation](#16-sql-and-databricks-implementation) |  |  |
| 8 | [7. Move Data Through the Layers](#7-move-data-through-the-layers) | 18 | [17. Data Quality and Common Mistakes](#17-data-quality-and-common-mistakes) |  |  |
| 9 | [8. Build the Silver Layer: One Big Table](#8-build-the-silver-layer-one-big-table) | 19 | [18. Complete End-to-End Story](#18-complete-end-to-end-story) |  |  |
| 10 | [9. Build the Gold Layer: Dimensional Modeling](#9-build-the-gold-layer-dimensional-modeling) | 20 | [Example Data](#example-data) |  |  |

---

## Architecture

```text
Business Requirements
        |
        v
Conceptual -> Logical -> Physical
        |
        v
      OLTP
        |
        v
Source -> Bronze -> Silver -> Gold
                              |
                              v
                    Fact and Dimensions
                              |
                              v
                          Reporting
```

> [!IMPORTANT]
> **Entire story in one line:** Business Requirements -> Conceptual Model -> Logical Model -> Physical Model -> OLTP -> Source Extraction -> Bronze -> Silver -> Gold -> Fact and Dimensions -> Reporting

---

## 1. Why Do We Need Data Modeling?

**Business Problem:** ShopEasy receives customer and order information from its website, mobile application, and other systems. Initially, the company stores everything in one huge table, repeating customer and product details for every order.

| Problem | What Happens |
| --- | --- |
| **Data Redundancy** | Same customer places ten orders, name, email and phone repeated ten times. Wastes storage, creates update problems |
| **Performance** | Table grows with unnecessary columns and repeated information. Retrieval and maintenance become difficult |
| **Data Consistency** | Customer changes email, but stored in multiple records. Updating only some records creates inconsistent information |

**Solution:** Organize data into properly structured tables with relationships. This reduces unnecessary duplication, improves maintainability, and creates a foundation for reliable data processing.

> [!TIP]
> Same data repeated in many places means update problems in many places.

---

## 2. Start with Business Requirements

**Requirement Gathering:** Before creating tables, the data engineer meets business stakeholders to understand what ShopEasy needs to store and analyze. The engineer asks questions about customers, products, orders, payments, and shipments.

| Business Discussion | Becomes |
| --- | --- |
| Subjects: Customer, Product, Order | **Entities** |
| Characteristics: name, email, price | **Columns** |
| Relationships: one customer, many orders | **Cardinality** |

**Object:** A characteristic that can be further broken down based on business requirements may become a separate entity. For example, Order becomes a separate table because an order has products, amount, payment, and shipment details.

| Approach | How It Works |
| --- | --- |
| **Agile** | Regularly discuss the design with stakeholders. Their feedback improves the model during development |
| **Waterfall** | Requirements and design completed sequentially. Feedback comes after implementation, which can cause rework |

---

## 3. Convert Requirements into Data Models

| Model | Focus | Example |
| --- | --- | --- |
| **Conceptual** | Understand the business | Customer, Product, Order entities |
| **Logical** | Attributes, relationships, keys | Customer: ID, First Name, Email, Phone |
| **Physical** | Database implementation | Table names, data types, PK, FK |

**ER Diagram:** The engineer draws an Entity Relationship Diagram to show the entities and how they connect. This makes the database structure easier to review before writing SQL.

**Cardinality:** The engineer identifies whether relationships are one-to-one, one-to-many, or many-to-many. For example, one customer can place multiple orders, so Customer to Order is one-to-many.

```text
Customer  1 ----<  many  Order
Order     many >----< many  Product
Order     1 ----  1  Payment
Order     1 ----  1  Shipment
```

---

## 4. Build the OLTP Database

ShopEasy needs a database for everyday activities: registering customers, creating orders, accepting payments, and tracking shipments. This operational database is called an **OLTP** system.

| Table | Columns | Purpose |
| --- | --- | --- |
| `customer` | `customer_id`, `name`, `email`, `phone` | Each customer stored once |
| `product` | `product_id`, `product_name`, `category`, `price` | Products maintained independently |
| `order` | `order_id`, `customer_id`, `order_date`, `status` | Customer ID connects order to customer |
| `order_details` | `order_id`, `product_id`, `quantity` | Handles many-to-many |
| `payment` | `payment_id`, `order_id`, `method`, `amount`, `status` | Connects payment to order |
| `shipment` | `shipment_id`, `order_id`, `shipment_date`, `delivery_status` | Tracks delivery |

| Key | Meaning |
| --- | --- |
| **Primary Key** | Unique identifier, such as Customer ID or Order ID. Every record identified independently |
| **Foreign Key** | Order table uses Customer ID to reference Customer table. Establishes relationships and helps maintain referential integrity |

---

## 5. Normalize the OLTP Database

**Normalization:** Separate customer, product, order, and payment information into appropriate tables. This avoids repeating the same descriptive information unnecessarily.

| Form | Rule | Example |
| --- | --- | --- |
| `1NF` | Single atomic value, no repeating groups | Do not store three product IDs in one column |
| `2NF` | Depend on the entire key, not part of it | Important in Order Details |
| `3NF` | Depend on the key, the whole key, and nothing but the key | Category description depends on Category ID |
| `BCNF` | Stronger version of 3NF, every determinant must be a candidate key | Handles dependencies 3NF misses |

> [!TIP]
> **Benefit:** Updating a customer or product becomes easier without changing every order record.

**Denormalization:** Combining or duplicating data to make retrieval and reporting easier.

> [!IMPORTANT]
> Normalization is for **OLTP**, denormalization is common in **OLAP** dimensional models.

---

## 6. Now the Business Wants Reports: OLAP

**New Business Requirement:** ShopEasy management now wants reports showing monthly sales, top-selling products, customer purchasing patterns, and revenue by location. The operational OLTP database is not the ideal structure for all these analytical queries.

| `OLTP` | `OLAP` |
| --- | --- |
| Individual transactions | Many transactions together |
| Placing an order | Monthly revenue |
| Daily operations | Reporting and aggregations |
| Normalized | Dimensional model |

**Data Warehouse:** The company collects data from its operational database and other sources into a centralized analytical environment. This gives business users a consistent place to analyze information.

> [!NOTE]
> OLTP becomes the source for OLAP.

---

## 7. Move Data Through the Layers

```text
Source -> Bronze -> Silver -> Gold -> Reporting
  raw      raw     clean    fact/dim
```

| Layer | What Happens |
| --- | --- |
| **Source** | Extract customers, products, orders, payments, shipments from OLTP |
| **Bronze** | Raw or minimally processed data, preserved as received |
| **Silver** | Clean, standardize, remove duplicates, handle missing values, join |
| **Gold** | Business-friendly fact and dimension tables for reporting |
| **Staging** | Temporary intermediate location before the final target |

| Staging Type | Meaning |
| --- | --- |
| **Persistent Staging** | Staged data retained for future processing or auditing across pipeline runs |
| **Transient Staging** | Temporary staged data replaced or removed after processing |

---

## 8. Build the Silver Layer: One Big Table

**One Big Table (OBT):** The engineer initially combines customer, order, product, payment, and shipment information into one wide table. This helps understand how the different business datasets connect.

**Join the Data:**

- `customer_id` connects customers to orders
- `order_id` connects orders to payments and shipments
- `product_id` connects order details to product information

**Deduplication:** The engineer checks whether the joins have introduced unwanted duplicate records. `DISTINCT` removes exact duplicates, but it cannot decide which record to keep when records differ. `ROW_NUMBER()` with `PARTITION BY` and `ORDER BY` keeps one preferred record per business key.

```sql
-- Exact duplicates
SELECT DISTINCT * FROM silver_obt;

-- Correct record per customer
SELECT *
FROM (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY customer_id
               ORDER BY updated_at DESC
           ) AS rn
    FROM silver_customers
)
WHERE rn = 1;
```

> [!WARNING]
> **Why not keep only OBT?** A wide table repeats customer and product descriptions across many order records. Gold separates the data into fact and dimension tables.

---

## 9. Build the Gold Layer: Dimensional Modeling

Separate descriptive business information from measurable business events. **Dimensions are for analysis, facts store the measurements.**

| Table | Type | Contains |
| --- | --- | --- |
| `gold_dim_customers` | Dimension | Name, email, city, customer category |
| `gold_dim_products` | Dimension | Product name, category, brand |
| `gold_dim_date` | Dimension | Day, month, quarter, year |
| `gold_fact_sales` | Fact | Quantity, unit price, discount, sales amount, keys |

| Concept | Meaning |
| --- | --- |
| **Grain** | One row per product line in an order. Prevents confusion about what each record represents and helps avoid incorrect aggregations |
| **Measures** | Quantity, Unit Price, Discount, Sales Amount. Used to calculate total sales, average order value |
| **Dimension Attributes** | Customer City, Product Category, Calendar Month. Used to filter and group fact records |

---

## 10. Keys in Dimensional Modeling

| Key | Meaning | Example |
| --- | --- | --- |
| **Natural Key** | Comes from source system | `customer_id` from ShopEasy |
| **Surrogate Key** | Generated in the warehouse | `customer_key` |
| **Dimension PK** | Surrogate key | `customer_key` in dim_customers |
| **Fact FK** | Connects fact to dimensions | `customer_key`, `product_key`, `date_key` |

> [!IMPORTANT]
> Deduplicate first, then generate surrogate keys. Otherwise duplicate dimension entries are created.

---

## 11. Star Schema and Snowflake Schema

```text
          Dim Customer
               |
Dim Product -- Fact Sales -- Dim Date
```

| Schema | Meaning |
| --- | --- |
| **Star Schema** | Fact Sales in the center, connected directly to Customer, Product, and Date dimensions. Resembles a star, reporting queries easier to understand |
| **Snowflake Schema** | Product Category separated into its own table instead of stored directly in Product. More normalized structure |

| Star | Snowflake |
| --- | --- |
| Simpler joins | More joins |
| Easier for reporting users | Less dimension duplication |

**Business Reporting:** With the star schema, management can calculate monthly sales by product category and customer city. The fact table provides the measures, dimensions provide the descriptive context.

---

## 12. Types of Fact Tables

| Fact Type | Story Example |
| --- | --- |
| **Transactional** | Every product line purchased in an order |
| **Periodic Snapshot** | Total inventory at the end of every day |
| **Accumulating Snapshot** | Order lifecycle from creation to delivery, one row updated |
| **Factless** | Customers in a promotional campaign, no numerical measure |

| Measure Type | Example | Rule |
| --- | --- | --- |
| **Additive** | Sales Amount | Sum across products, customers, dates |
| **Semi-Additive** | Inventory Balance | Do not sum across dates |
| **Non-Additive** | Profit Margin | Percentage, do not sum |

---

## 13. Types of Dimensions

| Dimension Type | Story Example |
| --- | --- |
| **Conformed** | One Customer dimension shared by Sales and Shipment facts |
| **Degenerate** | Order Number stored directly in Fact Sales |
| **Junk** | Gift Wrapped, Priority Order, Promotional Order flags together |
| **Role-Playing** | Date dimension as Order Date and Shipment Date |
| **Date** | Day, month, quarter, year for consistent time reporting |
| **Bridge** | Customer to customer groups, many-to-many |

---

## 14. Slowly Changing Dimensions

Suppose a ShopEasy customer moves from Hyderabad to Bangalore. The business must decide: only the latest city, or preserve the previous location also?

| SCD Type | What Happens | History |
| --- | --- | --- |
| **Type 0** | Original value never changes | Original preserved |
| **Type 1** | Overwrite Hyderabad with Bangalore | Lost |
| **Type 2** | New record, old record expired | Full history |
| **Type 3** | `current_city` and `previous_city` columns | Limited |
| **Type 4** | Current table and history table separate | Separate |
| **Type 6** | Combination of Types 1, 2 and 3 | Current plus history |

**SCD Type 2 needs:**

- `effective_start_date`: when this version becomes valid
- `effective_end_date`: when this version stops being valid
- `is_current = true` for the latest record

---

## 15. Incremental Loading and MERGE

**Initial Full Load:** ShopEasy initially loads all existing customer, product, and order records into the warehouse. This establishes the starting dataset.

> [!WARNING]
> Reloading millions of records every day wastes processing time and resources. Process only new or changed records.

| Concept | Meaning |
| --- | --- |
| **Incremental Load** | Only records inserted or updated after the previous successful load |
| **Watermark** | Latest successfully processed timestamp or date |
| **Dynamic Watermark** | Maximum processed timestamp taken from the target table |
| `MERGE` | Update if matched, insert if not matched |
| **Upsert** | Update plus insert together |
| **Late-Arriving Data** | Last week's order arriving in today's batch |

| Date Type | Meaning |
| --- | --- |
| **Business Date** | When an event actually happened |
| **Processing Date** | When the pipeline received or processed it |

Keeping these separate helps handle late-arriving data correctly.

**Bronze to Silver MERGE:** Incremental data lands in Bronze, MERGE into Silver keeps the accumulated dataset, not only the latest batch.

```sql
MERGE INTO silver_customers AS target
USING bronze_customers_raw AS source
ON target.customer_id = source.customer_id
WHEN MATCHED THEN UPDATE SET *
WHEN NOT MATCHED THEN INSERT *;
```

---

## 16. SQL and Databricks Implementation

| Concept | Use |
| --- | --- |
| **Databricks Workspace** | Notebooks for Python and SQL development |
| **Unity Catalog** | Catalogs, schemas and tables, structured governance |
| **Spark SQL** | SQL operations running on Spark |
| `spark.sql()` | Execute SQL from Python code |
| `CTAS` | Create a table from a query output |
| `CREATE OR REPLACE` | Rebuild a development table without dropping first |
| `MERGE INTO` | Incremental upserts and SCD logic |

```python
spark.sql("""
    CREATE OR REPLACE TABLE learning_dev.declarative.silver_customers AS
    SELECT * FROM learning_dev.declarative.bronze_customers_raw
""")
```

```text
learning_dev                  <- Catalog
    declarative               <- Schema
        bronze_customers_raw
        silver_customers
        gold_dim_customers
```

---

## 17. Data Quality and Common Mistakes

| Mistake | What Goes Wrong |
| --- | --- |
| Skipping requirement gathering | Missing entities, incorrect relationships |
| Duplicate records | Source or joins created duplicates |
| Incorrect grain | Sales aggregations become incorrect |
| Incorrect join | Records multiply, sales totals inflate |
| Surrogate keys too early | Duplicate dimension records created |
| Wrong MERGE key | Wrong updates or duplicate inserts |
| Incorrect watermark | Records missed or processed repeatedly |
| SCD Type 2 errors | Multiple active versions of one customer |

**Validation checklist after loading:**

- [ ] Record counts
- [ ] Duplicate keys
- [ ] NULL values
- [ ] Foreign-key relationships
- [ ] Business totals

> [!NOTE]
> A successful pipeline run alone does not prove that the data is correct.

---

## 18. Complete End-to-End Story

| Step | Stage | What Happens |
| --- | --- | --- |
| 1 | **Understand the Business** | ShopEasy needs customers, products, orders, payments, shipments. Gather requirements, identify subjects, characteristics, relationships |
| 2 | **Design the Database** | Conceptual, logical, physical models. ER diagram defines entities, attributes, PK, FK, relationships |
| 3 | **Build OLTP** | Normalized operational tables for registration, orders, payments, shipments |
| 4 | **Extract Data** | Pipeline extracts operational records from OLTP |
| 5 | **Load Bronze** | Raw source records preserved |
| 6 | **Transform Silver** | Clean, standardize, deduplicate, join. Incremental loading and MERGE maintain the latest dataset |
| 7 | **Model Gold** | Define grain, separate fact and dimensions, surrogate keys, star schema, SCD |
| 8 | **Validate** | Duplicates, counts, keys, relationships, business measures |
| 9 | **Business Reporting** | Revenue, customer behavior, product performance, delivery trends from Gold |

---

## Example Data

**SCD Type 2, customer moved Hyderabad to Bangalore:**

| customer_key | customer_id | city | effective_start_date | effective_end_date | is_current |
| --- | --- | --- | --- | --- | --- |
| 1 | C101 | Hyderabad | 2026-01-01 | 2026-06-30 | false |
| 2 | C101 | Bangalore | 2026-07-01 | 9999-12-31 | true |

**Fact Sales, one row per product line:**

| order_id | customer_key | product_key | date_key | quantity | sales_amount |
| --- | --- | --- | --- | --- | --- |
| O5001 | 2 | 15 | 20260705 | 2 | 4000 |

---

## Interview Recall

<details>
<summary><b>Why do we need data modeling?</b></summary>

Because unstructured database designs create redundancy, performance problems, and maintenance difficulties. Data modeling organizes data into a structure that supports business operations and analysis.
</details>

<details>
<summary><b>OLTP vs OLAP?</b></summary>

OLTP handles daily transactions with normalized tables. OLAP handles reporting and aggregations with dimensional models, and OLTP data becomes its source.
</details>

<details>
<summary><b>Why normalize OLTP?</b></summary>

OLTP systems handle frequent inserts, updates, and deletes, so normalization helps reduce duplication and maintain consistency. It separates entities into related tables.
</details>

<details>
<summary><b>Why denormalize OLAP?</b></summary>

Analytical systems perform large queries and aggregations, so dimensional models organize data for easier reporting. Fact and dimension tables make analytical queries simpler.
</details>

<details>
<summary><b>Fact vs Dimension?</b></summary>

Fact stores measurable business events and keys. Dimension stores descriptive information used to filter and group those measures.
</details>

<details>
<summary><b>Why do we need grain?</b></summary>

Grain defines exactly what one row in a fact table represents. Without a clear grain, joins and aggregations can produce incorrect results.
</details>

<details>
<summary><b>Star vs Snowflake?</b></summary>

Star has dimensions connected directly to fact, simpler joins. Snowflake normalizes dimensions into more tables, less duplication but more joins.
</details>

<details>
<summary><b>Natural key vs Surrogate key?</b></summary>

Natural key comes from the source system. Surrogate key is generated in the warehouse, especially important for SCD Type 2 history.
</details>

<details>
<summary><b>Why use MERGE?</b></summary>

MERGE allows incoming records to update existing target records or insert new ones. It is commonly used for incremental loading and upsert processing.
</details>

<details>
<summary><b>What is incremental loading and watermark?</b></summary>

Incremental loading processes only new or changed records. Watermark stores the last successfully processed date or timestamp, so the next load knows where to start.
</details>

<details>
<summary><b>SCD Type 1 vs Type 2?</b></summary>

Type 1 is used when only the latest value matters, while Type 2 is used when historical changes must be preserved. The business reporting requirement determines which approach is appropriate.
</details>

---

## 5-Minute Library

- `OLTP` is normalized for daily transactions, `OLAP` is dimensional for reports
- **Grain** means what one fact row represents
- **Surrogate key** is generated in the warehouse, needed for SCD Type 2 history
- `MERGE` means update if matched, insert if not matched
- **SCD Type 1** keeps latest only, **Type 2** keeps full history
- **Star schema** has simple joins, **snowflake** has less duplication but more joins
- **Bronze** raw, **Silver** clean, **Gold** fact and dimensions

---

## My Mistakes and Doubts

- [ ] Write your doubt here while revising
- [ ] Mark it done when it becomes clear

> [!IMPORTANT]
> Business Requirements -> Conceptual Model -> Logical Model -> Physical Model -> OLTP -> Source Extraction -> Bronze -> Silver -> Gold -> Fact and Dimensions -> Reporting