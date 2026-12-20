### 🔥 What to Learn

- [ ]  What a data pipeline is and why it exists
- [ ]  The difference between batch processing and streaming
- [ ]  What ETL and ELT mean in real projects
- [ ]  The idea of data lakes and data warehouses and most important Data Lakehouse
- [ ]  Raw, cleaned, and curated data layers
- [ ]  Why data quality, reliability, and monitoring matter
- [ ]  What is Data Modeling
- [ ]  What is Hadoop and Spark
- [ ]  What is Apache Kafka

---

### 📚 Resources

      https://www.youtube.com/playlist?list=PLNcg_FV9n7qZoxVkw-KPhcmgLWjHWVUc9

      https://www.youtube.com/watch?si=4Ltbm4W8Q_tyZd4-&v=GRo-HX_Ova8&feature=youtu.be

https://www.youtube.com/watch?v=J2rQTJby8XM

https://www.blog.datawithbaraa.com/p/the-data-literacy-200-terms

      https://www.databricks.com/resources/ebook/building-the-data-lakehouse?scid=7018Y000001Fi0wQAC&utm_medium=paid+search&utm_source=google&utm_campaign=18644033717&utm_adgroup=155910589566&utm_content=ebook&utm_offer=building-the-data-lakehouse&utm_ad=686178807985&utm_term=lakehouse%20architecture&gad_source=1&gad_campaignid=18644033717&gbraid=0AAAAABYBeAikAOOrLqwxKQamg3blLw8GH&gclid=CjwKCAjwz_bABhAGEiwAm-P8YdznikfwjXRDrADnUgNw4WgGLfmL6Cmtj6tuvijACMSonJpvbBL3aRoCoYoQAvD_BwE

---

# Some Other Data Terms

## **Data Processing**

**Data Manipulation** Modifying data through filtering, sorting, or aggregating.

**Data Transformation** Converting data into a suitable format for analysis or storage.

**Data Cleanup** Fixing data issues such as errors, duplicates, and missing values.

**Data Enrichment** Adding additional information to existing data.

**Data** **Aggregation** The process of summarizing data using functions like sum or average.

**Data Modeling** Designing how data is structured and related within a system.

**Data Validation** Ensuring data meets defined quality rules.

**Data Quality** Measuring accuracy, completeness, and consistency of data.

**Data Standardization** Converting data into a consistent format or convention.

**Data Normalization** Scaling numeric data into a common range or structure.

**Data Deduplication** Identifying and removing duplicate records.

**Data Filtering** Selecting only relevant data based on conditions.

**Data Sorting** Ordering data based on one or more fields.

**Data Parsing** Extracting structured values from raw or semi-structured data.

**Data Encoding** Converting categorical values into numeric representations.

**Data Masking** Obscuring sensitive data to protect privacy.

**Data Sampling** Selecting a subset of data for faster processing or analysis.

---

## **Data Architecture**

**Data Architecture** The overall design of how data is collected, stored, integrated, and used across systems.

**Data Platform** The shared infrastructure, tools, and services used to manage data at scale.

**Data Source** The original system or application where data is created and collected, such as databases, APIs, or files.

**Operational Data Store (ODS)** A system that stores near real-time operational data.

**Data Warehouse** A central system for storing clean, structured data optimized for analytics.

**Data Lake** A storage system for raw data in any format, structured or unstructured.

**Data Lakehouse** A platform that combines data lake flexibility with data warehouse structure.

**Data Mesh** A decentralized architecture where domains own and share data as products.

**Data Mart** A subject-focused subset of a data warehouse designed for a specific business area.

**Data Vault** A modeling approach focused on historical tracking, scalability, and auditability.

**Medallion Architecture** A layered design using bronze, silver, and gold data layers.

**Bronze Layer** Stores raw ingested data with minimal transformation.

**Silver Layer** Contains cleaned and standardized data ready for business logic.

**Gold Layer** Holds curated, business-ready data for analytics and reporting.

---

## **Data Engineering**

**Data Engineering** Building systems that collect, move, transform, and store data reliably at scale.

**Data Pipeline** An automated process that moves data from source to destination.

**ETL** Extract, Transform, Load data into analytics systems.

**ELT** Extract, Load, then Transform data inside the target system.

**Data Extraction** Copying data from source systems without changing it.

**Data Transformation** Converting data into the correct structure, format, and logic for analysis.

**Data Load** Writing extracted or prepared data into a target system.

**Data Ingestion** The process of collecting data from source systems.

**Batch Processing** Processing data in large chunks at scheduled intervals.

**Streaming Processing** Processing data continuously in real time.

**Full Load** Loading the entire dataset from a source system.

**Incremental (Delta) Load** Loading only new or changed data since the last run.

**Schema Evolution** Handling changes in data structure over time.

**Partitioning** Splitting data into smaller parts to improve performance.

**Indexing** Creating structures that speed up data access.

**Orchestration** Managing dependencies and execution of data pipelines.

**Scheduling** Running data jobs at defined times.

**Monitoring** Tracking pipeline health, failures, and performance.

**Data Migration** Moving data between systems while preserving accuracy.

**Slowly Changing Dimension (SCD)** A technique for managing changes in dimension data over time.

**SCD Type 1** Updates data by overwriting old values without keeping history.

**SCD Type 2** Preserves full history by creating a new record for each change.

**SCD Type 3** Stores limited history by adding extra columns for previous values.

**Schema Registry** A centralized store for managing schema versions.

**Schema Drift** Unexpected changes in incoming data structure.

**Change Data Capture (CDC)** Capturing database changes in real time.

**Data Freshness** How up to date data is compared to when it was generated.

**Data Snapshot** A copy of data taken at a specific point in time.