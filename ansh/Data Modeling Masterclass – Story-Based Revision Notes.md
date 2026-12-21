# **Data Modeling Masterclass – Story-Based Revision Notes**

*Imagine an online shopping company called ShopEasy. The company wants to build a system to manage customers, products, orders, payments, shipments, and business reports. We will connect every data modeling concept through this one business story.*

## **1. Why Do We Need Data Modeling?**

- **Business Problem:** ShopEasy receives customer and order information from its website, mobile application, and other systems. Initially, the company stores everything in one huge table, repeating customer and product details for every order.
- **Data Redundancy:** When the same customer places ten orders, their name, email, and phone number may be repeated ten times. This wastes storage and creates problems when customer information changes.
- **Performance:** As the table grows, queries must work with many unnecessary columns and repeated information. This can make data retrieval and maintenance more difficult.
- **Data Consistency:** Suppose a customer changes their email address, but the company has stored that customer in multiple records. Updating only some records creates inconsistent information.
- **Solution – Data Modeling:** The company decides to organize its data into properly structured tables with relationships. This reduces unnecessary duplication, improves maintainability, and creates a foundation for reliable data processing.

## **2. Start with Business Requirements**

- **Requirement Gathering:** Before creating tables, the data engineer meets business stakeholders to understand what ShopEasy needs to store and analyze. The engineer asks questions about customers, products, orders, payments, and shipments.
- **Subjects:** During discussions, the engineer identifies the main business objects, such as Customer, Product, Order, Payment, and Shipment. These subjects will generally become entities in the database model.
- **Characteristics:** The business explains that customers have names, email addresses, and phone numbers, while products have names, categories, and prices. These characteristics will generally become columns in the corresponding tables.
- **Relationships:** The engineer asks how these subjects connect to each other, such as whether one customer can place multiple orders. These answers help identify relationships and cardinality.
- **Agile Approach:** Instead of waiting until the entire database is completed, the engineer regularly discusses the design with stakeholders. Their feedback helps improve the model during development.
- **Waterfall Approach:** In a waterfall approach, the requirements and design stages are generally completed sequentially. Stakeholders may provide significant feedback only after implementation, which can cause rework.

## **3. Convert Requirements into Data Models**

- **Conceptual Model:** The engineer first identifies the major business entities: Customer, Product, Order, Payment, and Shipment. At this stage, the focus is understanding the business rather than deciding SQL data types.
- **Logical Model:** Next, the engineer defines attributes, relationships, and keys for each entity. For example, Customer contains Customer ID, First Name, Last Name, Email, and Phone Number.
- **Physical Model:** Finally, the engineer decides how to implement the logical design in the database. They define actual table names, column data types, primary keys, foreign keys, and other database-specific details.
- **ER Diagram:** The engineer draws an Entity Relationship Diagram to show the entities and how they connect. This makes the database structure easier to review before writing SQL.
- **Cardinality:** The engineer identifies whether relationships are one-to-one, one-to-many, or many-to-many. For example, one customer can place multiple orders, so Customer to Order is one-to-many.

## **4. Build the OLTP Database**

- **OLTP – Operational System:** ShopEasy needs a database to support everyday activities such as registering customers, creating orders, accepting payments, and tracking shipments. This operational database is called an OLTP system.
- **Customer Table:** The engineer creates a Customer table containing Customer ID, Name, Email, and Phone Number. Each customer is stored once instead of repeating customer details in every order.
- **Product Table:** The engineer creates a Product table containing Product ID, Product Name, Category, and Price. This allows products to be maintained independently of individual orders.
- **Order Table:** The engineer creates an Order table containing Order ID, Customer ID, Order Date, and Order Status. Customer ID connects each order to the customer who placed it.
- **Order Details Table:** An order can contain multiple products, and the same product can appear in multiple orders. The engineer creates an Order Details table to handle this many-to-many relationship.
- **Payment Table:** The Payment table stores Payment ID, Order ID, Payment Method, Amount, and Payment Status. This connects payment information to the corresponding order.
- **Shipment Table:** The Shipment table stores shipment details such as Shipment ID, Order ID, Shipment Date, and Delivery Status. This allows the company to track the order delivery process.
- **Primary Key:** Each table receives a unique identifier, such as Customer ID or Order ID. This ensures that every record can be identified independently.
- **Foreign Key:** The Order table uses Customer ID to reference the Customer table, while Order Details uses Order ID and Product ID to connect orders and products. Foreign keys establish relationships and help maintain referential integrity.

## **5. Normalize the OLTP Database**

- **Normalization:** The engineer separates customer, product, order, and payment information into appropriate tables. This avoids repeating the same descriptive information unnecessarily.
- **First Normal Form (1NF):** The engineer ensures that each column contains a single atomic value and that there are no repeating groups. For example, an order containing three products should not store all three product IDs in one column.
- **Second Normal Form (2NF):** The engineer ensures that non-key attributes depend on the entire candidate key rather than only part of a composite key. This is particularly important in tables such as Order Details.
- **Third Normal Form (3NF):** The engineer removes transitive dependencies so that non-key attributes depend on the key, the whole key, and nothing but the key. For example, product category descriptions should be maintained separately when they depend on Category ID rather than directly on Product ID.
- **Normalization Benefits:** The OLTP database now stores information in organized tables with clear relationships. Updating a customer or product becomes easier without changing every order record.

## **6. Now the Business Wants Reports – OLAP**

- **New Business Requirement:** ShopEasy management now wants reports showing monthly sales, top-selling products, customer purchasing patterns, and revenue by location. The operational OLTP database is not the ideal structure for all these analytical queries.
- **OLAP – Analytical System:** The company builds an OLAP data warehouse to analyze historical business information. Unlike OLTP, OLAP focuses on reporting, aggregations, and business analysis.
- **OLTP vs OLAP:** OLTP handles individual transactions such as placing an order, while OLAP analyzes many transactions to calculate monthly revenue. The operational database becomes one of the sources for the analytical warehouse.
- **Data Warehouse:** The company collects data from its operational database and other sources into a centralized analytical environment. This gives business users a consistent place to analyze information.

## **7. Move Data Through the Data Engineering Layers**

- **Source Layer:** The engineer extracts customers, products, orders, payments, and shipments from the ShopEasy operational system. These datasets become the input for the data warehouse pipeline.
- **Bronze Layer:** The extracted source data is stored in its raw or minimally processed form. This layer preserves the incoming data and provides a foundation for downstream processing.
- **Silver Layer:** The engineer cleans the data, standardizes columns, removes duplicates, handles missing values, and combines related datasets. The result is a more consistent and reliable dataset.
- **Gold Layer:** The engineer organizes the processed data into business-friendly fact and dimension tables. These tables are designed to support reporting and analytical queries.
- **Staging Area:** During processing, the engineer may use an intermediate location to temporarily hold data before loading the final target. Staging can be persistent when history is required or transient when temporary data is sufficient.

## **8. Build the Silver Layer – One Big Table**

- **One Big Table (OBT):** The engineer initially combines customer, order, product, payment, and shipment information into one wide table. This helps understand how the different business datasets connect and provides a convenient intermediate structure.
- **Join the Data:** Customer ID connects customers to orders, while Order ID connects orders to payments and shipment records. Product ID connects order details to product information.
- **Deduplication:** The engineer checks whether the joins have introduced unwanted duplicate records. DISTINCT can remove exact duplicate combinations, while ROW_NUMBER can help select the correct record based on business rules.
- **Why Not Keep Only OBT?** A wide table may repeat customer and product descriptions across many order records. The engineer therefore uses the business requirements to separate the data into fact and dimension tables for the Gold layer.

## **9. Build the Gold Layer – Dimensional Modeling**

- **Dimensional Modeling:** The engineer now separates descriptive business information from measurable business events. This creates dimension tables for analysis and fact tables for storing business measurements.
- **Customer Dimension:** The Customer dimension stores customer information such as name, email, city, and customer category. Business users can use these attributes to analyze sales by customer.
- **Product Dimension:** The Product dimension stores product name, category, brand, and other descriptive attributes. This allows the company to analyze which products and categories generate the most revenue.
- **Date Dimension:** The Date dimension stores calendar attributes such as day, month, quarter, and year. It allows users to analyze sales across different time periods.
- **Fact Sales Table:** The Fact Sales table stores measurable order-line information such as quantity, unit price, discount, and sales amount. It also contains keys connecting it to Customer, Product, Date, and other relevant dimensions.
- **Grain:** Before creating Fact Sales, the engineer defines its grain as one row per product line in an order. This prevents confusion about what each record represents and helps avoid incorrect aggregations.
- **Measures:** Quantity, Unit Price, Discount, and Sales Amount are examples of measures in the fact table. These values help calculate business metrics such as total sales and average order value.
- **Dimension Attributes:** Customer City, Product Category, and Calendar Month are descriptive attributes used to filter and group fact records. They help users understand sales from different business perspectives.

## **10. Understand Keys in Dimensional Modeling**

- **Natural Key:** The Customer ID coming from the ShopEasy source system is a natural or business key. It already exists in the operational system and identifies the customer there.
- **Surrogate Key:** The engineer generates a new Customer Key in the warehouse to identify each dimension record. This provides a warehouse-controlled identifier that can support historical versions of customer information.
- **Primary Key in Dimension:** The generated Customer Key becomes the primary key of the Customer dimension. Each dimension record receives its own unique key.
- **Foreign Key in Fact:** The Fact Sales table stores Customer Key, Product Key, and Date Key as foreign keys. These keys connect each sales record to the correct descriptive dimension records.
- **Deduplication Before Key Generation:** The engineer first identifies the correct unique business records and removes unwanted duplicates. Surrogate keys are then assigned to the resulting dimension records to avoid creating unnecessary duplicate dimension entries.

## **11. Star Schema and Snowflake Schema**

- **Star Schema:** The engineer creates Fact Sales in the center and connects it directly to Customer, Product, and Date dimensions. This resembles a star and makes reporting queries easier to understand.
- **Snowflake Schema:** Suppose Product Category information is separated into its own table instead of being stored directly in Product. The Product dimension now connects to another dimension-like table, creating a more normalized snowflake structure.
- **Star vs Snowflake:** Star schemas generally have simpler joins and are easier for reporting users to understand. Snowflake schemas reduce some dimension-level duplication but introduce additional joins.
- **Business Reporting:** With the star schema, management can calculate monthly sales by product category and customer city. The fact table provides the measures, while dimensions provide the descriptive context.

## **12. Types of Fact Tables**

- **Transactional Fact:** ShopEasy records every product line purchased in an order in the Fact Sales table. Each row represents one business transaction at the defined grain.
- **Periodic Snapshot Fact:** Management wants to see total inventory available at the end of every day. The engineer creates a periodic snapshot that stores inventory measurements at regular intervals.
- **Accumulating Snapshot Fact:** Management wants to track the complete order lifecycle from creation to delivery. The engineer stores milestone dates in an accumulating snapshot and updates the same record as the order progresses.
- **Factless Fact:** Suppose ShopEasy wants to track which customers participated in promotional campaigns without storing a numerical measurement. A factless fact table can record these participation events.
- **Additive Measure:** Sales Amount can generally be summed across products, customers, and dates. It is an additive measure.
- **Semi-Additive Measure:** Inventory Balance can be summed across products or warehouses but should not normally be summed across different dates. It is a semi-additive measure.
- **Non-Additive Measure:** Profit Margin is a percentage and cannot be meaningfully summed across records. It is a non-additive measure.

## **13. Types of Dimensions**

- **Conformed Dimension:** ShopEasy has both Sales and Shipment fact tables that need customer information. Instead of creating separate inconsistent customer dimensions, the company shares one common Customer dimension.
- **Degenerate Dimension:** The business wants to see the original Order Number directly in the Fact Sales table. Since it does not need a separate descriptive dimension, the Order Number is stored directly in the fact table.
- **Junk Dimension:** The source contains small flags such as Gift Wrapped, Priority Order, and Promotional Order. The engineer can combine these low-cardinality indicators into a Junk dimension.
- **Role-Playing Dimension:** Fact Sales needs an Order Date, while Fact Shipment needs a Shipment Date. The same Date dimension can be reused in different roles for these different business purposes.
- **Bridge Table:** Suppose one customer can belong to multiple customer groups, and each group can contain multiple customers. A bridge table can represent this many-to-many relationship.

## **14. Slowly Changing Dimensions (SCD)**

- **Business Change:** Suppose a ShopEasy customer moves from Hyderabad to Bangalore. The business must decide whether it needs only the latest city or whether it must also preserve the customer's previous location.
- **SCD Type 0:** If the company decides that the original customer registration date must never change, it keeps that value unchanged. Type 0 preserves the original attribute.
- **SCD Type 1:** If the company only wants the customer's latest city, it overwrites Hyderabad with Bangalore. The previous value is lost, so historical location reporting is not possible from that record.
- **SCD Type 2:** If the company wants to know where the customer lived at different points in time, it creates a new dimension record when the city changes. The old record is expired, and the new record becomes the current version.
- **SCD Type 2 Effective Date:** The old record has a start date and an end date defining when it was valid. The new record receives its own effective start date.
- **SCD Type 2 Current Flag:** The current record is marked with a current indicator such as `is_current = true`. Older records are marked as historical, allowing queries to identify the latest version.
- **SCD Type 3:** If the company wants to keep only the current city and previous city, it can use separate columns for those values. This stores limited history rather than creating unlimited historical versions.
- **SCD Type 4:** The company can maintain current customer information in one table and historical changes in a separate history table. This separates current-state reporting from historical tracking.
- **SCD Type 6:** This approach combines features of multiple SCD techniques, commonly Types 1, 2, and 3. It supports current values alongside historical versions.

## **15. Incremental Loading and MERGE**

- **Initial Full Load:** ShopEasy initially loads all existing customer, product, and order records into the warehouse. This establishes the starting dataset for analytical processing.
- **Problem with Full Load:** If the company reloads millions of records every day, it wastes processing time and resources. Instead, the engineer decides to process only new or changed records.
- **Incremental Load:** The pipeline identifies records that were inserted or updated after the previous successful load. Only those records are processed instead of reloading the entire dataset.
- **Watermark:** The engineer stores the latest successfully processed timestamp or date as a watermark. During the next run, this value helps identify which records need to be extracted.
- **Dynamic Watermark:** Instead of manually updating the watermark, the pipeline can retrieve the maximum processed timestamp from the target table. This makes the incremental process easier to maintain.
- **Bronze Incremental Processing:** New or changed source records are loaded into Bronze during each run. Depending on the design, Bronze can preserve all incoming batches or hold only the latest batch.
- **Silver MERGE:** The engineer uses MERGE to compare incoming records with existing Silver records using the correct business key. Matching records are updated, and unmatched records are inserted.
- **Upsert:** The combination of updating existing records and inserting new records is called an upsert. It helps maintain the latest accumulated dataset in Silver.
- **Late-Arriving Data:** Suppose an order from last week arrives in today's source batch. The pipeline must handle it even though its business date is older than the latest previously processed business date.
- **Business Date vs Processing Date:** Business Date represents when an event actually happened, while Processing Date represents when the pipeline received or processed it. Keeping these concepts separate helps handle late-arriving data correctly.

## **16. SQL and Databricks Implementation**

- **Databricks Workspace:** The engineer uses Databricks to build the data warehouse transformations. Notebooks provide an interactive environment for Python and SQL development.
- **Unity Catalog:** The engineer organizes data using catalogs, schemas, and tables. This provides a structured way to manage and govern data objects.
- **Spark SQL:** The engineer writes SQL queries to create tables, transform datasets, and build fact and dimension models. Spark SQL allows familiar SQL operations to run on Spark.
- `spark.sql()`**:** When working in Python, the engineer can execute SQL statements using `spark.sql()`. This allows Python workflows to combine with SQL-based data transformations.
- **CTAS:** The engineer uses CREATE TABLE AS SELECT to create a table from the output of a query. This is useful for building transformed tables from existing datasets.
- **CREATE OR REPLACE:** When rebuilding a development table, the engineer can use CREATE OR REPLACE where appropriate. This allows a table to be created or replaced without manually dropping it first.
- **ROW_NUMBER():** When multiple records exist for the same Customer ID, the engineer uses ROW_NUMBER with PARTITION BY Customer ID and an appropriate ORDER BY rule. The engineer can then select the preferred record for each customer.
- **MERGE INTO:** The engineer uses MERGE INTO to implement incremental upserts or SCD logic. The matching condition must use the correct business key and the update or insert rules must match the intended behavior.

## **17. Data Quality and Common Mistakes**

- **Duplicate Records:** The engineer checks whether the source or joins have produced duplicate customer, product, or order records. Deduplication rules should be based on business keys and appropriate ordering logic.
- **Incorrect Grain:** If Fact Sales is defined as one row per order but actually stores one row per order item, sales aggregations may become incorrect. The grain must be clearly defined before building the fact table.
- **Incorrect Join:** Joining tables using the wrong key can multiply records and inflate sales totals. The engineer validates relationships and row counts after every important join.
- **Wrong MERGE Key:** If the MERGE condition uses an incorrect key, existing records may be updated incorrectly or duplicates may be inserted. The matching condition must reflect the correct business identity.
- **Incorrect Watermark:** If the watermark is based on the wrong date column, some records may be missed or processed repeatedly. The engineer must distinguish business dates from ingestion or processing timestamps.
- **SCD Type 2 Errors:** If the old record is not expired correctly or the new record is not marked as current, the dimension may contain multiple active versions. The engineer validates effective dates, expiration dates, and current flags.
- **Data Validation:** After loading, the engineer checks record counts, duplicate keys, NULL values, foreign-key relationships, and business totals. A successful pipeline run alone does not prove that the data is correct.

## **18. Complete End-to-End Story – Remember the Flow**

- **Step 1 – Understand the Business:** ShopEasy explains that it needs to manage customers, products, orders, payments, and shipments. The engineer gathers requirements and identifies subjects, characteristics, and relationships.
- **Step 2 – Design the Database:** The engineer creates conceptual, logical, and physical models. The ER diagram defines entities, attributes, primary keys, foreign keys, and relationships.
- **Step 3 – Build OLTP:** The engineer creates normalized operational tables to support customer registration, order processing, payments, and shipments. This system handles day-to-day transactions.
- **Step 4 – Extract Data:** The data engineering pipeline extracts operational records from the OLTP database. The extracted records become the input for analytical processing.
- **Step 5 – Load Bronze:** Raw source records are stored in the Bronze layer. This preserves the incoming data for downstream processing.
- **Step 6 – Transform Silver:** The engineer cleans, standardizes, deduplicates, and joins the data. Incremental loading and MERGE logic help maintain the latest consistent dataset.
- **Step 7 – Model Gold:** The engineer defines the grain and separates the data into fact and dimension tables. Surrogate keys, star schemas, and SCD techniques help build the analytical model.
- **Step 8 – Validate:** The engineer checks duplicates, counts, keys, relationships, and business measures. This ensures that the data is suitable for reporting.
- **Step 9 – Business Reporting:** Management uses the Gold layer to analyze revenue, customer behavior, product performance, and delivery trends. The data model makes these reports easier to build and understand.

## **19. Interview Recall – Connect the Concepts**

- **Why do we need data modeling?** Because unstructured database designs create redundancy, performance problems, and maintenance difficulties. Data modeling organizes data into a structure that supports business operations and analysis.
- **Why normalize OLTP?** OLTP systems handle frequent inserts, updates, and deletes, so normalization helps reduce duplication and maintain consistency. It separates entities into related tables.
- **Why denormalize OLAP?** Analytical systems perform large queries and aggregations, so dimensional models organize data for easier reporting. Fact and dimension tables make analytical queries simpler.
- **Why do we need grain?** Grain defines exactly what one row in a fact table represents. Without a clear grain, joins and aggregations can produce incorrect results.
- **Why use surrogate keys?** Surrogate keys provide warehouse-controlled identifiers for dimension records. They are especially important when implementing SCD Type 2 and preserving historical versions.
- **Why use MERGE?** MERGE allows incoming records to update existing target records or insert new ones. It is commonly used for incremental loading and upsert processing.
- **When do we use SCD Type 1 vs Type 2?** Type 1 is used when only the latest value matters, while Type 2 is used when historical changes must be preserved. The business reporting requirement determines which approach is appropriate.

**Remember the entire story in one line:**

**Business Requirements → Conceptual Model → Logical Model → Physical Model → OLTP → Source Extraction → Bronze → Silver → Gold → Fact & Dimensions → Reporting.**