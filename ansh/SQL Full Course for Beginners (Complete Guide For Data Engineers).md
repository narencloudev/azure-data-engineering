# **Complete SQL Bootcamp – Story-Based Notes with Meaning and SQL Syntax**

I’ll follow the uploaded SQL bootcamp transcript and keep the same connected-story approach: one company, one business journey, and each SQL concept introduced when the company needs it.

For every topic, I’ll include:

- **Meaning:** what the concept means in simple language.
- **Why it is needed:** the business problem it solves.
- **SQL syntax:** the general pattern you need to recognize and write.
- **Example:** a practical query using the same company scenario.
- **Data Engineering connection:** where the concept is useful in real projects and interviews.

I’ll use **ShopEasy**, an imaginary online shopping company, to connect the examples. The transcript teaches MySQL, so the syntax examples will primarily use MySQL; I’ll point out when syntax can differ across SQL platforms.

## **1. The business story: Why ShopEasy needs SQL**

- ShopEasy starts as a small online shopping business.
- Initially, it stores customer names, products, orders and payments in spreadsheets.
- As the company grows, it has thousands or millions of records, and managers need answers such as:
  - Which products generated the highest revenue?
  - Which customers placed orders last month?
  - Which products have never been ordered?
  - What is the average order value?
  - Which customer placed the most orders?
- Excel becomes difficult to manage for large-scale storage, updates, relationships and querying.
- ShopEasy therefore stores its structured data in a **database** and uses **SQL** to communicate with that database.

### **Database**

- **Meaning:** A database is an organized collection of data stored electronically.
- Think of it as a more powerful and structured version of an Excel workbook.
- A database stores information in tables, and tables contain rows and columns.

### **SQL**

- **Full form:** Structured Query Language.
- **Meaning:** SQL is the language used to create database structures, retrieve data and manipulate data.
- SQL allows ShopEasy's data engineer to translate a manager's business request into a query.

```
SELECT *
FROM customers;
```

- `SELECT` means retrieve data.
- `*` means all columns.
- `FROM` identifies the table.
- `customers` is the table name.
- `;` marks the end of the SQL statement.

### **Database server and SQL Workbench**

- **Database server:** The backend system that stores and processes data.
- **SQL Workbench:** A graphical interface where you write SQL, execute queries and view results.
- The Workbench is not the database itself; it connects to a database server.
- The transcript uses MySQL and MySQL Workbench as its learning environment.&#x20;

  Pasted text(20261221-164626).txt



## **2. ShopEasy creates its database and tables – DDL**

- ShopEasy now needs a database to organize its business information.
- It decides to create a database called `shopeasy`.
- Inside that database, it will create tables such as `customers`, `products` and `orders`.
- Before inserting records, it must define the structure of those tables.

### **DDL – Data Definition Language**

- **Meaning:** DDL commands define, modify or remove the structure of database objects.
- Think of DDL as creating or changing the blueprint of a table.
- It defines the table name, column names, data types and other structural details.

**Main DDL commands**

- `CREATE` – creates a database or table.
- `ALTER` – changes an existing table structure.
- `DROP` – removes a database object.
- `TRUNCATE` – removes all records from a table while keeping the table structure.

### **CREATE DATABASE**

\- **Meaning:** Creates a new database.

```
CREATE DATABASE shopeasy;
```

\- This creates a database named `shopeasy`.

### **USE**

\- **Meaning:** Selects the database in which you want to execute subsequent commands.

```
USE shopeasy;
```

\- After selecting the database, you can create tables inside it without repeatedly specifying the database name.

### **CREATE TABLE**

\- **Meaning:** Creates a table with predefined columns and data types.

```
CREATE TABLE customers (
    customer_id INT,
    customer_name VARCHAR(100),
    email VARCHAR(150),
    created_at DATETIME
);
```

- `customer_id INT` means the customer ID stores integer values.
- `customer_name VARCHAR(100)` means the name can contain variable-length text up to 100 characters.
- `email VARCHAR(150)` means the email is stored as variable-length text.
- `created_at DATETIME` stores a date and time.

### **ALTER TABLE**

\- **Meaning:** Changes the structure of an existing table.

```
ALTER TABLE customers
ADD phone_number VARCHAR(20);
```

\- This adds a new column called `phone_number`.

```
ALTER TABLE customers
MODIFY customer_name VARCHAR(200);
```

\- This changes the allowed size of `customer_name`.

### **DROP TABLE**

\- **Meaning:** Permanently removes a table and its structure.

```
DROP TABLE customers;
```

\- Be careful: the table itself is removed, not just its records.

### **TRUNCATE TABLE**

\- **Meaning:** Removes all records from a table but retains its structure.

```
TRUNCATE TABLE customers;
```

\- The table remains available, but its existing records are removed.

## **3. ShopEasy defines rules for its data – Constraints**

- ShopEasy creates a `customers` table.
- But imagine two employees insert the same customer ID.
- Or someone inserts a customer without an email address when the business requires one.
- These problems can damage data quality.
- ShopEasy therefore applies **constraints**.

### **Constraints**

- **Meaning:** Constraints are rules applied to table columns to maintain data integrity and accuracy.
- They prevent invalid or duplicate values from entering the table.

### **NOT NULL**

\- **Meaning:** A column cannot contain a `NULL` value.

```
CREATE TABLE customers (
    customer_id INT,
    customer_name VARCHAR(100) NOT NULL
);
```

\- `customer_name` must contain a value.

### **UNIQUE**

\- **Meaning:** Prevents duplicate values in a column or combination of columns.

```
CREATE TABLE customers (
    customer_id INT,
    email VARCHAR(150) UNIQUE
);
```

\- Two customers cannot have the same email value under this constraint.

### **PRIMARY KEY**

- **Meaning:** Uniquely identifies each row in a table.
- A primary key combines uniqueness and non-null requirements.
- A table can have only one primary key constraint, though that key can contain multiple columns.

```
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100)
);
```

\- Every customer must have a unique, non-null `customer_id`.

### **CHECK**

\- **Meaning:** Ensures that a value satisfies a specified condition.

```
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2) CHECK (price > 0)
);
```

\- Product prices must be greater than zero.

### **DEFAULT**

\- **Meaning:** Automatically assigns a value when an insert statement does not provide one.

```
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_status VARCHAR(30) DEFAULT 'Pending'
);
```

\- If no order status is provided, MySQL uses `Pending`.

**Remember the difference:**

- `NOT NULL` – a value is mandatory.
- `UNIQUE` – duplicate values are not allowed.
- `PRIMARY KEY` – uniquely identifies a row.
- `CHECK` – validates a condition.
- `DEFAULT` – supplies a value automatically.

The transcript introduces these constraints as data-quality rules and demonstrates table creation and insertion.&#x20;

Pasted text(20261221-164626).txt



## **4. ShopEasy starts inserting and changing records – DML**

- After creating the tables, ShopEasy needs to load customer information.
- Later, customers may change their email addresses or some records may need to be removed.
- These operations change the actual data inside tables.
- This is where **DML** is used.

### **DML – Data Manipulation Language**

- **Meaning:** DML commands manipulate the data stored inside tables.
- The main commands covered in the transcript are `INSERT`, `UPDATE` and `DELETE`.

### **INSERT**

\- **Meaning:** Adds new records to a table.

```
INSERT INTO customers
    (customer_id, customer_name, email)
VALUES
    (1, 'Arun', 'arun@example.com'),
    (2, 'Priya', 'priya@example.com');
```

- `INSERT INTO` identifies the destination table.
- The column list identifies where values should be inserted.
- `VALUES` provides the actual records.
- Each set of values represents one row.

### **UPDATE**

\- **Meaning:** Changes existing values in a table.

```
UPDATE customers
SET email = 'arun_new@example.com'
WHERE customer_id = 1;
```

- `UPDATE customers` identifies the table.
- `SET` specifies the new value.
- `WHERE` identifies which record should be changed.
- Important: If you omit `WHERE`, the update can affect every row.

### **DELETE**

\- **Meaning:** Removes selected records from a table.

```
DELETE FROM customers
WHERE customer_id = 2;
```

\- This deletes the customer whose ID is `2`.

```
DELETE FROM customers;
```

- This deletes all rows from the table.
- It does not remove the table structure.

**Data Engineering connection**

- `INSERT` is useful when loading new records.
- `UPDATE` is useful when correcting or changing existing records.
- `DELETE` is useful when removing records according to business rules.
- In production pipelines, always understand the `WHERE` condition before running an update or delete.&#x20;

  Pasted text(20261221-164626).txt



## **5. ShopEasy asks questions about its data – DQL and SELECT**

- ShopEasy has now stored customers, products and orders.
- Its manager asks: "Show me all customers."
- Another manager asks: "Show only customers from Hyderabad."
- Another asks: "Show the most expensive products first."
- These are retrieval requests, so ShopEasy uses `SELECT`.

### **DQL – Data Query Language**

- **Meaning:** DQL retrieves data from database tables.
- The central DQL command is `SELECT`.
- Some people group `SELECT` under DML in informal discussions, but DQL is a useful separate classification.

### **SELECT all columns**

```
SELECT *
FROM customers;
```

\- `*` retrieves all columns.

### **SELECT specific columns**

```
SELECT customer_id, customer_name
FROM customers;
```

\- Retrieves only the requested columns.

### **WHERE**

\- **Meaning:** Filters rows based on a condition.

```
SELECT *
FROM customers
WHERE city = 'Hyderabad';
```

\- Only customers from Hyderabad are returned.

### **DISTINCT**

\- **Meaning:** Returns unique values and removes duplicate results.

```
SELECT DISTINCT city
FROM customers;
```

\- Each city appears only once in the result.

### **ORDER BY**

\- **Meaning:** Sorts the query result.

```
SELECT *
FROM products
ORDER BY price ASC;
```

\- `ASC` means ascending order, from lowest to highest.

```
SELECT *
FROM products
ORDER BY price DESC;
```

\- `DESC` means descending order, from highest to lowest.

### **LIMIT**

\- **Meaning:** Restricts the number of rows returned.

```
SELECT *
FROM products
ORDER BY price DESC
LIMIT 5;
```

\- Returns the five most expensive products.

### **Column alias**

\- **Meaning:** Gives a temporary, readable name to a column in the query result.

```
SELECT
    product_name,
    price * 1.18 AS price_with_tax
FROM products;
```

\- `AS price_with_tax` labels the calculated output column.

### **Logical building blocks of a query**

```
SELECT column_name
FROM table_name
WHERE condition
ORDER BY column_name DESC
LIMIT 10;
```

- `SELECT` – what data do you want?
- `FROM` – where is the data?
- `WHERE` – which records do you need?
- `ORDER BY` – how should the result be sorted?
- `LIMIT` – how many rows should be returned?

## **6. ShopEasy needs to combine information – JOINs**

- ShopEasy stores customer information in one table and order information in another.
- The `customers` table contains customer details.
- The `orders` table contains order details and the customer ID that placed each order.
- The manager wants to see customer names along with their orders.
- The information is in separate tables, so ShopEasy needs to combine them using **JOINs**.

### **JOIN**

- **Meaning:** A JOIN combines rows from two or more tables using a related column.
- Usually, the related columns are a primary key and a foreign key.

Imagine these tables:

- `customers`: `customer_id`, `customer_name`
- `orders`: `order_id`, `customer_id`, `order_amount`

### **INNER JOIN**

- **Meaning:** Returns only matching records from both tables.
- If an order has a matching customer ID, the record is included.

```
SELECT
    c.customer_name,
    o.order_id,
    o.order_amount
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id;
```

- `c` is an alias for `customers`.
- `o` is an alias for `orders`.
- `ON` specifies how the tables are related.
- Only matching customer and order records are returned.

### **LEFT JOIN**

- **Meaning:** Returns every record from the left table and matching records from the right table.
- If no matching order exists, the order columns contain `NULL`.

```
SELECT
    c.customer_name,
    o.order_id
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id;
```

- All customers appear, including customers who have never placed an order.
- This is particularly useful for finding missing relationships.

### **RIGHT JOIN**

\- **Meaning:** Returns every record from the right table and matching records from the left table.

```
SELECT
    c.customer_name,
    o.order_id
FROM customers AS c
RIGHT JOIN orders AS o
    ON c.customer_id = o.customer_id;
```

\- Every order is included, even if there is no matching customer record.

### **FULL OUTER JOIN**

- **Meaning:** Returns matching and non-matching records from both tables.
- MySQL does not directly support `FULL OUTER JOIN`.
- The transcript demonstrates achieving a similar result by combining a left join and a right join using `UNION`.

```
SELECT
    c.customer_id,
    c.customer_name,
    o.order_id
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id

UNION

SELECT
    c.customer_id,
    c.customer_name,
    o.order_id
FROM customers AS c
RIGHT JOIN orders AS o
    ON c.customer_id = o.customer_id;
```

### **CROSS JOIN**

- **Meaning:** Combines every row from the first table with every row from the second table.
- If one table has 3 rows and another has 4 rows, the result has 12 combinations.

```
SELECT
    c.customer_name,
    p.product_name
FROM customers AS c
CROSS JOIN products AS p;
```

### **SELF JOIN**

- **Meaning:** Joins a table to itself.
- Useful when records in the same table have relationships with other records in that table.

```
SELECT
    e.employee_name,
    m.employee_name AS manager_name
FROM employees AS e
LEFT JOIN employees AS m
    ON e.manager_id = m.employee_id;
```

\- Here, an employee and their manager are both stored in the same table.

### **UNION**

- **Meaning:** Combines the results of multiple `SELECT` queries vertically.
- Both queries must return the same number of columns with compatible data types.
- `UNION` removes duplicate rows.

```
SELECT customer_id
FROM customers_2025

UNION

SELECT customer_id
FROM customers_2026;
```

### **UNION ALL**

\- **Meaning:** Combines results while retaining duplicates.

```
SELECT customer_id
FROM customers_2025

UNION ALL

SELECT customer_id
FROM customers_2026;
```

**Remember the difference:**

- JOIN – combines columns horizontally using related records.
- UNION – combines query results vertically by stacking rows.
- `UNION` removes duplicates.
- `UNION ALL` retains duplicates.

The transcript explains inner, left, right and full-join behavior, table aliases and the MySQL full-join workaround.&#x20;

Pasted text(20261221-164626).txt

Pasted text(20261221-164626).txt



## **7. ShopEasy transforms its columns – Numeric, date and string functions**

- The manager now wants more than raw data.
- They want product prices with tax, customer names in uppercase, and orders grouped by month.
- ShopEasy needs to transform column values inside its SQL queries.
- These operations are called **column-level transformations**.

### **Numeric functions**

\- **Meaning:** Numeric functions perform mathematical operations on numeric values.

```
SELECT
    product_name,
    price,
    price * 1.18 AS price_with_tax
FROM products;
```

- `*` multiplies the price by 1.18.
- You can also use `+`, `-` and `/` for arithmetic calculations.

Common numeric functions:

```
SELECT
    ROUND(price, 2) AS rounded_price,
    CEIL(price) AS rounded_up,
    FLOOR(price) AS rounded_down,
    ABS(price) AS absolute_price
FROM products;
```

- `ROUND()` – rounds a number to the specified decimal places.
- `CEIL()` – rounds a number upward to the next integer.
- `FLOOR()` – rounds a number downward to the previous integer.
- `ABS()` – returns the absolute value.

### **Date functions**

- **Meaning:** Date functions extract, calculate, format or transform date and time values.
- Date transformations are particularly important for data engineers because pipelines frequently process data by day, month, year and timestamp.

```
SELECT
    order_date,
    YEAR(order_date) AS order_year,
    MONTH(order_date) AS order_month,
    DAY(order_date) AS order_day
FROM orders;
```

- `YEAR()` – extracts the year.
- `MONTH()` – extracts the month number.
- `DAY()` – extracts the day of the month.

Other useful MySQL date functions:

```
SELECT
    CURDATE() AS today,
    NOW() AS current_datetime,
    DATE_ADD(order_date, INTERVAL 7 DAY) AS next_week,
    DATEDIFF(CURDATE(), order_date) AS days_since_order
FROM orders;
```

- `CURDATE()` – returns the current date.
- `NOW()` – returns the current date and time.
- `DATE_ADD()` – adds an interval to a date.
- `DATEDIFF()` – calculates the difference between two dates in days.

### **String functions**

\- **Meaning:** String functions transform or inspect text values.

```
SELECT
    UPPER(customer_name) AS upper_name,
    LOWER(email) AS lower_email,
    LENGTH(customer_name) AS name_length
FROM customers;
```

- `UPPER()` – converts text to uppercase.
- `LOWER()` – converts text to lowercase.
- `LENGTH()` – returns the byte length of a string.

Other useful string functions:

```
SELECT
    CONCAT(first_name, ' ', last_name) AS full_name,
    TRIM(customer_name) AS clean_name,
    SUBSTRING(customer_name, 1, 3) AS short_name,
    REPLACE(email, 'old.com', 'new.com') AS updated_email
FROM customers;
```

- `CONCAT()` – joins strings together.
- `TRIM()` – removes leading and trailing spaces.
- `SUBSTRING()` – extracts part of a string.
- `REPLACE()` – replaces one text value with another.

### **CASE expression**

- **Meaning:** `CASE` applies conditional logic and returns a value depending on which condition is satisfied.
- Think of it as an `IF / ELSE IF / ELSE` decision inside SQL.

```
SELECT
    product_name,
    price,
    CASE
        WHEN price >= 1000 THEN 'Expensive'
        WHEN price >= 500 THEN 'Medium'
        ELSE 'Affordable'
    END AS price_category
FROM products;
```

- If price is at least 1000, the category is `Expensive`.
- Otherwise, if it is at least 500, the category is `Medium`.
- All remaining products are `Affordable`.

### **NULL handling**

- **Meaning:** `NULL` represents a missing or unknown value.
- It is not the same as zero or an empty string.

```
SELECT *
FROM customers
WHERE email IS NULL;
```

- Use `IS NULL` to find missing values.
- Use `IS NOT NULL` to find populated values.

```
SELECT
    customer_name,
    COALESCE(phone_number, 'Not Available') AS phone
FROM customers;
```

- `COALESCE()` returns the first non-NULL value.
- Here, it displays `Not Available` if the phone number is missing.

## **8. ShopEasy calculates business totals – Aggregate functions**

- The manager asks: "How much revenue did ShopEasy generate?"
- Another asks: "What is the average order amount?"
- Another asks: "How many orders did each customer place?"
- These questions require calculations across multiple records.
- ShopEasy uses **aggregate functions**.

### **Aggregate functions**

\- **Meaning:** Aggregate functions calculate a single summary value from multiple rows.

### **COUNT**

\- **Meaning:** Counts records or non-NULL values, depending on the expression.

```
SELECT COUNT(*) AS total_orders
FROM orders;
```

\- Counts all rows in the `orders` table.

### **SUM**

\- **Meaning:** Adds numeric values.

```
SELECT SUM(order_amount) AS total_revenue
FROM orders;
```

\- Calculates total order revenue.

### **AVG**

\- **Meaning:** Calculates the average of numeric values.

```
SELECT AVG(order_amount) AS average_order_value
FROM orders;
```

### **MIN and MAX**

\- **Meaning:** Return the smallest and largest values.

```
SELECT
    MIN(order_amount) AS smallest_order,
    MAX(order_amount) AS largest_order
FROM orders;
```

### **GROUP BY**

\- **Meaning:** Groups records that share the same value so that aggregate calculations can be performed for each group.

```
SELECT
    customer_id,
    COUNT(*) AS total_orders
FROM orders
GROUP BY customer_id;
```

\- Instead of getting one total for the whole table, ShopEasy gets one order count for each customer.

### **HAVING**

\- **Meaning:** Filters grouped results after aggregation.

```
SELECT
    customer_id,
    COUNT(*) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(*) > 5;
```

\- Returns customers who have placed more than five orders.

### **WHERE versus HAVING**

- `WHERE` filters individual rows before grouping.
- `HAVING` filters groups after aggregation.

```
SELECT
    customer_id,
    SUM(order_amount) AS total_spent
FROM orders
WHERE order_status = 'Completed'
GROUP BY customer_id
HAVING SUM(order_amount) > 5000;
```

- First, `WHERE` keeps only completed orders.
- Then `GROUP BY` groups them by customer.
- `SUM()` calculates spending per customer.
- Finally, `HAVING` keeps customers whose completed spending exceeds 5000.

## **9. ShopEasy wants rankings without losing records – Window functions**

- ShopEasy has calculated total revenue per product.
- The manager now asks: "Rank every product based on revenue."
- If ShopEasy uses a normal aggregate query, multiple product rows may collapse into a smaller number of rows.
- But the manager wants to retain each product's details and add a ranking column.
- This is where **window functions** become useful.

### **Window functions**

- **Meaning:** Window functions perform calculations across a related set of rows without collapsing the original rows into one output row per group.
- They let you add calculations such as rankings, running totals and previous-row values while retaining individual records.

### **OVER()**

\- **Meaning:** Defines the set of rows over which a window function operates.

```
SELECT
    product_name,
    revenue,
    SUM(revenue) OVER() AS total_revenue
FROM product_sales;
```

- Every product row remains in the output.
- Each row also receives the overall revenue total.

### **ROW_NUMBER()**

\- **Meaning:** Assigns a unique sequential number to each row within the specified ordering.

```
SELECT
    product_name,
    revenue,
    ROW_NUMBER() OVER (
        ORDER BY revenue DESC
    ) AS row_num
FROM product_sales;
```

- The highest-revenue product gets row number 1.
- The next product gets row number 2.
- Even if two products have the same revenue, their row numbers are different.

### **RANK()**

\- **Meaning:** Assigns the same rank to tied values and leaves gaps after ties.

```
SELECT
    product_name,
    revenue,
    RANK() OVER (
        ORDER BY revenue DESC
    ) AS product_rank
FROM product_sales;
```

\- If two products tie at rank 1, the next product receives rank 3.

### **DENSE_RANK()**

\- **Meaning:** Assigns the same rank to tied values without leaving gaps.

```
SELECT
    product_name,
    revenue,
    DENSE_RANK() OVER (
        ORDER BY revenue DESC
    ) AS product_rank
FROM product_sales;
```

\- If two products tie at rank 1, the next product receives rank 2.

### **PARTITION BY**

- **Meaning:** Divides rows into groups for window calculations.
- The window calculation restarts for each partition.

```
SELECT
    product_name,
    category,
    revenue,
    ROW_NUMBER() OVER (
        PARTITION BY category
        ORDER BY revenue DESC
    ) AS category_rank
FROM product_sales;
```

- Products are separated by category.
- Ranking begins at 1 for each category.
- Each category gets its own ranking sequence.

### **The ranking functions compared**

- `ROW_NUMBER()` – every row gets a different number.
- `RANK()` – ties share a rank, and the next rank has a gap.
- `DENSE_RANK()` – ties share a rank, but the next rank has no gap.

### **LAG()**

- **Meaning:** Retrieves a value from a previous row in the ordered window.
- Useful when comparing the current record with the previous record.

```
SELECT
    order_date,
    daily_sales,
    LAG(daily_sales) OVER (
        ORDER BY order_date
    ) AS previous_day_sales
FROM daily_sales;
```

- `previous_day_sales` contains the value from the preceding row.
- The first row has no preceding row, so its result is `NULL` unless a default is supplied.

### **LEAD()**

\- **Meaning:** Retrieves a value from a following row in the ordered window.

```
SELECT
    order_date,
    daily_sales,
    LEAD(daily_sales) OVER (
        ORDER BY order_date
    ) AS next_day_sales
FROM daily_sales;
```

\- `next_day_sales` contains the value from the next row.

**Remember:**

- `LAG()` looks backward.
- `LEAD()` looks forward.
- `PARTITION BY` restarts the calculation for each group.
- `ORDER BY` determines the sequence in which rows are evaluated.

The transcript explains window calculations, ranking functions and partition-based ranking.&#x20;

Pasted text(20261221-164626).txt

Pasted text(20261221-164626).txt



## **10. ShopEasy needs one query inside another – Subqueries**

- The manager asks: "Show me products whose price is greater than the average product price."
- First, ShopEasy must calculate the average product price.
- Then it must compare each product's price with that average.
- One query can calculate the average, and another query can use that result.
- This is a **subquery**.

### **Subquery**

- **Meaning:** A subquery is a query written inside another SQL query.
- The inner query produces a result that the outer query uses.
- A subquery can be used in places such as `WHERE`, `FROM` and `SELECT`.

### **Subquery in WHERE**

```
SELECT *
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);
```

- Inner query: calculates the average product price.
- Outer query: returns products whose prices are greater than that average.

### **Subquery in FROM**

\- **Meaning:** Treats the result of an inner query like a temporary table.

```
SELECT
    customer_summary.customer_id,
    customer_summary.total_spent
FROM (
    SELECT
        customer_id,
        SUM(order_amount) AS total_spent
    FROM orders
    GROUP BY customer_id
) AS customer_summary
WHERE customer_summary.total_spent > 5000;
```

- The inner query calculates spending per customer.
- The outer query filters the resulting customer summary.
- The alias `customer_summary` is required for this derived table in MySQL.

### **Correlated subquery**

- **Meaning:** A subquery that refers to a column from the outer query.
- It is logically evaluated in relation to each outer row.

```
SELECT *
FROM products p
WHERE price > (
    SELECT AVG(price)
    FROM products
    WHERE category = p.category
);
```

- For each product, the inner query calculates the average price for that product's category.
- The outer query returns products priced above their category average.

## **11. ShopEasy makes complex queries easier to read – CTE**

- ShopEasy's reporting queries become longer and harder to understand.
- The team uses subqueries, but deeply nested queries can become difficult to maintain.
- The engineers want to give intermediate query results meaningful names.
- They use **CTEs**, or Common Table Expressions.

### **CTE – Common Table Expression**

- **Meaning:** A CTE is a named temporary result set defined using the `WITH` keyword.
- It exists for the duration of the statement in which it is defined.
- It helps organize complex queries into readable steps.

### **Basic CTE syntax**

```
WITH customer_summary AS (
    SELECT
        customer_id,
        SUM(order_amount) AS total_spent
    FROM orders
    GROUP BY customer_id
)
SELECT *
FROM customer_summary
WHERE total_spent > 5000;
```

- `WITH` begins the CTE.
- `customer_summary` is the CTE name.
- The query inside parentheses creates the result set.
- The outer query uses that named result.

### **Multiple CTEs**

```
WITH customer_summary AS (
    SELECT
        customer_id,
        SUM(order_amount) AS total_spent
    FROM orders
    GROUP BY customer_id
),
high_value_customers AS (
    SELECT *
    FROM customer_summary
    WHERE total_spent > 5000
)
SELECT *
FROM high_value_customers;
```

- The first CTE calculates customer spending.
- The second CTE filters high-value customers.
- The final query retrieves the result.

### **Subquery versus CTE**

- A subquery is a query nested inside another query.
- A CTE is a named query result defined using `WITH`.
- Both can solve many similar problems.
- CTEs often improve readability when a query has multiple steps.
- Neither should automatically be assumed to be faster; performance depends on the SQL engine and query plan.

The transcript explicitly treats CTEs as an alternative to subqueries for organizing query logic.&#x20;

Pasted text(20261221-164626).txt

Pasted text(20261221-164626).txt



## **12. ShopEasy saves frequently used queries – Views**

- ShopEasy's sales team repeatedly asks for the same customer spending report.
- Instead of asking engineers to rewrite the query every time, the team wants a reusable database object.
- The engineers create a **view**.

### **VIEW**

- **Meaning:** A view is a named, stored SQL query that can be queried like a table.
- A normal view stores the query definition rather than storing a separate copy of the query result.
- When the view is queried, the database executes its underlying query.

### **CREATE VIEW**

```
CREATE VIEW customer_sales_view AS
SELECT
    customer_id,
    SUM(order_amount) AS total_spent
FROM orders
GROUP BY customer_id;
```

\- Creates a view called `customer_sales_view`.

### **Query a view**

```
SELECT *
FROM customer_sales_view;
```

\- Instead of rewriting the original query, ShopEasy queries the view.

### **Drop a view**

```
DROP VIEW customer_sales_view;
```

- Removes the view definition.
- It does not delete the original `orders` table.

### **View versus CTE**

- A CTE is temporary and available only within its SQL statement.
- A view is a database object that can be reused across multiple queries.
- A normal view stores its query definition, not an independently maintained copy of the output data.

The transcript describes views as reusable stored queries and explains that the query can include more complex logic such as CTEs and subqueries.&#x20;

Pasted text(20261221-164626).txt



## **13. ShopEasy automates repeated operations – Stored procedures**

- ShopEasy frequently inserts new customer records.
- The same insert logic is repeated by different applications or users.
- Instead of rewriting the SQL statements each time, engineers create a stored procedure.
- The procedure accepts input values and executes its predefined SQL statements.

### **Stored procedure**

- **Meaning:** A stored procedure is a predefined set of SQL statements stored in the database and executed when called.
- It can accept parameters.
- Unlike a normal view, a stored procedure can execute multiple statements and perform operations such as inserts and updates.

### **MySQL stored procedure syntax**

```
DELIMITER //

CREATE PROCEDURE add_customer(
    IN p_customer_id INT,
    IN p_customer_name VARCHAR(100),
    IN p_email VARCHAR(150)
)
BEGIN
    INSERT INTO customers (
        customer_id,
        customer_name,
        email
    )
    VALUES (
        p_customer_id,
        p_customer_name,
        p_email
    );
END //

DELIMITER ;
```

- `DELIMITER //` changes the statement delimiter temporarily.
- `CREATE PROCEDURE` creates the procedure.
- `IN` means the parameter is supplied as input.
- `BEGIN` and `END` enclose the procedure's statements.
- `INSERT` performs the actual data operation.
- `DELIMITER ;` restores the normal delimiter.

### **CALL**

\- **Meaning:** Executes a stored procedure.

```
CALL add_customer(
    101,
    'Arun',
    'arun@example.com'
);
```

\- The procedure receives the values and inserts the customer.

### **Drop a procedure**

```
DROP PROCEDURE add_customer;
```

\- Removes the stored procedure definition.

### **Stored procedure parameters**

- `IN` – sends a value into the procedure.
- `OUT` – returns a value from the procedure.
- `INOUT` – sends a value in and allows it to be returned after modification.

**Data Engineering connection**

- Stored procedures can be used for database-side processing, controlled data modifications and repeatable operations.
- The concept is shared across database platforms, but the implementation and syntax differ.
- MySQL procedure syntax should not be copied directly into SQL Server, Azure SQL or Databricks SQL without adapting it.

The transcript explains procedure parameters, the `CALL` statement and the importance of platform-specific syntax.&#x20;

Pasted text(20261221-164626).txt

Pasted text(20261221-164626).txt



## **14. ShopEasy creates its own reusable calculation – User-defined functions**

- ShopEasy frequently calculates a custom product score.
- The required calculation is not available as a built-in SQL function.
- The engineers want to create their own reusable transformation.
- They use a **user-defined function**.

### **SQL function**

- **Meaning:** A function performs an operation on input values and returns a result.
- SQL provides built-in functions such as `UPPER()`, `LOWER()` and `CONCAT()`.
- Developers can also create user-defined functions for custom calculations.

### **Built-in function example**

```
SELECT
    UPPER(customer_name) AS customer_name_upper
FROM customers;
```

- `UPPER()` is already provided by MySQL.
- It converts the customer name into uppercase.

### **User-defined function syntax in MySQL**

```
DELIMITER //

CREATE FUNCTION calculate_square(
    input_number INT
)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN input_number * input_number;
END //

DELIMITER ;
```

- `CREATE FUNCTION` creates a custom function.
- `input_number` is the input parameter.
- `RETURNS INT` specifies the return data type.
- `DETERMINISTIC` indicates that the same input produces the same result.
- `RETURN` provides the output.

### **Call the function**

```
SELECT calculate_square(5) AS result;
```

\- The result is `25`.

### **Stored procedure versus function**

- A stored procedure is called using `CALL` in MySQL.
- A function is used inside expressions, such as `SELECT`.
- A function returns a value.
- A procedure can execute multiple statements and is commonly used for database operations.
- MySQL functions have restrictions on the operations they can perform; they are not simply interchangeable with stored procedures.

The transcript distinguishes custom transformation functions from stored procedures and explains that a function returns a value.&#x20;

Pasted text(20261221-164626).txt



## **15. ShopEasy solves real-time business problems**

- After learning the individual SQL concepts, ShopEasy starts receiving real business requests.
- The manager does not say, "Use `ROW_NUMBER()`" or "Write a CTE."
- The manager gives a business requirement.
- The data engineer must understand the requirement, identify the correct logic and translate it into SQL.

### **Scenario 1: Find the fifth most expensive product**

- **Business request:** Find the fifth most expensive product.
- **Meaning:** Rank products by price, highest first, and return the record at rank 5.
- A window ranking function can solve this.

```
WITH ranked_products AS (
    SELECT
        product_id,
        product_name,
        price,
        ROW_NUMBER() OVER (
            ORDER BY price DESC
        ) AS rn
    FROM products
)
SELECT *
FROM ranked_products
WHERE rn = 5;
```

- First, products are ranked by descending price.
- Then, the outer query selects the fifth row.
- `ROW_NUMBER()` returns exactly one row for rank 5 when enough records exist, even when prices are tied.

### **Scenario 2: Find the fifth distinct price level**

- **Business request:** Find products at the fifth highest distinct price.
- **Meaning:** If several products have the same price, they share a price rank.
- `DENSE_RANK()` is useful.

```
WITH ranked_products AS (
    SELECT
        product_id,
        product_name,
        price,
        DENSE_RANK() OVER (
            ORDER BY price DESC
        ) AS price_rank
    FROM products
)
SELECT *
FROM ranked_products
WHERE price_rank = 5;
```

- Products with the same price receive the same rank.
- The next distinct price gets the next rank without gaps.

### **Scenario 3: Rank products inside each category**

- **Business request:** Find the highest-priced product in every category.
- **Meaning:** Ranking should restart for each category.
- Use `PARTITION BY`.

```
WITH ranked_products AS (
    SELECT
        product_id,
        product_name,
        category,
        price,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY price DESC
        ) AS rn
    FROM products
)
SELECT *
FROM ranked_products
WHERE rn = 1;
```

- `PARTITION BY category` creates a separate ranking group for each category.
- `ORDER BY price DESC` puts the most expensive product first in each group.
- `rn = 1` returns the top product per category.

### **Scenario 4: Compare today's sales with yesterday's sales**

- **Business request:** Show each day's sales and the previous day's sales.
- **Meaning:** Compare the current row with the previous row.
- Use `LAG()`.

```
SELECT
    sales_date,
    total_sales,
    LAG(total_sales) OVER (
        ORDER BY sales_date
    ) AS previous_day_sales
FROM daily_sales;
```

### **Scenario 5: Calculate the difference from the previous day**

- **Business request:** Show how much sales increased or decreased compared with the previous day.
- **Meaning:** Subtract the previous row's sales from the current row's sales.

```
SELECT
    sales_date,
    total_sales,
    LAG(total_sales) OVER (
        ORDER BY sales_date
    ) AS previous_day_sales,
    total_sales - LAG(total_sales) OVER (
        ORDER BY sales_date
    ) AS sales_difference
FROM daily_sales;
```

### **Scenario 6: Find customers whose spending is above average**

- **Business request:** Show customers whose total spending is greater than the average customer spending.
- **Meaning:** First calculate spending per customer, then compare it with the average of those customer totals.

```
WITH customer_spending AS (
    SELECT
        customer_id,
        SUM(order_amount) AS total_spent
    FROM orders
    GROUP BY customer_id
)
SELECT *
FROM customer_spending
WHERE total_spent > (
    SELECT AVG(total_spent)
    FROM customer_spending
);
```

- First CTE: calculates spending for each customer.
- Subquery: calculates the average of those customer totals.
- Outer query: returns customers above the average.

The transcript's real-time scenario section uses the fifth most expensive product as an example and connects window functions, subqueries and CTEs to business requirements.&#x20;

Pasted text(20261221-164626).txt



## **16. The complete SQL journey at ShopEasy**

- ShopEasy begins with business data stored in a database.
- It creates databases and tables using DDL.
- It protects data quality using constraints.
- It inserts, updates and deletes records using DML.
- It retrieves information using DQL and `SELECT`.
- It combines related tables using JOINs.
- It transforms values using numeric, date and string functions.
- It summarizes information using aggregate functions.
- It calculates rankings and comparisons using window functions.
- It solves multi-step problems using subqueries and CTEs.
- It reuses queries through views.
- It automates repeated database operations through stored procedures.
- It creates reusable custom calculations using user-defined functions.
- Finally, it translates business requirements into SQL solutions.

## **17. Quick SQL syntax reference**

| Requirement            | SQL syntax                                   |
| ---------------------- | -------------------------------------------- |
| Create database        | `CREATE DATABASE db_name;`                   |
| Select database        | `USE db_name;`                               |
| Create table           | `CREATE TABLE table_name (...);`             |
| Change table structure | `ALTER TABLE table_name ...;`                |
| Remove table           | `DROP TABLE table_name;`                     |
| Remove all table rows  | `TRUNCATE TABLE table_name;`                 |
| Insert records         | `INSERT INTO table_name (...) VALUES (...);` |
| Update records         | `UPDATE table_name SET ... WHERE ...;`       |
| Delete records         | `DELETE FROM table_name WHERE ...;`          |
| Retrieve records       | `SELECT ... FROM table_name;`                |
| Filter rows            | `WHERE condition`                            |
| Group rows             | `GROUP BY column_name`                       |
| Filter groups          | `HAVING condition`                           |
| Sort results           | `ORDER BY column_name DESC`                  |
| Join tables            | `JOIN table_name ON condition`               |
| Combine results        | `UNION` / `UNION ALL`                        |
| Rank rows              | `ROW_NUMBER() OVER (...)`                    |
| Rank with ties         | `RANK() OVER (...)`                          |
| Rank without gaps      | `DENSE_RANK() OVER (...)`                    |
| Previous row           | `LAG(column) OVER (...)`                     |
| Next row               | `LEAD(column) OVER (...)`                    |
| Inner query            | `(SELECT ...)`                               |
| Named temporary query  | `WITH cte_name AS (...)`                     |
| Create reusable query  | `CREATE VIEW view_name AS ...`               |
| Create procedure       | `CREATE PROCEDURE ...`                       |
| Execute procedure      | `CALL procedure_name(...);`                  |
| Create function        | `CREATE FUNCTION ...`                        |

## **18. Interview recall – Understand the differences**

\- **DDL vs DML**

- DDL changes the structure.
- DML changes the data.

\- **DML vs DQL**

- DML modifies records.
- DQL retrieves records.

\- **DELETE vs TRUNCATE vs DROP**

- `DELETE` removes selected rows or all rows.
- `TRUNCATE` removes all rows but keeps the table.
- `DROP` removes the table itself.

\- **WHERE vs HAVING**

- `WHERE` filters rows before grouping.
- `HAVING` filters grouped results.

\- **JOIN vs UNION**

- JOIN combines columns using related records.
- UNION stacks query results.

\- **INNER JOIN vs LEFT JOIN**

- INNER JOIN returns matching rows.
- LEFT JOIN retains all left-table rows.

\- **GROUP BY vs PARTITION BY**

- GROUP BY produces grouped summary rows.
- PARTITION BY divides rows for window calculations while retaining individual rows.

\- **ROW_NUMBER vs RANK vs DENSE_RANK**

- ROW_NUMBER gives every row a unique number.
- RANK allows ties and skips subsequent ranks.
- DENSE_RANK allows ties without skipping ranks.

\- **Subquery vs CTE**

- A subquery is nested inside another query.
- A CTE is a named temporary result defined using `WITH`.

\- **View vs stored procedure**

- A view is a reusable query definition.
- A stored procedure is a reusable set of SQL statements that can accept parameters and perform operations.

\- **Stored procedure vs function**

- A procedure is executed using `CALL` in MySQL.
- A function returns a value and can be used in an expression.

**Important note:** These examples are teaching patterns based on the MySQL bootcamp. Some SQL syntax and feature support differ in SQL Server, Azure SQL, Databricks SQL and other platforms. Learn the concept first, then adapt the syntax to the platform you are using.

For your Data Engineering practice, the next useful step is to take these topics one by one and write the queries yourself against realistic customer, order and sales data, rather than only memorizing the syntax.