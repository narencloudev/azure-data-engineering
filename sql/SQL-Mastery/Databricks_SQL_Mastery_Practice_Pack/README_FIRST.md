# Databricks SQL Mastery – Practice Pack

## Import into Databricks
1. Download and unzip this archive.
2. In Databricks Workspace, choose **Import** (or **Import folder**, depending on your UI).
3. Upload the `.ipynb` notebooks into a folder such as `SQL-Mastery`.
4. Open `00_Setup_Practice_Database` first.
5. Run the setup cells to create a dedicated `datamodeling.sql_practice` schema and sample Delta tables.
6. Complete the notebooks in numerical order.

## Important safety notes
- The setup creates/replaces only the practice tables in `datamodeling.sql_practice`.
- It does not drop your catalog or your existing Bronze/Silver/Gold project schemas.
- Some examples that mutate tables (UPDATE, DELETE, MERGE) change the practice dataset. Re-run the setup notebook to reset the sample tables.
- Do not run VACUUM or destructive maintenance commands on important project data while learning.

## Notebook style
- Markdown explains meaning, when to use it, syntax, pitfalls and advanced considerations.
- SQL cells contain runnable Databricks SQL examples.
- Blank SQL cells are for independent practice.
- Use a SQL Warehouse for `%sql` cells, or a notebook attached to compatible compute with SQL support.

## Dialect notes
This pack targets Databricks SQL / Spark SQL. The uploaded transcript also mentions generic SQL, PostgreSQL and SQL Server syntax. Where syntax is not portable (procedures, triggers, indexes, transactions, identity, ALTER TABLE), the notebooks call that out. Always check feature availability for your Databricks SQL warehouse/runtime.

## Suggested practice loop
1. Attempt exercises without copying.
2. Write down the requirement in plain English.
3. Identify output columns and row grain.
4. Build the query incrementally.
5. Run and inspect results.
6. Explain why the query works.
7. Reattempt missed exercises after a day and again after a week.
