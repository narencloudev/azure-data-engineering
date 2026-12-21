# **SQL Complete Cheat Sheet – Beginner to Advanced**

I'll use **SQL Server syntax** for examples. The examples are intentionally simple so you can quickly revise them and understand when to use each command.

## **🟢 1. Beginner Level**

### **1.1 Query Data (SELECT)**

| Concept                 | Meaning                   | Example                                           | Important rule                                           |
| ----------------------- | ------------------------- | ------------------------------------------------- | -------------------------------------------------------- |
| SELECT                  | Retrieve data             | `SELECT * FROM Employees;`                        | SELECT specifies which columns to retrieve.              |
| SELECT specific columns | Retrieve selected columns | `SELECT Name, Salary FROM Employees;`             | Separate columns with commas.                            |
| DISTINCT                | Remove duplicates         | `SELECT DISTINCT Department FROM Employees;`      | DISTINCT applies to the combination of selected columns. |
| TOP                     | Limit returned rows       | `SELECT TOP 5 * FROM Employees;`                  | Use ORDER BY if you need predictable top records.        |
| ORDER BY                | Sort results              | `SELECT * FROM Employees ORDER BY Salary DESC;`   | ASC = ascending; DESC = descending.                      |
| Alias                   | Rename output column      | `SELECT Salary AS EmployeeSalary FROM Employees;` | AS is optional in SQL Server.                            |

### **1.2 DDL Commands**

DDL = Data Definition Language. Used to define or change database structures.

| Command  | Meaning               | Example                                              | Important rule                        |
| -------- | --------------------- | ---------------------------------------------------- | ------------------------------------- |
| CREATE   | Create an object      | `CREATE TABLE Employees (ID INT, Name VARCHAR(50));` | Defines a new object.                 |
| ALTER    | Modify structure      | `ALTER TABLE Employees ADD Salary DECIMAL(10,2);`    | Changes an existing object.           |
| DROP     | Delete an object      | `DROP TABLE Employees;`                              | Removes the object and its data.      |
| TRUNCATE | Remove all table rows | `TRUNCATE TABLE Employees;`                          | Removes all rows; no WHERE condition. |
| RENAME   | Rename an object      | `EXEC sp_rename 'Employees', 'Staff';`               | SQL Server uses `sp_rename`.          |

### **1.3 DML Commands**

DML = Data Manipulation Language. Used to work with table data.

| Command | Meaning        | Example                                                | Important rule                           |
| ------- | -------------- | ------------------------------------------------------ | ---------------------------------------- |
| INSERT  | Add records    | `INSERT INTO Employees (ID, Name) VALUES (1, 'John');` | Values must match the column data types. |
| UPDATE  | Modify records | `UPDATE Employees SET Salary = 50000 WHERE ID = 1;`    | Always check the WHERE condition.        |
| DELETE  | Delete records | `DELETE FROM Employees WHERE ID = 1;`                  | Without WHERE, all rows are deleted.     |

## **🟡 2. Intermediate Level**

### **2.1 Filtering Data**

| Concept | Meaning               | Example                                         | Important rule                                       |
| ------- | --------------------- | ----------------------------------------------- | ---------------------------------------------------- |
| WHERE   | Filter rows           | `SELECT * FROM Employees WHERE Salary > 50000;` | Filters individual rows before grouping.             |
| AND     | Both conditions true  | `WHERE Salary > 50000 AND Dept = 'IT'`          | Both conditions must be true.                        |
| OR      | Either condition true | `WHERE Dept = 'IT' OR Dept = 'HR'`              | At least one condition must be true.                 |
| NOT     | Reverse condition     | `WHERE NOT Dept = 'HR'`                         | Negates a condition.                                 |
| IN      | Match multiple values | `WHERE Dept IN ('IT', 'HR')`                    | Equivalent to multiple OR conditions.                |
| BETWEEN | Match a range         | `WHERE Salary BETWEEN 30000 AND 60000`          | Includes both boundaries.                            |
| LIKE    | Pattern matching      | `WHERE Name LIKE 'A%'`                          | `%` = any number of characters; `_` = one character. |
| IS NULL | Find missing values   | `WHERE ManagerID IS NULL`                       | Use IS NULL, not `= NULL`.                           |

### **2.2 SQL Joins – Basics and Advanced**

| Join            | Meaning                                   | Example                                                                                         | Important rule                              |
| --------------- | ----------------------------------------- | ----------------------------------------------------------------------------------------------- | ------------------------------------------- |
| INNER JOIN      | Matching rows from both tables            | `SELECT * FROM A INNER JOIN B ON A.ID = B.ID;`                                                  | Only matching records.                      |
| LEFT JOIN       | All left rows + matching right rows       | `SELECT * FROM A LEFT JOIN B ON A.ID = B.ID;`                                                   | Unmatched right-side columns become NULL.   |
| RIGHT JOIN      | All right rows + matching left rows       | `SELECT * FROM A RIGHT JOIN B ON A.ID = B.ID;`                                                  | Unmatched left-side columns become NULL.    |
| FULL OUTER JOIN | All rows from both tables                 | `SELECT * FROM A FULL OUTER JOIN B ON A.ID = B.ID;`                                             | Matching and nonmatching records.           |
| CROSS JOIN      | Every possible combination                | `SELECT * FROM A CROSS JOIN B;`                                                                 | 3 rows × 4 rows = 12 rows.                  |
| SELF JOIN       | Join a table to itself                    | `SELECT E.Name, M.Name FROM Employees E JOIN Employees M ON E.ManagerID = M.ID;`                | Use aliases to distinguish table instances. |
| NON-EQUI JOIN   | Join using conditions other than equality | `SELECT * FROM Employees E JOIN SalaryGrade G ON E.Salary BETWEEN G.MinSalary AND G.MaxSalary;` | Can use inequalities and ranges.            |

**Remember:** A JOIN condition belongs in ON. A filtering condition usually belongs in WHERE.

### **2.3 Set Operators**

| Operator  | Meaning                                      | Example                                        | Important rule                                                  |
| --------- | -------------------------------------------- | ---------------------------------------------- | --------------------------------------------------------------- |
| UNION     | Combine results and remove duplicates        | `SELECT ID FROM A UNION SELECT ID FROM B;`     | Same number of columns and compatible data types.               |
| UNION ALL | Combine results including duplicates         | `SELECT ID FROM A UNION ALL SELECT ID FROM B;` | Usually faster than UNION because it doesn't remove duplicates. |
| INTERSECT | Return common records                        | `SELECT ID FROM A INTERSECT SELECT ID FROM B;` | Returns distinct common rows.                                   |
| EXCEPT    | Return records in first query but not second | `SELECT ID FROM A EXCEPT SELECT ID FROM B;`    | Order matters: A minus B.                                       |

### **2.4 SQL Functions**

| Function    | Meaning                            | Example                                                   | Important rule                          |
| ----------- | ---------------------------------- | --------------------------------------------------------- | --------------------------------------- |
| UPPER()     | Convert to uppercase               | `SELECT UPPER(Name) FROM Employees;`                      | Changes letter case in output.          |
| LOWER()     | Convert to lowercase               | `SELECT LOWER(Name) FROM Employees;`                      | Changes letter case in output.          |
| LEN()       | Count characters                   | `SELECT LEN(Name) FROM Employees;`                        | SQL Server LEN ignores trailing spaces. |
| TRIM()      | Remove leading and trailing spaces | `SELECT TRIM(Name) FROM Employees;`                       | Does not remove spaces inside text.     |
| SUBSTRING() | Extract part of text               | `SELECT SUBSTRING(Name, 1, 3) FROM Employees;`            | Syntax: expression, start, length.      |
| REPLACE()   | Replace text                       | `SELECT REPLACE(Name, 'John', 'Jack') FROM Employees;`    | Replaces matching occurrences.          |
| CONCAT()    | Combine strings                    | `SELECT CONCAT(FirstName, ' ', LastName) FROM Employees;` | Handles NULL inputs as empty strings.   |
| ABS()       | Absolute value                     | `SELECT ABS(-100);`                                       | Returns 100.                            |
| ROUND()     | Round a number                     | `SELECT ROUND(123.456, 2);`                               | Returns 123.46.                         |
| CEILING()   | Round upward                       | `SELECT CEILING(12.2);`                                   | Returns 13.                             |
| FLOOR()     | Round downward                     | `SELECT FLOOR(12.8);`                                     | Returns 12.                             |
| GETDATE()   | Current date and time              | `SELECT GETDATE();`                                       | Uses SQL Server system date/time.       |
| DATEADD()   | Add date interval                  | `SELECT DATEADD(DAY, 7, GETDATE());`                      | Adds 7 days.                            |
| DATEDIFF()  | Difference between dates           | `SELECT DATEDIFF(DAY, '2026-01-01', '2026-01-10');`       | Counts date-part boundaries crossed.    |
| YEAR()      | Extract year                       | `SELECT YEAR(GETDATE());`                                 | Returns year.                           |
| MONTH()     | Extract month                      | `SELECT MONTH(GETDATE());`                                | Returns month number.                   |
| DAY()       | Extract day                        | `SELECT DAY(GETDATE());`                                  | Returns day of month.                   |

### **2.5 NULL Functions**

| Function   | Meaning                     | Example                                                          | Important rule                                                                     |
| ---------- | --------------------------- | ---------------------------------------------------------------- | ---------------------------------------------------------------------------------- |
| ISNULL()   | Replace NULL                | `SELECT ISNULL(Commission, 0) FROM Employees;`                   | SQL Server-specific; replacement is converted to the first expression's data type. |
| COALESCE() | Return first non-NULL value | `SELECT COALESCE(Phone, Email, 'Not Available') FROM Employees;` | Can accept multiple expressions.                                                   |
| NULLIF()   | Return NULL if values match | `SELECT NULLIF(Salary, 0) FROM Employees;`                       | Useful to avoid division by zero.                                                  |

### **2.6 CASE Statement**

| Concept           | Meaning             | Example                                                                                 | Important rule                        |
| ----------------- | ------------------- | --------------------------------------------------------------------------------------- | ------------------------------------- |
| CASE WHEN         | Conditional logic   | `SELECT CASE WHEN Salary > 50000 THEN 'High' ELSE 'Low' END FROM Employees;`            | Evaluates conditions in order.        |
| Multiple WHEN     | Multiple conditions | `CASE WHEN Salary > 80000 THEN 'High' WHEN Salary > 40000 THEN 'Medium' ELSE 'Low' END` | First matching WHEN is selected.      |
| CASE without ELSE | Default NULL        | `CASE WHEN Salary > 50000 THEN 'High' END`                                              | Returns NULL if no condition matches. |

### **2.7 Aggregate Functions**

| Function | Meaning                       | Example                                                                   | Important rule                                   |
| -------- | ----------------------------- | ------------------------------------------------------------------------- | ------------------------------------------------ |
| COUNT()  | Count rows or non-NULL values | `SELECT COUNT(*) FROM Employees;`                                         | COUNT(\*) counts all rows.                       |
| SUM()    | Calculate total               | `SELECT SUM(Salary) FROM Employees;`                                      | Ignores NULL values.                             |
| AVG()    | Calculate average             | `SELECT AVG(Salary) FROM Employees;`                                      | Ignores NULL values.                             |
| MIN()    | Find minimum                  | `SELECT MIN(Salary) FROM Employees;`                                      | Ignores NULL values.                             |
| MAX()    | Find maximum                  | `SELECT MAX(Salary) FROM Employees;`                                      | Ignores NULL values.                             |
| GROUP BY | Group rows                    | `SELECT Dept, COUNT(*) FROM Employees GROUP BY Dept;`                     | Non-aggregated selected columns must be grouped. |
| HAVING   | Filter groups                 | `SELECT Dept, COUNT(*) FROM Employees GROUP BY Dept HAVING COUNT(*) > 5;` | HAVING is used after GROUP BY logically.         |

Very important interview rule

**WHERE vs HAVING**

| WHERE                                             | HAVING                       |
| ------------------------------------------------- | ---------------------------- |
| Filters individual rows                           | Filters groups               |
| Applied before GROUP BY                           | Applied after GROUP BY       |
| Normally cannot use aggregate conditions directly | Can use aggregate conditions |
| `WHERE Salary > 50000`                            | `HAVING COUNT(*) > 5`        |

### **2.8 Window Functions**

Window functions calculate results across related rows without collapsing individual rows.

| Function             | Meaning                   | Example                                                                          | Important rule                                                      |
| -------------------- | ------------------------- | -------------------------------------------------------------------------------- | ------------------------------------------------------------------- |
| OVER()               | Define window             | `SUM(Salary) OVER()`                                                             | Calculates over the entire result set if no partition is specified. |
| PARTITION BY         | Divide into groups        | `SUM(Salary) OVER(PARTITION BY Dept)`                                            | Each department gets its own calculation.                           |
| ORDER BY inside OVER | Define row order          | `ROW_NUMBER() OVER(ORDER BY Salary DESC)`                                        | Determines the window calculation order.                            |
| ROWS                 | Define physical row frame | `SUM(Salary) OVER(ORDER BY ID ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)` | Controls which rows participate in the calculation.                 |

**Window Aggregate Functions**

| Function       | Meaning                | Example                               | Important rule                      |
| -------------- | ---------------------- | ------------------------------------- | ----------------------------------- |
| SUM() OVER()   | Running or group total | `SUM(Salary) OVER(PARTITION BY Dept)` | Does not reduce the number of rows. |
| AVG() OVER()   | Group average          | `AVG(Salary) OVER(PARTITION BY Dept)` | Each row retains its own details.   |
| COUNT() OVER() | Group count            | `COUNT(*) OVER(PARTITION BY Dept)`    | Counts rows in each window.         |
| MIN() OVER()   | Group minimum          | `MIN(Salary) OVER(PARTITION BY Dept)` | Returns minimum for each partition. |
| MAX() OVER()   | Group maximum          | `MAX(Salary) OVER(PARTITION BY Dept)` | Returns maximum for each partition. |

**Window Ranking Functions**

| Function     | Meaning                  | Example                                   | Important rule                                     |
| ------------ | ------------------------ | ----------------------------------------- | -------------------------------------------------- |
| ROW_NUMBER() | Unique sequential number | `ROW_NUMBER() OVER(ORDER BY Salary DESC)` | Always assigns a different number to each row.     |
| RANK()       | Ranking with gaps        | `RANK() OVER(ORDER BY Salary DESC)`       | Ties receive the same rank; next rank is skipped.  |
| DENSE_RANK() | Ranking without gaps     | `DENSE_RANK() OVER(ORDER BY Salary DESC)` | Ties receive the same rank; no skipped ranks.      |
| NTILE()      | Divide rows into buckets | `NTILE(4) OVER(ORDER BY Salary)`          | Divides rows into four approximately equal groups. |

**Window Value Functions**

| Function      | Meaning                | Example                                                                                                                    | Important rule                                                               |
| ------------- | ---------------------- | -------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------- |
| LAG()         | Get previous row value | `LAG(Salary) OVER(ORDER BY ID)`                                                                                            | Looks backward.                                                              |
| LEAD()        | Get next row value     | `LEAD(Salary) OVER(ORDER BY ID)`                                                                                           | Looks forward.                                                               |
| FIRST_VALUE() | Get first value        | `FIRST_VALUE(Salary) OVER(PARTITION BY Dept ORDER BY Salary DESC)`                                                         | Returns first value in the window frame.                                     |
| LAST_VALUE()  | Get last value         | `LAST_VALUE(Salary) OVER(PARTITION BY Dept ORDER BY Salary DESC ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING)` | Specify the full frame when you want the last value of the entire partition. |

## **🔴 3. Advanced Level**

### **3.1 Subqueries**

| Concept             | Meaning                        | Example                                                                                                 | Important rule                                 |
| ------------------- | ------------------------------ | ------------------------------------------------------------------------------------------------------- | ---------------------------------------------- |
| Scalar subquery     | Returns one value              | `SELECT * FROM Employees WHERE Salary > (SELECT AVG(Salary) FROM Employees);`                           | Must return one value in this comparison.      |
| Multi-row subquery  | Returns multiple rows          | `SELECT * FROM Employees WHERE DeptID IN (SELECT ID FROM Departments);`                                 | Use IN or another suitable multi-row operator. |
| Correlated subquery | Depends on outer query         | `SELECT * FROM Employees E WHERE Salary > (SELECT AVG(Salary) FROM Employees WHERE DeptID = E.DeptID);` | Evaluated logically for each outer row.        |
| EXISTS              | Check whether rows exist       | `SELECT * FROM Departments D WHERE EXISTS (SELECT 1 FROM Employees E WHERE E.DeptID = D.ID);`           | Returns true when the subquery finds a row.    |
| NOT EXISTS          | Check whether rows don't exist | `SELECT * FROM Departments D WHERE NOT EXISTS (SELECT 1 FROM Employees E WHERE E.DeptID = D.ID);`       | Useful for finding unmatched records.          |

### **3.2 Common Table Expressions (CTE)**

| Concept       | Meaning                     | Example                                                                                               | Important rule                                            |
| ------------- | --------------------------- | ----------------------------------------------------------------------------------------------------- | --------------------------------------------------------- |
| CTE           | Temporary named result set  | `WITH HighSalary AS (SELECT * FROM Employees WHERE Salary > 50000) SELECT * FROM HighSalary;`         | Defined using WITH.                                       |
| Multiple CTEs | Define multiple result sets | `WITH A AS (SELECT * FROM Employees), B AS (SELECT * FROM Departments) SELECT * FROM A CROSS JOIN B;` | Separate CTEs using commas.                               |
| Recursive CTE | Reference itself repeatedly | `WITH CTE AS (...) SELECT * FROM CTE;`                                                                | Uses anchor and recursive members separated by UNION ALL. |

**Important:** In SQL Server, if another statement precedes a CTE, terminate that statement with a semicolon.

### **3.3 Views**

| Concept     | Meaning                | Example                                                                        | Important rule                                                         |
| ----------- | ---------------------- | ------------------------------------------------------------------------------ | ---------------------------------------------------------------------- |
| CREATE VIEW | Create a virtual table | `CREATE VIEW IT_Employees AS SELECT * FROM Employees WHERE Dept = 'IT';`       | Stores the query definition, not normally a separate copy of the data. |
| Query View  | Retrieve view data     | `SELECT * FROM IT_Employees;`                                                  | Query it like a table.                                                 |
| ALTER VIEW  | Modify view definition | `ALTER VIEW IT_Employees AS SELECT ID, Name FROM Employees WHERE Dept = 'IT';` | Changes existing view definition.                                      |
| DROP VIEW   | Delete view            | `DROP VIEW IT_Employees;`                                                      | Does not delete the underlying table data.                             |

### **3.4 CTAS and Temporary Tables**

| Concept                | Meaning                           | Example                                                         | Important rule                                           |
| ---------------------- | --------------------------------- | --------------------------------------------------------------- | -------------------------------------------------------- |
| SELECT INTO            | Create a table from query results | `SELECT * INTO HighSalary FROM Employees WHERE Salary > 50000;` | Creates a new table; table must not already exist.       |
| Temporary Table        | Store temporary data              | `CREATE TABLE #TempEmployees (ID INT, Name VARCHAR(50));`       | Local temporary table starts with #.                     |
| Global Temporary Table | Shared temporary table            | `CREATE TABLE ##GlobalTemp (ID INT);`                           | Starts with ##; visible across sessions while it exists. |
| Insert into Temp       | Add temporary data                | `INSERT INTO #TempEmployees SELECT ID, Name FROM Employees;`    | Column counts and types must match.                      |
| Drop Temp              | Remove temporary table            | `DROP TABLE #TempEmployees;`                                    | Can also be dropped automatically when its session ends. |

### **3.5 Compare Advanced Techniques**

| Technique   | Meaning                     | Important rule                                         |
| ----------- | --------------------------- | ------------------------------------------------------ |
| Subquery    | Query inside another query  | Useful for nested filtering and calculations.          |
| CTE         | Named query result          | Useful for readability and multi-step transformations. |
| View        | Stored query definition     | Reusable database object.                              |
| Temp Table  | Temporary physical table    | Can be indexed and reused across multiple statements.  |
| SELECT INTO | Create and populate a table | Useful for creating a table from query output.         |

### **3.6 Stored Procedures**

| Concept          | Meaning                   | Example                                                                           | Important rule                |
| ---------------- | ------------------------- | --------------------------------------------------------------------------------- | ----------------------------- |
| CREATE PROCEDURE | Create reusable SQL logic | `CREATE PROCEDURE GetEmployees AS SELECT * FROM Employees;`                       | Defines a stored procedure.   |
| EXEC             | Execute procedure         | `EXEC GetEmployees;`                                                              | Runs the procedure.           |
| Parameters       | Pass input values         | `CREATE PROCEDURE GetEmployee @ID INT AS SELECT * FROM Employees WHERE ID = @ID;` | Declare parameters with @.    |
| ALTER PROCEDURE  | Modify procedure          | `ALTER PROCEDURE GetEmployees AS SELECT ID, Name FROM Employees;`                 | Changes existing procedure.   |
| DROP PROCEDURE   | Delete procedure          | `DROP PROCEDURE GetEmployees;`                                                    | Removes procedure definition. |

### **3.7 Triggers**

| Concept      | Meaning                                  | Example                                                                               | Important rule                            |
| ------------ | ---------------------------------------- | ------------------------------------------------------------------------------------- | ----------------------------------------- |
| AFTER INSERT | Runs after insert                        | `CREATE TRIGGER trg_Insert ON Employees AFTER INSERT AS SELECT * FROM inserted;`      | Runs after successful insert.             |
| AFTER UPDATE | Runs after update                        | `CREATE TRIGGER trg_Update ON Employees AFTER UPDATE AS SELECT * FROM inserted;`      | Uses inserted and deleted logical tables. |
| AFTER DELETE | Runs after delete                        | `CREATE TRIGGER trg_Delete ON Employees AFTER DELETE AS SELECT * FROM deleted;`       | Deleted contains the old deleted rows.    |
| INSTEAD OF   | Runs instead of the triggering operation | `CREATE TRIGGER trg_Instead ON Employees INSTEAD OF DELETE AS SELECT * FROM deleted;` | Replaces the normal operation.            |

**Important:** Triggers must handle multiple affected rows. Do not assume inserted or deleted contains only one row.

### **3.8 Indexes**

| Concept            | Meaning                               | Example                                                     | Important rule                             |
| ------------------ | ------------------------------------- | ----------------------------------------------------------- | ------------------------------------------ |
| CREATE INDEX       | Create index                          | `CREATE INDEX IX_Employees_Name ON Employees(Name);`        | Helps SQL Server find rows efficiently.    |
| UNIQUE INDEX       | Prevent duplicate indexed values      | `CREATE UNIQUE INDEX IX_Email ON Employees(Email);`         | Indexed values must be unique.             |
| CLUSTERED INDEX    | Defines the table's row storage order | `CREATE CLUSTERED INDEX IX_ID ON Employees(ID);`            | Only one clustered index per table.        |
| NONCLUSTERED INDEX | Separate index structure              | `CREATE NONCLUSTERED INDEX IX_Salary ON Employees(Salary);` | Multiple nonclustered indexes are allowed. |
| DROP INDEX         | Remove index                          | `DROP INDEX IX_Employees_Name ON Employees;`                | Removes the index, not the table data.     |

### **3.9 Execution Plan**

| Concept        | Meaning                                     | Important rule                                                |
| -------------- | ------------------------------------------- | ------------------------------------------------------------- |
| Estimated Plan | Shows expected execution strategy           | Does not execute the query.                                   |
| Actual Plan    | Shows actual execution information          | Executes the query.                                           |
| Table Scan     | Reads the table                             | Can be expensive for large tables.                            |
| Index Seek     | Finds rows using an index                   | Often efficient for selective filters.                        |
| Index Scan     | Reads index entries                         | Not always bad; depends on query and data.                    |
| Key Lookup     | Retrieves extra columns from the base table | Many lookups can increase query cost.                         |
| Sort           | Sorts rows                                  | Can consume memory and spill to disk.                         |
| Join Operator  | Combines data                               | Common types include Nested Loops, Hash Match and Merge Join. |

### **3.10 Partitions**

| Concept             | Meaning                         | Example                                                                              | Important rule                                           |
| ------------------- | ------------------------------- | ------------------------------------------------------------------------------------ | -------------------------------------------------------- |
| Partition Function  | Defines partition boundaries    | `CREATE PARTITION FUNCTION pf_Date (DATE) AS RANGE RIGHT FOR VALUES ('2026-01-01');` | Determines how values are distributed.                   |
| Partition Scheme    | Maps partitions to filegroups   | `CREATE PARTITION SCHEME ps_Date AS PARTITION pf_Date ALL TO ([PRIMARY]);`           | Maps partitions to storage filegroups.                   |
| Partitioned Table   | Table divided into partitions   | `CREATE TABLE Sales (ID INT, SaleDate DATE) ON ps_Date(SaleDate);`                   | Uses the partition scheme.                               |
| Partition Switching | Move partition data efficiently | `ALTER TABLE Sales SWITCH PARTITION 1 TO SalesArchive PARTITION 1;`                  | Requires strict structural and constraint compatibility. |

### **3.11 SQL Performance Tips**

| Technique                    | Meaning                                  | Important rule                                              |
| ---------------------------- | ---------------------------------------- | ----------------------------------------------------------- |
| Avoid SELECT \*              | Retrieve required columns only           | Reduces unnecessary data retrieval.                         |
| Indexing                     | Create useful indexes                    | Avoid excessive indexes.                                    |
| SARGable filters             | Write index-friendly conditions          | Avoid wrapping indexed columns in functions where possible. |
| Avoid unnecessary DISTINCT   | Prevent unnecessary duplicate removal    | Understand why duplicates exist first.                      |
| EXISTS                       | Check row existence                      | Often useful instead of counting matching rows.             |
| Avoid unnecessary subqueries | Simplify query logic                     | CTEs or joins may improve readability.                      |
| Filter early                 | Reduce rows processed                    | Apply appropriate filters as early as possible.             |
| Avoid implicit conversions   | Match data types                         | Conversions can prevent efficient index usage.              |
| Batch processing             | Process large data in manageable batches | Useful for large ETL operations.                            |
| Statistics                   | Help optimizer estimate row counts       | Keep statistics updated.                                    |

### **3.12 AI and SQL**

| Concept                   | Meaning                           | Important rule                                         |
| ------------------------- | --------------------------------- | ------------------------------------------------------ |
| Text-to-SQL               | Convert natural language into SQL | Always validate generated SQL.                         |
| SQL Explanation           | Explain query logic               | Check whether the explanation matches actual behavior. |
| Query Optimization        | Suggest performance improvements  | Verify with execution plans.                           |
| Error Debugging           | Identify SQL errors               | Understand the root cause, not just the fix.           |
| AI-assisted Data Analysis | Generate analytical queries       | Validate business logic and data accuracy.             |

## **⭐ 4. SQL Rules You Must Remember**

These are particularly important for problem-solving and interviews.

### **4.1 SQL Query Logical Execution Order**

## **Remember this order**

1. **FROM** – Identify source tables.
2. **ON** – Apply join conditions.
3. **JOIN** – Combine tables.
4. **WHERE** – Filter individual rows.
5. **GROUP BY** – Create groups.
6. **HAVING** – Filter groups.
7. **SELECT** – Select output columns and calculate expressions.
8. **DISTINCT** – Remove duplicates.
9. **ORDER BY** – Sort results.
10. **TOP** – Limit the returned rows in SQL Server.

### **4.2 Important Rules at a Glance**

| Rule                | Remember                                                 |
| ------------------- | -------------------------------------------------------- |
| WHERE vs HAVING     | WHERE before GROUP BY; HAVING after GROUP BY.            |
| GROUP BY            | Every selected non-aggregated column must be grouped.    |
| ORDER BY            | Usually comes at the end of a SELECT query.              |
| DISTINCT            | Removes duplicate combinations of selected columns.      |
| UNION               | Same number of columns and compatible data types.        |
| JOIN                | Match records using appropriate join conditions.         |
| NULL                | Use IS NULL or IS NOT NULL.                              |
| Window functions    | Preserve individual rows.                                |
| Aggregate functions | Normally collapse rows when used with GROUP BY.          |
| ROW_NUMBER          | Always gives unique row numbers.                         |
| RANK                | Ties create gaps.                                        |
| DENSE_RANK          | Ties do not create gaps.                                 |
| CTE                 | Must be followed by a statement that uses it.            |
| Subquery            | Must return a suitable number of rows for its operator.  |
| Index               | Improves some reads but adds storage and write overhead. |
| DELETE              | Supports WHERE.                                          |
| TRUNCATE            | Does not support WHERE.                                  |

## **5. Most Important Query Pattern to Memorize**

This combines several SQL concepts into one practical example.

```
SELECT
    Dept,
    COUNT(*) AS EmployeeCount,
    AVG(Salary) AS AverageSalary,
    MAX(Salary) AS MaximumSalary
FROM Employees
WHERE Salary > 20000
GROUP BY Dept
HAVING COUNT(*) > 2
ORDER BY AverageSalary DESC;
```

Understand the execution:

1. FROM – Read Employees.
2. WHERE – Keep employees earning above 20,000.
3. GROUP BY – Group employees by department.
4. HAVING – Keep departments with more than two employees.
5. SELECT – Calculate count, average and maximum salary.
6. ORDER BY – Sort by average salary, highest first.

**My recommendation:** Don't just memorize these queries. For each topic, practise writing queries yourself, predicting the output before execution, and explaining why SQL returns that result. That is how we'll develop your SQL problem-solving skills for Data Engineering interviews.