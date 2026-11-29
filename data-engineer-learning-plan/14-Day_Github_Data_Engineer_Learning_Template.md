# 14-Day Data Engineer Master Learning Template

> **Goal:** Build a connected, practical foundation across SQL, Python, PySpark, Databricks, Azure Data Factory (ADF), and core Data Engineering concepts in 14 focused days.
>
> **Important:** Fourteen days is a foundation sprint, not a promise to master every topic. The goal is to understand the end-to-end picture, practise the most important skills, identify gaps, and continue with deeper project work.

---

## How to use this template

**Suggested daily commitment:** 2–3 focused hours.

Use the same learning cycle every day:

1. **Understand — 20–30 min:** Learn what the concept means and why a Data Engineer uses it.
2. **Practise — 60–90 min:** Write and run SQL, Python/PySpark code, or configure an ADF pipeline.
3. **Explain — 15 min:** Explain the concept aloud as if answering an interview question.
4. **Recall — 10 min:** Close your notes and answer the daily check from memory.
5. **Document — 5 min:** Save one working example, one mistake, and one lesson.

### Rules that prevent scattered learning

- Follow this single roadmap instead of jumping between unrelated tutorials.
- Watching a video does **not** count as completing a topic. Completion means you can practise it and explain it.
- Reuse existing SQL practice databases and datasets wherever possible.
- Use **Databricks Free Edition** for notebook and Spark practice. Keep datasets small and avoid unnecessary compute runs.
- Reuse existing Azure resources for ADF practice. Check costs before creating or running anything new. Do not create paid services just to complete this plan.
- If a topic takes longer than planned, mark it **Needs revision** and continue. Return to it during revision time.
- Keep one running example: a retail company receiving customer, product, order, and sales data.

---

## Master progress tracker

| Day | Focus | Status | Confidence (0–3) |
|---|---|---|---|
| 1 | Data Engineering big picture and architecture | Not started | |
| 2 | SQL foundations and joins | Not started | |
| 3 | Advanced SQL and window functions | Not started | |
| 4 | Data modelling and data warehousing | Not started | |
| 5 | Python essentials for Data Engineers | Not started | |
| 6 | PySpark DataFrame fundamentals | Not started | |
| 7 | PySpark transformations, joins and windows | Not started | |
| 8 | Spark architecture and performance | Not started | |
| 9 | Databricks, Delta Lake and medallion architecture | Not started | |
| 10 | Azure Data Factory foundations | Not started | |
| 11 | ADF incremental loading and reliability | Not started | |
| 12 | End-to-end ADF + Databricks solution | Not started | |
| 13 | Git, CI/CD, security and monitoring | Not started | |
| 14 | Capstone, revision and interview assessment | Not started | |

**Confidence scale:** 0 = not understood · 1 = recognise it, need help · 2 = can do it with notes · 3 = can do it independently and explain it.

---

# Week 1 — Core foundations

## Day 1 — Data Engineering big picture

**Why it matters:** Before learning tools, understand the problem a Data Engineer solves and how data moves from source systems to reporting.

### Learn
- [ ] What a Data Engineer does
- [ ] Batch processing vs streaming
- [ ] OLTP vs OLAP
- [ ] ETL vs ELT
- [ ] Data lake vs data warehouse vs lakehouse
- [ ] Structured, semi-structured and unstructured data
- [ ] CSV, JSON, Parquet and Delta formats
- [ ] Typical flow: source → ingestion → Bronze/raw → Silver/clean → Gold/curated → BI

### Hands-on
- [ ] Draw an architecture for an online retail company.
- [ ] Identify its source systems, ingestion, storage, transformation and reporting.
- [ ] Label where ADF, ADLS, Databricks, SQL and Power BI could fit.

### Daily knowledge check
- [ ] Explain ETL vs ELT.
- [ ] Explain data lake vs data warehouse.
- [ ] Explain Bronze, Silver and Gold.
- [ ] Explain batch vs streaming with a business example.

**Deliverable:** One architecture diagram and a one-page glossary.

**My notes**
- What I learned:
- What confused me:
- Example I can explain:
- What I need to revise:

---

## Day 2 — SQL foundations and joins

**Why it matters:** SQL is used to inspect, combine, validate and prepare data in almost every Data Engineering platform.

### Learn
- [ ] SELECT, DISTINCT and aliases
- [ ] WHERE, AND, OR, NOT, IN, BETWEEN, LIKE and IS NULL
- [ ] ORDER BY and TOP/LIMIT differences
- [ ] CASE WHEN
- [ ] GROUP BY and aggregate functions
- [ ] HAVING
- [ ] INNER, LEFT, RIGHT and FULL OUTER JOIN
- [ ] UNION vs UNION ALL

### Hands-on
- [ ] Use the existing SalesDB practice tables.
- [ ] Write at least 12 queries covering filtering, aggregation and joins.
- [ ] For every join, explain which rows remain and why.
- [ ] Check for duplicate business keys and missing values.

### Daily knowledge check
- [ ] WHERE vs HAVING?
- [ ] INNER JOIN vs LEFT JOIN?
- [ ] UNION vs UNION ALL?
- [ ] How do you find duplicate keys?
- [ ] What happens when a join key is duplicated on both sides?

**Deliverable:** 12 saved SQL queries with comments.

**My notes**
- Queries completed:
- Mistake and correction:
- Topics to revise:

---

## Day 3 — Advanced SQL and window functions

**Why it matters:** Advanced SQL is used for deduplication, latest-record selection, ranking, reconciliation and incremental processing.

### Learn
- [ ] CTEs and subqueries
- [ ] ROW_NUMBER, RANK and DENSE_RANK
- [ ] LAG and LEAD
- [ ] Windowed SUM and COUNT
- [ ] PARTITION BY and ORDER BY inside OVER
- [ ] Date and string functions
- [ ] NULL handling
- [ ] EXISTS and NOT EXISTS
- [ ] Query logical processing order and basic execution plans

### Hands-on
- [ ] Find the latest order per customer.
- [ ] Find the top 3 products per category.
- [ ] Find duplicates and retain one row.
- [ ] Compare each order with the previous order.
- [ ] Calculate a running total.

### Daily knowledge check
- [ ] GROUP BY vs PARTITION BY?
- [ ] ROW_NUMBER vs RANK vs DENSE_RANK?
- [ ] Why use a CTE?
- [ ] How do you keep the latest row for each key?
- [ ] What is the difference between a window function and an aggregate query?

**Deliverable:** 8 advanced SQL queries with explanations.

**My notes**
- Queries completed:
- Mistake and correction:
- Topics to revise:

---

## Day 4 — Data modelling and data warehousing

**Why it matters:** A pipeline can run successfully and still produce unusable reporting data if the data model is wrong.

### Learn
- [ ] Business process and table grain
- [ ] Fact tables vs dimension tables
- [ ] Measures, attributes and keys
- [ ] Star schema vs snowflake schema
- [ ] Primary keys, foreign keys and surrogate keys
- [ ] Slowly Changing Dimensions: Type 1 and Type 2
- [ ] Normalization vs dimensional modelling
- [ ] Data warehouse vs lakehouse

### Hands-on
- [ ] Design a retail star schema: FactSales, DimCustomer, DimProduct and DimDate.
- [ ] State the grain of FactSales.
- [ ] Identify facts, dimensions and keys.
- [ ] Explain how a customer address change is handled by SCD Type 1 and Type 2.

### Daily knowledge check
- [ ] What is table grain?
- [ ] Why separate facts and dimensions?
- [ ] When would you use SCD Type 2?
- [ ] What is a surrogate key?
- [ ] Why is a star schema useful for reporting?

**Deliverable:** Star-schema sketch and table definitions.

**My notes**
- Model decisions:
- What confused me:
- Topics to revise:

---

## Day 5 — Python essentials for Data Engineers

**Why it matters:** PySpark uses Python syntax. You need enough Python to read, transform and control data-processing code.

### Learn
- [ ] Variables and data types
- [ ] Strings, numbers and booleans
- [ ] Lists, tuples, dictionaries and sets
- [ ] Indexing and slicing
- [ ] Loops and conditions
- [ ] List/dictionary comprehensions
- [ ] Functions, parameters and return values
- [ ] Exceptions and try/except
- [ ] Basic file handling and imports

### Hands-on
- [ ] Store file names in a list and loop through them.
- [ ] Use a dictionary to represent file metadata.
- [ ] Write a function to validate a file extension.
- [ ] Handle a missing or invalid value with try/except.
- [ ] Practise indexing and slicing on a list.

### Daily knowledge check
- [ ] List vs tuple vs dictionary?
- [ ] What is a function and why use one?
- [ ] What is an exception?
- [ ] What is the difference between an iterable and an individual value?
- [ ] What is an array/list and when might you use one?

**Deliverable:** One Python notebook with at least 5 working examples.

**My notes**
- Code completed:
- Mistake and correction:
- Topics to revise:

---

## Day 6 — PySpark DataFrame fundamentals

**Why it matters:** PySpark lets you process data with Spark's distributed processing engine rather than handling everything in one machine's memory.

### Learn
- [ ] SparkSession and DataFrame
- [ ] Reading CSV, JSON and Parquet
- [ ] Schema inference vs explicit schema
- [ ] select, filter/where, withColumn, drop and alias
- [ ] Data types and casting
- [ ] show, printSchema, count and display
- [ ] Transformations vs actions
- [ ] Lazy evaluation

### Hands-on
- [ ] Read a small Sales CSV in Databricks Free Edition.
- [ ] Define an explicit schema.
- [ ] Inspect the schema and rows.
- [ ] Filter records and select columns.
- [ ] Cast a column and create a derived column.

### Daily knowledge check
- [ ] What is a DataFrame?
- [ ] Why define a schema?
- [ ] What is lazy evaluation?
- [ ] Which operations are transformations and which are actions?
- [ ] What does SparkSession do?

**Deliverable:** Notebook that reads and transforms one CSV.

**My notes**
- Code completed:
- Mistake and correction:
- Topics to revise:

---

## Day 7 — PySpark transformations and business logic

**Why it matters:** These are the operations used to clean, combine and prepare data for analytics.

### Learn
- [ ] groupBy and agg
- [ ] Joins and join types
- [ ] dropDuplicates and distinct
- [ ] Handling nulls with fillna and dropna
- [ ] when/otherwise
- [ ] Built-in string and date functions
- [ ] Window specifications and ranking
- [ ] Arrays and explode
- [ ] Union and schema alignment

### Hands-on
- [ ] Rebuild selected Day 2 and Day 3 SQL exercises using PySpark.
- [ ] Join customers and orders.
- [ ] Calculate sales by customer.
- [ ] Deduplicate using row_number.
- [ ] Explode an array column.
- [ ] Compare the SQL and PySpark approaches.

### Daily knowledge check
- [ ] Why prefer built-in Spark functions over Python UDFs when possible?
- [ ] What does explode do?
- [ ] How do you deduplicate by key and keep the newest row?
- [ ] What can cause a join to produce more rows than expected?
- [ ] What is the difference between union and unionByName?

**Deliverable:** One notebook containing at least 6 transformations.

**My notes**
- Code completed:
- SQL vs PySpark comparison:
- Topics to revise:

---

# Week 2 — Spark, Databricks, ADF and delivery

## Day 8 — Spark architecture and performance

**Why it matters:** Understanding execution helps you troubleshoot slow jobs and explain why Spark is distributed.

### Learn
- [ ] Driver and executors
- [ ] Jobs, stages and tasks
- [ ] Partitions and parallelism
- [ ] DAG and lazy evaluation
- [ ] Logical plan and physical plan
- [ ] Catalyst Optimizer
- [ ] Shuffle and data skew
- [ ] Narrow vs wide transformations
- [ ] Broadcast joins
- [ ] Adaptive Query Execution (AQE), conceptually
- [ ] explain() and Spark UI basics

### Hands-on
- [ ] Run explain() on a simple filter and join.
- [ ] Identify scan, filter, exchange/shuffle and join operators where present.
- [ ] Compare a narrow transformation with a shuffle-producing operation.
- [ ] Explain why too many tiny files can be inefficient.

### Daily knowledge check
- [ ] Driver vs executor?
- [ ] What causes a shuffle?
- [ ] What does Catalyst Optimizer do?
- [ ] Why can data skew slow down a job?
- [ ] What is the difference between a job, stage and task?

**Deliverable:** Annotated execution-plan notes.

**My notes**
- Execution plan observations:
- What confused me:
- Topics to revise:

---

## Day 9 — Databricks, Delta Lake and medallion architecture

**Why it matters:** Databricks provides the workspace and managed platform for building and operating Spark-based data solutions.

### Learn
- [ ] Workspace, notebooks and compute
- [ ] Unity Catalog: catalog, schema and table
- [ ] Managed vs external tables
- [ ] Delta Lake and transaction log
- [ ] ACID transactions
- [ ] Schema enforcement and schema evolution
- [ ] Time travel and MERGE concepts
- [ ] Bronze, Silver and Gold layers
- [ ] Data quality checks and rejected-record patterns

### Hands-on
- [ ] Organize practice data into a catalog/schema where available.
- [ ] Read raw CSV and write a Delta table.
- [ ] Read the Delta table back.
- [ ] Apply a cleaning rule and write a Silver result.
- [ ] Create a simple aggregate for Gold.

### Daily knowledge check
- [ ] Parquet vs Delta?
- [ ] What does the Delta transaction log provide?
- [ ] Managed vs external table?
- [ ] What belongs in Bronze, Silver and Gold?
- [ ] What is schema evolution?

**Deliverable:** Small Bronze → Silver → Gold notebook flow.

**My notes**
- Tables created:
- Transformations completed:
- Topics to revise:

---

## Day 10 — Azure Data Factory foundations

**Why it matters:** ADF orchestrates data movement and workflows. It coordinates when and how pipeline steps run.

### Learn
- [ ] ADF architecture and Author/Monitor concepts
- [ ] Pipeline, activity, dataset and linked service
- [ ] Integration Runtime and its purpose
- [ ] Copy Activity
- [ ] Get Metadata
- [ ] Lookup
- [ ] ForEach and If Condition
- [ ] Parameters vs variables
- [ ] Dynamic content and expressions
- [ ] Schedule, tumbling-window and event-trigger concepts
- [ ] Debug vs Trigger vs Publish

### Hands-on
- [ ] Use the existing ADF practice project where possible.
- [ ] Trace source → linked service → dataset → Copy Activity → sink.
- [ ] Build or review a small pipeline using Get Metadata and If Condition.
- [ ] Use a parameter for a file name or folder path.

### Daily knowledge check
- [ ] Dataset vs linked service?
- [ ] Pipeline vs activity?
- [ ] What does Integration Runtime do?
- [ ] Lookup vs Get Metadata?
- [ ] Parameter vs variable?
- [ ] Debug vs Trigger?

**Deliverable:** Annotated ADF pipeline screenshot and explanation.

**My notes**
- Pipeline/activity practised:
- Expressions used:
- Topics to revise:

---

## Day 11 — ADF incremental loading and reliability

**Why it matters:** Real pipelines must process new or changed data without repeatedly copying everything or creating duplicates.

### Learn
- [ ] Full load vs incremental load
- [ ] LastModified and watermark patterns
- [ ] Lookup + ForEach + Copy pattern
- [ ] Control/metadata tables
- [ ] File existence and metadata checks
- [ ] Rerun safety and idempotency
- [ ] Retry, timeout and failure paths
- [ ] Logging, audit columns and error handling
- [ ] Schema drift and file naming patterns

### Hands-on
- [ ] Design an incremental file-ingestion flow.
- [ ] Compare source and destination LastModified values.
- [ ] Copy only new or changed files.
- [ ] Record status and processing time.
- [ ] Test a rerun and explain why it should not duplicate data.

### Daily knowledge check
- [ ] What is a watermark?
- [ ] What does idempotent mean?
- [ ] How do you handle a failed file without failing every unrelated file?
- [ ] Why log status and row/file counts?
- [ ] Full load vs incremental load?

**Deliverable:** Incremental-load design and test evidence.

**My notes**
- Incremental strategy:
- Rerun test result:
- Topics to revise:

---

## Day 12 — Integrate ADF and Databricks

**Why it matters:** This is where individual services become a real Data Engineering solution.

### Learn
- [ ] ADF orchestration vs Databricks transformation
- [ ] Passing parameters from ADF to a notebook
- [ ] Source-to-target flow
- [ ] Bronze, Silver and Gold processing
- [ ] Data quality and reconciliation
- [ ] Dependency management and failure handling
- [ ] Batch pipeline monitoring

### Hands-on
- [ ] Draw an end-to-end flow: source files → ADF ingestion → lake storage/Bronze → Databricks cleaning/Silver → Gold reporting table.
- [ ] Define what each service owns.
- [ ] If the environment supports it without extra cost, run a small integration test.
- [ ] Otherwise document the design and practise the notebook independently.

### Daily knowledge check
- [ ] Why use ADF and Databricks together?
- [ ] Which service orchestrates and which transforms?
- [ ] What parameters should be passed to a notebook?
- [ ] Where should validation and audit checks happen?
- [ ] How should failures be surfaced?

**Deliverable:** End-to-end architecture and one tested transformation.

**My notes**
- Architecture:
- Integration test:
- Topics to revise:

---

## Day 13 — Git, CI/CD, security and monitoring

**Why it matters:** Professional data solutions need controlled changes, secure credentials and observable deployments.

### Learn
- [ ] Git repository, clone, commit, push, pull and branches
- [ ] Development, test and production environments
- [ ] CI vs CD
- [ ] ADF Git integration and publish/ARM template concepts
- [ ] Parameterizing environment-specific settings
- [ ] Secrets and Azure Key Vault concepts
- [ ] Managed identity and least privilege
- [ ] Monitoring, alerts, logs and run history
- [ ] Cost awareness and compute shutdown

### Hands-on
- [ ] Commit a SQL script, notebook export or project documentation to Git.
- [ ] Draw a Dev → Test → Prod promotion flow.
- [ ] Identify which values must differ by environment.
- [ ] Explain how secrets should be stored rather than hardcoded.

### Daily knowledge check
- [ ] Git vs CI/CD?
- [ ] Why separate Dev and Prod?
- [ ] Why use Key Vault?
- [ ] What should you monitor after deployment?
- [ ] What is the purpose of a pull request?

**Deliverable:** Git commit and CI/CD deployment-flow diagram.

**My notes**
- Commit/repository:
- Deployment flow:
- Topics to revise:

---

## Day 14 — Capstone and assessment

**Why it matters:** You need to demonstrate that you can connect the concepts, not just define them.

### Capstone scenario

A retail company receives customer, product, order and sales files every day.

Design and explain:

- [ ] Source systems and file formats
- [ ] ADF ingestion and configuration
- [ ] Full vs incremental load
- [ ] Bronze, Silver and Gold layers
- [ ] PySpark cleaning and transformations
- [ ] SQL validation and reporting model
- [ ] Fact and dimension design
- [ ] Error handling, logging and rerun safety
- [ ] Git and Dev/Test/Prod deployment
- [ ] Monitoring, security and cost controls

### Final practical assessment
- [ ] Write 5 SQL queries, including a window function.
- [ ] Write 5 PySpark operations, including a join and deduplication.
- [ ] Explain driver, executor, partition, shuffle and Catalyst.
- [ ] Explain ADF pipeline, dataset, linked service, Integration Runtime, Lookup and ForEach.
- [ ] Explain incremental loading, watermark and idempotency.
- [ ] Draw and explain the complete architecture.

**Deliverable:** Mini-project README, architecture diagram, working examples and interview notes.

**My capstone notes**
- What I can explain independently:
- What I can build independently:
- Biggest gaps:
- Next project task:

---

# Daily study log

Duplicate this section for each study session.

## Day ___ — Date: ___

**Today's focus:**

### 1. Concepts learned
- 

### 2. Why these concepts are used in real projects
- 

### 3. Hands-on work completed
- [ ] 

### 4. Code/query/pipeline evidence
- Link to notebook, GitHub file or screenshot:

### 5. Explain it without notes
- My explanation:

### 6. Daily assessment
1. Question:
   - My answer:
   - Corrected answer:
2. Question:
   - My answer:
   - Corrected answer:
3. Question:
   - My answer:
   - Corrected answer:

### 7. Mistakes and corrections
- Mistake:
- Why it happened:
- Correction:

### 8. Confidence
- [ ] 0 — Not understood
- [ ] 1 — Recognise it, need help
- [ ] 2 — Can do it with notes
- [ ] 3 — Can do it independently and explain it

### 9. Tomorrow's revision
- 

---

# Final skills checklist

Rate each skill honestly at the end of Day 14.

| Skill area | Target capability | Confidence (0–3) | Evidence / notes |
|---|---|---|---|
| SQL | Joins, aggregations, CTEs and window queries | | |
| Python | Collections, loops, functions and exceptions | | |
| PySpark | Read, transform, join, aggregate and deduplicate DataFrames | | |
| Spark | Explain execution, partitions, shuffle and Catalyst | | |
| Databricks | Explain notebooks, Unity Catalog, Delta and medallion layers | | |
| ADF | Explain and build ingestion pipelines with parameters and control flow | | |
| Data Engineering | Explain modelling, incremental loading, quality and architecture | | |
| CI/CD | Explain Git workflow and Dev/Test/Prod deployment | | |

## Topics to study after the 14-day foundation sprint

Do not try to master all of these during the first two weeks. Add them to a later learning phase:

- Structured Streaming and Kafka
- Advanced Spark tuning and internals
- Advanced Python programming
- More dimensional modelling and SCD patterns
- Enterprise networking and private endpoints
- Infrastructure as Code and advanced deployment automation
- Advanced Power BI, Microsoft Fabric or other platforms when required by the target role

---

# Daily instruction to use with ChatGPT

Copy this prompt at the start of each study session:

> Start Day [number] of my 14-day Data Engineer plan. Teach one connected topic at a time using a real-world retail example. Explain what it is, why it is needed, where it fits in the architecture, and how it works. Show code or portal steps, then give me a hands-on task and interview questions. Check my answers, correct my mistakes, and do not move to the next topic until I can explain the current one. Keep Azure costs minimal and use Databricks Free Edition for Spark practice.

**The rule for these 14 days:** One roadmap. One connected example. Daily hands-on work. Daily recall. Honest progress tracking.



--------------------------------------------------------------------------------------------------------------



Yes — **the 14-day roadmap is enough to build a strong foundation**, but it is not enough by itself to become a job-ready Azure Data Engineer.

I recommend keeping it as your first learning phase and then following a second phase focused on practical projects and interview preparation.

## **What you will cover**

| Skill area       | Coverage                                         |
| ---------------- | ------------------------------------------------ |
| SQL              | Fundamentals, joins, CTEs, window functions      |
| Python           | Core concepts for data engineering               |
| PySpark          | DataFrames, transformations, joins, optimization |
| Databricks       | Spark architecture, Delta Lake, Medallion        |
| ADF              | Pipelines, Lookup, ForEach, incremental loading  |
| Data Engineering | ETL/ELT, architecture, data modelling            |
| Data Warehouse   | Fact/dimension tables, SCD                       |
| CI/CD            | Git, deployment, Dev/Test/Prod                   |
| Real projects    | End-to-end implementation                        |

## **What comes after 14 days?**

These are important topics to add in Phase 2:

1. Advanced SQL interview problems.
2. Advanced PySpark and performance tuning.
3. Delta Lake and incremental processing in depth.
4. Real-world ADF pipeline scenarios.
5. Data warehouse design and SCD Type 1/Type 2.
6. Data quality, logging, monitoring and error handling.
7. Azure security, Key Vault and managed identity.
8. CI/CD implementation with GitHub.
9. End-to-end project development.
10. Data Engineer interview preparation.

## **My recommendation**

Recommended learning approach

- **Phase 1 — 14 days:** Understand all important concepts.
- **Phase 2 — 30 days:** Deepen skills through hands-on exercises.
- **Phase 3 — 30 days:** Build two end-to-end portfolio projects.
- **Phase 4 — 15 days:** Interview preparation and revision.

You don't need to learn everything in one day. We will use one retail business example to connect SQL, PySpark, Databricks, ADF, data modelling and CI/CD.

**One important rule:** Don't just complete checkboxes. You should be able to explain the concept, write the code and solve a practical problem independently.

My suggestion is to treat the 14-day plan as your foundation, not your entire Data Engineer preparation.
