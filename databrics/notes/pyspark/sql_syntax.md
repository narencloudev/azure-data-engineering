# SQL Syntax – Complete Cheat Sheet

**Purpose:** Beginner-to-advanced SQL reference for Data Engineering, Databricks SQL, Azure SQL Database and SQL Server.

**Example database:** Employee and Department tables.

## 1. SQL Fundamentals – Basic Syntax

| Syntax | Category | Simple meaning | Example |
|---|---|---|---|
| `SELECT` | SQL keyword | Retrieves data | `SELECT * FROM employees;` |
| `FROM` | SQL keyword | Specifies source table | `FROM employees` |
| `;` | Statement terminator | Ends a SQL statement | `SELECT * FROM employees;` |
| `--` | Comment | Single-line comment | `-- Get employee data` |
| `/* */` | Comment | Multi-line comment | `/* Employee query */` |
| `AS` | Alias keyword | Gives a temporary name | `salary AS emp_salary` |
| `DISTINCT` | Modifier | Removes duplicate results | `SELECT DISTINCT city FROM employees;` |
| `*` | Wildcard | Selects all columns | `SELECT * FROM employees;` |

### Basic SELECT

```sql
SELECT emp_id, emp_name, salary
FROM employees;
```

Select all columns:

```sql
SELECT *
FROM employees;
```

Give columns aliases:

```sql
SELECT
    emp_name AS employee_name,
    salary AS monthly_salary
FROM employees;
```

## 2. SQL Data Types

| Data type | Category | Meaning | Example |
|---|---|---|---|
| `INT` | Numeric | Whole number | `100` |
| `BIGINT` | Numeric | Large whole number | `9876543210` |
| `SMALLINT` | Numeric | Small whole number | `100` |
| `DECIMAL(10,2)` | Numeric | Exact decimal | `25000.50` |
| `NUMERIC(10,2)` | Numeric | Exact decimal | `25000.50` |
| `FLOAT` | Numeric | Approximate decimal | `25.567` |
| `REAL` | Numeric | Approximate decimal | `25.5` |
| `VARCHAR(100)` | String | Variable-length text | `'Alice'` |
| `CHAR(10)` | String | Fixed-length text | `'ABC'` |
| `NVARCHAR(100)` | String | Unicode text (SQL Server) | `'Naren'` |
| `STRING` | String | Text (Databricks SQL) | `'Alice'` |
| `DATE` | Date | Date without time | `'2026-12-18'` |
| `TIME` | Time | Time of day | `'10:30:00'` |
| `DATETIME` | Date/time | Date and time (SQL Server) | `'2026-12-18 10:30:00'` |
| `TIMESTAMP` | Date/time | Timestamp (meaning varies by database) | `'2026-12-18 10:30:00'` |
| `BOOLEAN` | Logical | True or false (Databricks) | `TRUE` |
| `BIT` | Logical | 0 or 1 (SQL Server) | `1` |
| `BINARY` | Binary | Binary data | Binary value |

## 3. SQL Operators

### 3.1 Arithmetic operators

| Operator | Name | Example |
|---|---|---|
| `+` | Addition | `salary + 1000` |
| `-` | Subtraction | `salary - 1000` |
| `*` | Multiplication | `salary * 12` |
| `/` | Division | `salary / 12` |
| `%` | Modulus / remainder | `salary % 2` |

```sql
SELECT
    emp_name,
    salary,
    salary * 12 AS annual_salary
FROM employees;
```

### 3.2 Comparison operators

| Operator | Meaning | Example |
|---|---|---|
| `=` | Equal to | `salary = 50000` |
| `<>` | Not equal to | `salary <> 50000` |
| `!=` | Not equal to | `salary != 50000` |
| `>` | Greater than | `salary > 50000` |
| `<` | Less than | `salary < 50000` |
| `>=` | Greater than or equal | `salary >= 50000` |
| `<=` | Less than or equal | `salary <= 50000` |

### 3.3 Logical operators

| Operator | Meaning | Example |
|---|---|---|
| `AND` | Both conditions must be true | `salary > 30000 AND age > 25` |
| `OR` | At least one condition is true | `city = 'Hyderabad' OR city = 'Chennai'` |
| `NOT` | Reverses a condition | `NOT city = 'Hyderabad'` |

```sql
SELECT *
FROM employees
WHERE salary > 30000
AND city = 'Hyderabad';
```

### 3.4 Special comparison operators

| Operator | Meaning | Example |
|---|---|---|
| `BETWEEN` | Checks a range (inclusive) | `salary BETWEEN 30000 AND 60000` |
| `IN` | Checks values in a list | `city IN ('Hyderabad', 'Chennai')` |
| `NOT IN` | Excludes listed values | `city NOT IN ('Mumbai', 'Pune')` |
| `LIKE` | Pattern matching | `emp_name LIKE 'A%'` |
| `NOT LIKE` | Excludes a pattern | `emp_name NOT LIKE 'A%'` |
| `IS NULL` | Checks NULL | `salary IS NULL` |
| `IS NOT NULL` | Checks non-NULL | `salary IS NOT NULL` |
| `EXISTS` | Checks whether a subquery returns rows | `WHERE EXISTS (...)` |

## 4. Filtering Data – WHERE Clause

`WHERE` filters individual rows.

| Syntax | Meaning | Example |
|---|---|---|
| `WHERE` | Filters rows | `WHERE salary > 30000` |
| `AND` | Multiple conditions | `WHERE age > 25 AND salary > 30000` |
| `OR` | Alternative conditions | `WHERE city = 'Pune' OR city = 'Mumbai'` |
| `BETWEEN` | Range filtering | `WHERE age BETWEEN 25 AND 35` |
| `IN` | Match a list | `WHERE city IN ('Pune', 'Mumbai')` |
| `LIKE` | Pattern filtering | `WHERE emp_name LIKE 'A%'` |
| `IS NULL` | Find missing values | `WHERE manager_id IS NULL` |

### LIKE wildcard symbols

| Wildcard | Meaning | Example |
|---|---|---|
| `%` | Zero or more characters | `'A%'` |
| `_` | Exactly one character | `'_ob'` |
| `%A%` | Contains A | `LIKE '%A%'` |
| `'A%'` | Starts with A | `LIKE 'A%'` |
| `'%A'` | Ends with A | `LIKE '%A'` |

```sql
SELECT *
FROM employees
WHERE emp_name LIKE 'A%';
```

Finds names starting with A.

## 5. Sorting and Limiting Data

| Syntax | Category | Meaning | Example |
|---|---|---|---|
| `ORDER BY` | Sorting | Sorts results | `ORDER BY salary` |
| `ASC` | Ascending | Lowest to highest | `ORDER BY salary ASC` |
| `DESC` | Descending | Highest to lowest | `ORDER BY salary DESC` |
| `LIMIT` | Row limiting | Returns a maximum number of rows | `LIMIT 5` |
| `TOP` | SQL Server row limiting | Returns top rows | `SELECT TOP 5 * FROM employees;` |
| `OFFSET` | Pagination | Skips rows | `OFFSET 10 ROWS` |
| `FETCH NEXT` | Pagination | Returns next rows | `FETCH NEXT 5 ROWS ONLY` |

Databricks SQL:

```sql
SELECT *
FROM employees
ORDER BY salary DESC
LIMIT 5;
```

SQL Server:

```sql
SELECT TOP 5 *
FROM employees
ORDER BY salary DESC;
```

## 6. Aggregate Functions

Aggregate functions calculate a result from multiple rows.

| Function | Meaning | Example |
|---|---|---|
| `COUNT()` | Counts rows or non-NULL values | `COUNT(*)` |
| `SUM()` | Calculates total | `SUM(salary)` |
| `AVG()` | Calculates average | `AVG(salary)` |
| `MIN()` | Finds minimum | `MIN(salary)` |
| `MAX()` | Finds maximum | `MAX(salary)` |
| `COUNT(DISTINCT)` | Counts unique non-NULL values | `COUNT(DISTINCT city)` |

```sql
SELECT
    COUNT(*) AS total_employees,
    SUM(salary) AS total_salary,
    AVG(salary) AS average_salary,
    MIN(salary) AS minimum_salary,
    MAX(salary) AS maximum_salary
FROM employees;
```

## 7. GROUP BY and HAVING

| Syntax | Category | Meaning | Example |
|---|---|---|---|
| `GROUP BY` | Grouping | Groups rows with common values | `GROUP BY department` |
| `HAVING` | Group filtering | Filters aggregated groups | `HAVING AVG(salary) > 50000` |

### GROUP BY example

```sql
SELECT
    department,
    COUNT(*) AS employee_count,
    AVG(salary) AS average_salary
FROM employees
GROUP BY department;
```

### HAVING example

```sql
SELECT
    department,
    AVG(salary) AS average_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 50000;
```

**Remember:**

- WHERE filters rows before grouping.
- HAVING filters groups after grouping.

## 8. SQL Joins

Joins combine data from multiple tables.

Assume two tables:

**employees**

| emp_id | emp_name | dept_id |
|---|---|---|
| 1 | Alice | 101 |
| 2 | Bob | 102 |
| 3 | Charlie | 103 |

**departments**

| dept_id | dept_name |
|---|---|
| 101 | HR |
| 102 | IT |
| 104 | Finance |

| Join | Meaning |
|---|---|
| `INNER JOIN` | Only matching records from both tables |
| `LEFT JOIN` / `LEFT OUTER JOIN` | All left records and matching right records |
| `RIGHT JOIN` / `RIGHT OUTER JOIN` | All right records and matching left records |
| `FULL OUTER JOIN` | All records from both tables |
| `CROSS JOIN` | Every possible combination |
| `SELF JOIN` | Joins a table with itself |
| `LEFT ANTI JOIN` | Left records without a match (Databricks SQL) |
| `LEFT SEMI JOIN` | Left records with a match, returning only left columns (Databricks SQL) |

### INNER JOIN

```sql
SELECT
    e.emp_id,
    e.emp_name,
    d.dept_name
FROM employees e
INNER JOIN departments d
    ON e.dept_id = d.dept_id;
```

### LEFT JOIN

```sql
SELECT *
FROM employees e
LEFT JOIN departments d
    ON e.dept_id = d.dept_id;
```

### RIGHT JOIN

```sql
SELECT *
FROM employees e
RIGHT JOIN departments d
    ON e.dept_id = d.dept_id;
```

### FULL OUTER JOIN

```sql
SELECT *
FROM employees e
FULL OUTER JOIN departments d
    ON e.dept_id = d.dept_id;
```

### CROSS JOIN

```sql
SELECT *
FROM employees
CROSS JOIN departments;
```

### SELF JOIN

```sql
SELECT
    e.emp_name AS employee,
    m.emp_name AS manager
FROM employees e
LEFT JOIN employees m
    ON e.manager_id = m.emp_id;
```

### LEFT ANTI JOIN (Databricks SQL)

```sql
SELECT e.*
FROM employees e
LEFT ANTI JOIN departments d
    ON e.dept_id = d.dept_id;
```

### LEFT SEMI JOIN (Databricks SQL)

```sql
SELECT e.*
FROM employees e
LEFT SEMI JOIN departments d
    ON e.dept_id = d.dept_id;
```

## 9. Set Operators

Set operators combine or compare the results of multiple queries.

| Operator | Meaning | Duplicate handling |
|---|---|---|
| `UNION` | Combines query results | Removes duplicate rows |
| `UNION ALL` | Combines query results | Keeps duplicates |
| `INTERSECT` | Returns common rows | Removes duplicates |
| `EXCEPT` | Returns rows in first query but not second | Removes duplicates |

```sql
-- UNION
SELECT emp_name FROM employees
UNION
SELECT customer_name FROM customers;

-- UNION ALL
SELECT emp_name FROM employees
UNION ALL
SELECT customer_name FROM customers;

-- INTERSECT
SELECT city FROM employees
INTERSECT
SELECT city FROM customers;

-- EXCEPT
SELECT city FROM employees
EXCEPT
SELECT city FROM customers;
```

Both queries must return compatible numbers of columns and compatible data types.

## 10. Conditional Expressions – CASE WHEN

Used to apply business rules.

| Syntax | Meaning |
|---|---|
| `CASE` | Starts conditional expression |
| `WHEN` | Specifies a condition |
| `THEN` | Specifies the result when true |
| `ELSE` | Default result |
| `END` | Ends the expression |

```sql
SELECT
    emp_name,
    salary,
    CASE
        WHEN salary >= 60000 THEN 'High'
        WHEN salary >= 40000 THEN 'Medium'
        ELSE 'Low'
    END AS salary_category
FROM employees;
```

## 11. NULL Handling Functions

| Function | Database | Meaning |
|---|---|---|
| `COALESCE()` | Standard SQL / Databricks / SQL Server | Returns first non-NULL value |
| `ISNULL()` | SQL Server | Replaces NULL with a value |
| `IFNULL()` | Databricks SQL | Replaces NULL with a value |
| `NULLIF()` | Standard SQL | Returns NULL if two expressions are equal |
| `NVL()` | Databricks SQL | Replaces NULL with a value |

```sql
SELECT
    emp_name,
    COALESCE(salary, 0) AS salary
FROM employees;
```

SQL Server:

```sql
SELECT ISNULL(salary, 0)
FROM employees;
```

Databricks SQL:

```sql
SELECT IFNULL(salary, 0)
FROM employees;
```

## 12. String Functions

| Function | Meaning | Example |
|---|---|---|
| `UPPER()` | Converts to uppercase | `UPPER('alice')` |
| `LOWER()` | Converts to lowercase | `LOWER('ALICE')` |
| `TRIM()` | Removes leading/trailing spaces | `TRIM(' Alice ')` |
| `LTRIM()` | Removes leading spaces | `LTRIM(' Alice')` |
| `RTRIM()` | Removes trailing spaces | `RTRIM('Alice ')` |
| `LENGTH()` | Returns string length (Databricks) | `LENGTH('Alice')` |
| `LEN()` | Returns string length (SQL Server) | `LEN('Alice')` |
| `SUBSTRING()` | Extracts part of a string | `SUBSTRING('Alice', 1, 3)` |
| `CONCAT()` | Joins strings | `CONCAT('Data', 'Engineer')` |
| `REPLACE()` | Replaces text | `REPLACE('Data Lake', 'Lake', 'Warehouse')` |
| `INSTR()` | Finds substring position (Databricks) | `INSTR('Alice', 'i')` |
| `CHARINDEX()` | Finds substring position (SQL Server) | `CHARINDEX('i', 'Alice')` |
| `LEFT()` | Extracts characters from left | `LEFT('Alice', 2)` |
| `RIGHT()` | Extracts characters from right | `RIGHT('Alice', 2)` |

Example:

```sql
SELECT
    UPPER(emp_name) AS upper_name,
    LOWER(emp_name) AS lower_name,
    TRIM(emp_name) AS clean_name
FROM employees;
```

## 13. Date and Time Functions

| Function | Meaning | Example |
|---|---|---|
| `CURRENT_DATE()` | Current date | `CURRENT_DATE()` |
| `CURRENT_TIMESTAMP()` | Current timestamp | `CURRENT_TIMESTAMP()` |
| `YEAR()` | Extracts year | `YEAR(order_date)` |
| `MONTH()` | Extracts month | `MONTH(order_date)` |
| `DAY()` | Extracts day | `DAY(order_date)` |
| `DATEDIFF()` | Calculates date difference | `DATEDIFF(end_date, start_date)` (Databricks) |
| `DATE_ADD()` | Adds days to date | `DATE_ADD(order_date, 7)` (Databricks) |
| `DATE_SUB()` | Subtracts days from date | `DATE_SUB(order_date, 7)` (Databricks) |
| `DATE_FORMAT()` | Formats date | `DATE_FORMAT(order_date, 'yyyy-MM')` (Databricks) |
| `CAST()` | Converts data type | `CAST(order_date AS STRING)` |

SQL Server equivalents include `GETDATE()`, `DATEADD()`, `DATEDIFF()` and `FORMAT()`.

Example:

```sql
SELECT
    order_date,
    YEAR(order_date) AS order_year,
    MONTH(order_date) AS order_month
FROM orders;
```

## 14. Type Conversion Functions

| Syntax | Meaning | Example |
|---|---|---|
| `CAST()` | Converts data type | `CAST(salary AS INT)` |
| `CONVERT()` | Converts data type (SQL Server) | `CONVERT(INT, salary)` |
| `TRY_CAST()` | Attempts conversion; returns NULL on failure where supported | `TRY_CAST(value AS INT)` |
| `TRY_CONVERT()` | Safe conversion (SQL Server) | `TRY_CONVERT(INT, value)` |

```sql
SELECT
    CAST('100' AS INT) AS converted_value;
```

## 15. Subqueries

A subquery is a query inside another query.

| Type | Meaning |
|---|---|
| Scalar subquery | Returns one value |
| Multi-row subquery | Returns multiple rows |
| Correlated subquery | References the outer query |
| Nested subquery | Contains another subquery |

### Subquery with IN

```sql
SELECT *
FROM employees
WHERE dept_id IN (
    SELECT dept_id
    FROM departments
    WHERE dept_name = 'IT'
);
```

### Subquery with EXISTS

```sql
SELECT *
FROM departments d
WHERE EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.dept_id = d.dept_id
);
```

### Scalar subquery

```sql
SELECT *
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);
```

## 16. CTE – Common Table Expression

A CTE creates a named temporary result set that can be referenced within a SQL statement.

Syntax:

```sql
WITH cte_name AS (
    SELECT ...
)
SELECT *
FROM cte_name;
```

Example:

```sql
WITH department_salary AS (
    SELECT
        dept_id,
        AVG(salary) AS avg_salary
    FROM employees
    GROUP BY dept_id
)
SELECT *
FROM department_salary
WHERE avg_salary > 50000;
```

Multiple CTEs:

```sql
WITH employee_data AS (
    SELECT * FROM employees
),
high_salary AS (
    SELECT *
    FROM employee_data
    WHERE salary > 50000
)
SELECT *
FROM high_salary;
```

## 17. Window Functions

Window functions calculate values across related rows without collapsing them into one row per group.

### Common window functions

| Function | Meaning |
|---|---|
| `ROW_NUMBER()` | Assigns a unique sequential row number |
| `RANK()` | Assigns ranking with gaps after ties |
| `DENSE_RANK()` | Assigns ranking without gaps |
| `NTILE()` | Divides rows into buckets |
| `LAG()` | Accesses a previous row's value |
| `LEAD()` | Accesses a next row's value |
| `FIRST_VALUE()` | Gets first value in a window |
| `LAST_VALUE()` | Gets last value in a window |

### Important window clauses

| Syntax | Meaning |
|---|---|
| `OVER()` | Defines a window |
| `PARTITION BY` | Divides rows into groups |
| `ORDER BY` | Defines row order within a window |
| `ROWS BETWEEN` | Defines a row-based window frame |
| `RANGE BETWEEN` | Defines a value-based window frame |

### ROW_NUMBER example

```sql
SELECT
    emp_id,
    emp_name,
    department,
    salary,
    ROW_NUMBER() OVER (
        PARTITION BY department
        ORDER BY salary DESC
    ) AS row_num
FROM employees;
```

### RANK and DENSE_RANK

```sql
SELECT
    emp_name,
    salary,
    RANK() OVER (ORDER BY salary DESC) AS salary_rank,
    DENSE_RANK() OVER (ORDER BY salary DESC) AS dense_salary_rank
FROM employees;
```

### LAG and LEAD

```sql
SELECT
    emp_name,
    salary,
    LAG(salary) OVER (ORDER BY emp_id) AS previous_salary,
    LEAD(salary) OVER (ORDER BY emp_id) AS next_salary
FROM employees;
```

### Running total

```sql
SELECT
    emp_id,
    salary,
    SUM(salary) OVER (
        ORDER BY emp_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
FROM employees;
```

## 18. Table Creation – DDL

DDL = Data Definition Language.

Used to create and modify database objects.

| Command | Meaning | Example |
|---|---|---|
| `CREATE DATABASE` | Creates database | `CREATE DATABASE company;` |
| `CREATE SCHEMA` | Creates schema | `CREATE SCHEMA hr;` |
| `CREATE TABLE` | Creates table | `CREATE TABLE employees (...);` |
| `ALTER TABLE` | Changes table structure | `ALTER TABLE employees ADD email VARCHAR(100);` |
| `DROP TABLE` | Deletes table structure and data | `DROP TABLE employees;` |
| `TRUNCATE TABLE` | Removes all rows | `TRUNCATE TABLE employees;` |
| `CREATE VIEW` | Creates a view | `CREATE VIEW emp_view AS SELECT * FROM employees;` |
| `DROP VIEW` | Deletes a view | `DROP VIEW emp_view;` |
| `RENAME` | Renames an object | `ALTER TABLE employees RENAME TO staff;` (Databricks syntax) |

### CREATE TABLE

```sql
CREATE TABLE employees (
    emp_id INT,
    emp_name STRING,
    salary DECIMAL(10,2),
    department STRING
);
```

Note: `STRING` is Databricks syntax. For SQL Server, use `VARCHAR` or `NVARCHAR`.

### ALTER TABLE

Add a column:

```sql
ALTER TABLE employees
ADD email VARCHAR(100);
```

Change a column type:

```sql
-- SQL Server
ALTER TABLE employees
ALTER COLUMN salary DECIMAL(12,2);
```

### DROP and TRUNCATE

```sql
DROP TABLE employees;
```

Deletes the table.

```sql
TRUNCATE TABLE employees;
```

Removes all table rows while keeping the table structure.

## 19. Data Manipulation – DML

DML = Data Manipulation Language.

Used to insert, update and delete data.

| Command | Meaning |
|---|---|
| `INSERT` | Adds records |
| `UPDATE` | Changes existing records |
| `DELETE` | Deletes selected records |
| `MERGE` | Inserts, updates and optionally deletes based on matching conditions |

### INSERT

```sql
INSERT INTO employees
(emp_id, emp_name, salary)
VALUES
(1, 'Alice', 50000),
(2, 'Bob', 60000);
```

### INSERT using SELECT

```sql
INSERT INTO employees_archive
SELECT *
FROM employees;
```

### UPDATE

```sql
UPDATE employees
SET salary = 65000
WHERE emp_id = 1;
```

### DELETE

```sql
DELETE FROM employees
WHERE emp_id = 2;
```

**Important:** Always check your WHERE condition before running UPDATE or DELETE.

## 20. MERGE – Upsert Operations

MERGE combines INSERT, UPDATE and optionally DELETE operations using a matching condition.

Example:

```sql
MERGE INTO target_employees AS t
USING source_employees AS s
ON t.emp_id = s.emp_id

WHEN MATCHED THEN
    UPDATE SET
        t.emp_name = s.emp_name,
        t.salary = s.salary

WHEN NOT MATCHED THEN
    INSERT (emp_id, emp_name, salary)
    VALUES (s.emp_id, s.emp_name, s.salary);
```

| Clause | Meaning |
|---|---|
| `MERGE INTO` | Specifies target table |
| `USING` | Specifies source data |
| `ON` | Defines matching condition |
| `WHEN MATCHED` | Source record matches target |
| `UPDATE` | Updates matching record |
| `WHEN NOT MATCHED` | Source record has no target match |
| `INSERT` | Inserts new record |

**Data Engineering use cases:** Incremental loading, upserts, CDC processing and SCD Type 1.

## 21. Constraints

Constraints enforce rules on table data.

| Constraint | Meaning | Example |
|---|---|---|
| `PRIMARY KEY` | Uniquely identifies records | `emp_id INT PRIMARY KEY` |
| `FOREIGN KEY` | References another table | `FOREIGN KEY (dept_id) REFERENCES departments(dept_id)` |
| `NOT NULL` | Does not allow NULL | `emp_name VARCHAR(100) NOT NULL` |
| `UNIQUE` | Prevents duplicate values | `email VARCHAR(100) UNIQUE` |
| `CHECK` | Validates a condition | `CHECK (salary > 0)` |
| `DEFAULT` | Supplies a default value | `status VARCHAR(20) DEFAULT 'Active'` |

Example:

```sql
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10,2) CHECK (salary > 0),
    status VARCHAR(20) DEFAULT 'Active'
);
```

Note: Constraint enforcement and syntax vary between SQL engines. In Databricks, primary and foreign key constraints are generally informational rather than enforced in the same way as SQL Server.

## 22. Views and Temporary Views

| Object | Meaning |
|---|---|
| View | Saved query that behaves like a virtual table |
| Temporary view | Session-scoped view |
| Global temporary view | Shared temporary view within the supported scope |
| Materialized view | Stores precomputed query results where supported |

### Create a view

```sql
CREATE VIEW high_salary_employees AS
SELECT *
FROM employees
WHERE salary > 50000;
```

Use it:

```sql
SELECT *
FROM high_salary_employees;
```

### Temporary view – Databricks

```sql
CREATE OR REPLACE TEMP VIEW employee_view AS
SELECT *
FROM employees;
```

## 23. Indexes

Indexes help databases locate records more efficiently.

| Syntax | Meaning |
|---|---|
| `CREATE INDEX` | Creates an index |
| `CREATE UNIQUE INDEX` | Creates a unique index |
| `DROP INDEX` | Removes an index |

SQL Server example:

```sql
CREATE INDEX idx_employee_salary
ON employees(salary);
```

Databricks uses different data layout and optimization techniques, such as data skipping, clustering and liquid clustering; traditional SQL Server indexes are not generally created on Delta tables.

## 24. Transactions – TCL

TCL = Transaction Control Language.

| Command | Meaning |
|---|---|
| `BEGIN TRANSACTION` | Starts transaction |
| `COMMIT` | Saves transaction changes |
| `ROLLBACK` | Reverses uncommitted changes |
| `SAVE TRANSACTION` | Creates a savepoint (SQL Server) |

SQL Server example:

```sql
BEGIN TRANSACTION;

UPDATE employees
SET salary = 70000
WHERE emp_id = 1;

COMMIT TRANSACTION;
```

Rollback example:

```sql
BEGIN TRANSACTION;

DELETE FROM employees
WHERE emp_id = 1;

ROLLBACK TRANSACTION;
```

Transaction support and syntax depend on the database engine and table format.

## 25. Security Commands – DCL

DCL = Data Control Language.

| Command | Meaning | Example |
|---|---|---|
| `GRANT` | Gives permissions | `GRANT SELECT ON employees TO user1;` |
| `REVOKE` | Removes permissions | `REVOKE SELECT ON employees FROM user1;` |
| `DENY` | Explicitly denies permission (SQL Server) | `DENY DELETE ON employees TO user1;` |

## 26. Stored Procedures and Functions

### Stored procedure

A stored procedure is a reusable group of SQL statements.

SQL Server:

```sql
CREATE PROCEDURE GetEmployees
AS
BEGIN
    SELECT *
    FROM employees;
END;
```

Execute:

```sql
EXEC GetEmployees;
```

### User-defined function

A function returns a value or table, depending on its definition.

SQL Server example:

```sql
CREATE FUNCTION GetAnnualSalary
(
    @monthly_salary DECIMAL(10,2)
)
RETURNS DECIMAL(12,2)
AS
BEGIN
    RETURN @monthly_salary * 12;
END;
```

Use it:

```sql
SELECT dbo.GetAnnualSalary(50000);
```

Stored procedure and function syntax differs significantly between SQL Server and Databricks SQL.

## 27. Advanced SQL – Pivot and Unpivot

| Operation | Meaning |
|---|---|
| `PIVOT` | Converts rows into columns |
| `UNPIVOT` | Converts columns into rows |

Example: Pivot sales by year.

```sql
SELECT *
FROM (
    SELECT product, year, sales
    FROM sales_data
) AS source_data
PIVOT (
    SUM(sales)
    FOR year IN ([2025], [2026])
) AS pivot_table;
```

This is SQL Server-style syntax. Databricks supports its own PIVOT syntax.

## 28. SQL Query Execution Order

SQL is written in one order, but its logical processing happens in a different order.

### Written query

```sql
SELECT department, AVG(salary) AS avg_salary
FROM employees
WHERE salary > 30000
GROUP BY department
HAVING AVG(salary) > 40000
ORDER BY avg_salary DESC;
```

### Logical processing order

| Order | Clause | What happens |
|---:|---|---|
| 1 | `FROM` | Identifies source tables |
| 2 | `JOIN` / `ON` | Combines tables |
| 3 | `WHERE` | Filters rows |
| 4 | `GROUP BY` | Groups rows |
| 5 | `HAVING` | Filters groups |
| 6 | `SELECT` | Selects output columns and calculates expressions |
| 7 | `DISTINCT` | Removes duplicate output rows |
| 8 | `ORDER BY` | Sorts output |
| 9 | `LIMIT` / `OFFSET` / `FETCH` | Restricts returned rows |

The exact processing details can vary by SQL engine, but this is the standard logical order to learn.

## 29. Data Engineering – Important SQL Patterns

These are particularly useful for Azure Data Engineer and Databricks interviews.

### 29.1 Find duplicate records

```sql
SELECT
    emp_id,
    COUNT(*) AS duplicate_count
FROM employees
GROUP BY emp_id
HAVING COUNT(*) > 1;
```

### 29.2 Remove duplicates using ROW_NUMBER

```sql
WITH duplicate_data AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY emp_id
            ORDER BY updated_at DESC
        ) AS rn
    FROM employees
)
SELECT *
FROM duplicate_data
WHERE rn = 1;
```

This keeps the latest row per employee, assuming `updated_at` identifies the latest record. Add a tie-breaker if timestamps can be equal.

### 29.3 Find the second-highest salary

```sql
WITH salary_rank AS (
    SELECT
        emp_name,
        salary,
        DENSE_RANK() OVER (
            ORDER BY salary DESC
        ) AS rnk
    FROM employees
)
SELECT *
FROM salary_rank
WHERE rnk = 2;
```

### 29.4 Find employees earning more than department average

```sql
SELECT *
FROM (
    SELECT
        emp_name,
        department,
        salary,
        AVG(salary) OVER (
            PARTITION BY department
        ) AS dept_avg_salary
    FROM employees
) AS employee_data
WHERE salary > dept_avg_salary;
```

### 29.5 Incremental loading using a watermark

```sql
SELECT *
FROM source_bookings
WHERE booking_date > '2026-12-01'
  AND booking_date <= '2026-12-18';
```

In production, the date values are usually parameters or retrieved from a control/watermark table.

### 29.6 Find records missing in the target

```sql
SELECT s.*
FROM source_employees s
LEFT JOIN target_employees t
    ON s.emp_id = t.emp_id
WHERE t.emp_id IS NULL;
```

### 29.7 SCD Type 1 – Update existing records

Use `MERGE` to update changed attributes and insert new records.

### 29.8 SCD Type 2 – Maintain history

Typical columns:

| Column | Purpose |
|---|---|
| `customer_id` | Business key |
| `customer_name` | Customer name |
| `effective_start_date` | Start of record validity |
| `effective_end_date` | End of record validity |
| `is_current` | Indicates current record |

Use MERGE or staged update/insert logic to expire the previous version and insert a new version.

## 30. SQL Command Categories – Quick Reference

| Category | Full form | Main commands | Purpose |
|---|---|---|---|
| DDL | Data Definition Language | CREATE, ALTER, DROP, TRUNCATE | Defines database structures |
| DML | Data Manipulation Language | INSERT, UPDATE, DELETE, MERGE | Modifies data |
| DQL | Data Query Language | SELECT | Retrieves data |
| DCL | Data Control Language | GRANT, REVOKE, DENY | Manages permissions |
| TCL | Transaction Control Language | BEGIN, COMMIT, ROLLBACK | Controls transactions |

Note: DQL is a common teaching classification; some references classify SELECT under DML.

## 31. SQL Server vs Databricks SQL – Important Differences

| Feature | SQL Server / Azure SQL | Databricks SQL |
|---|---|---|
| Text data type | VARCHAR, NVARCHAR | STRING |
| Current date | GETDATE() / CAST(GETDATE() AS DATE) | CURRENT_DATE() |
| Current timestamp | GETDATE() / SYSDATETIME() | CURRENT_TIMESTAMP() |
| Row limit | TOP 10 | LIMIT 10 |
| String length | LEN() | LENGTH() |
| Null replacement | ISNULL() | COALESCE() / IFNULL() |
| Date addition | DATEADD() | DATE_ADD() |
| Temporary view | Not a standard SQL Server object | CREATE TEMP VIEW |
| Upsert | MERGE | MERGE INTO |
| Identity column | IDENTITY | GENERATED ... AS IDENTITY (supported configurations) |
| Indexing | Traditional indexes | Delta optimization, data skipping, clustering |
| Stored procedures | Supported | SQL scripting/procedures support depends on environment and feature availability |

## 32. SQL Learning Order

Follow this order rather than trying to memorize everything at once.

| Stage | Topics | Learning priority |
|---|---|---|
| 1 | SELECT, FROM, WHERE, DISTINCT, aliases | Foundation |
| 2 | Operators, IN, BETWEEN, LIKE, NULL | Foundation |
| 3 | ORDER BY, LIMIT, TOP | Foundation |
| 4 | COUNT, SUM, AVG, MIN, MAX | Intermediate |
| 5 | GROUP BY, HAVING | Intermediate |
| 6 | INNER, LEFT, RIGHT, FULL, SELF JOIN | Intermediate |
| 7 | UNION, UNION ALL, INTERSECT, EXCEPT | Intermediate |
| 8 | CASE WHEN, COALESCE, CAST | Intermediate |
| 9 | String and date functions | Intermediate |
| 10 | Subqueries and CTEs | Advanced |
| 11 | ROW_NUMBER, RANK, DENSE_RANK, LAG, LEAD | Advanced |
| 12 | CREATE, ALTER, DROP, INSERT, UPDATE, DELETE | Data Engineering |
| 13 | MERGE, incremental loads, deduplication | Data Engineering |
| 14 | Views, indexes, constraints, transactions | Advanced |
| 15 | SCD Type 1, SCD Type 2, performance tuning | Job-ready |

---

## 33. Quick SQL Revision Rules

| Remember | Meaning |
|---|---|
| SELECT | What data do I want? |
| FROM | Where does the data come from? |
| WHERE | Which rows do I need? |
| JOIN | Which tables do I combine? |
| GROUP BY | How do I group the data? |
| HAVING | Which groups do I need? |
| ORDER BY | How should I sort the result? |
| DISTINCT | Do I need unique rows? |
| CASE WHEN | Do I need conditional logic? |
| CTE | Do I need a named intermediate query? |
| Window function | Do I need calculations across rows without collapsing them? |
| MERGE | Do I need to synchronize source and target data? |

**Final learning advice:** Understand what each command does, when to use it, and what result it produces. Practise the SQL first, then implement the same transformations using PySpark DataFrame APIs.