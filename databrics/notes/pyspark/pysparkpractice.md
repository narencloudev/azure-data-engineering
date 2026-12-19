%md
## Notes Summary

It seems like you're exploring **Databricks** concepts, specifically:

<aside>
💡

Explain **[unity catalog]** using the following format.

**1. What is it?**

- Simple definition.
- Explain in beginner-friendly language.
- Use a real-world example where useful.

**2. Why do we need it?**

- Problems it solves.
- Why data engineers use it.
- What happens if we don't use it.

**3. How does it work internally?**

- Important internal components.
- Processing flow.
- Key mechanisms.
- Explain only the important points.

**4. Key Features / Capabilities**

For every feature:

- **Feature heading**
    - Short, simple explanation.
    - What it does.
    - Why it is useful.

**5. Real-world Data Engineering Example**

- Use a Healthcare or Logistics business scenario.
- Explain how the concept is used in an actual pipeline.

**6. Databricks / PySpark / SQL Connection**

- Explain where this concept fits in Databricks.
- Show relevant technologies and components.
- Include a small practical code example if applicable.

**7. Interview Preparation**

- Important interview definition.
- Frequently asked questions.
- Short, accurate answers.

**Teaching Rules**

- Assume I am a beginner.
- Use simple English.
- Prefer bullet points over long paragraphs.
- Give every heading a short explanation.
- Avoid unnecessary theory and repeated content.
- Explain technical terms when first introduced.
- Don't skip important concepts.
- Focus on understanding, not memorization.
- Keep explanations concise but technically accurate.
- Do not move to the next topic until I am ready.
</aside>

- **Data Lakehouse** — what it is, the problems it solves, and how it works internally
- **Unity Catalog** — how it works, its advantages & disadvantages, and how things were done *before* Unity Catalog (the old way using **Hive Metastore**)
key components
how it works
- **Manged Tables vs Ecternal Table in Databricks**
- what is managed tables &
- characteristics
- what external Tables & characteristics
- **Volume**
- analogy
- problems enterprises faced before UC volumes
- how unity catalog fix those problems
**PySpark**
- dataframes
- df.printSchema() - it shows all columns names and datatype
- withColumn
- withColumnRenamed
- _filter_
- contains = anywhere
- startswith = beginning
- endswith = ending
- Like %
- dropDuplicate -remove duplicates based one or more specific column match from dataframe
- distinct - Removes duplicate entire rows match from a DataFrame.
- group by 
- join (inner, left, right, outer, right, left_sem, left_anti)
- union() we need to add distinct() in pyspark
- unionall()
- unionByName().distinct() remove duplicates
- - StructType: Represents the complete schema of a DataFrame.
- StructField: Represents one individual column in that schema.
  _Think of it like this:_
- StructType = Employee table structure.
- StructField = Individual columns such as emp_id, emp_name, and salary.
- when creating a PySpark DataFrame with a manually defined schema, particularly when we want to specify the data type of each column.
- pivot: row values convert into columns - unique values
- unpivot: column values convert into row - unique values
- UDF(user Defiened function) most expensive operators use them when we have no choice
- createOrReplaceTempView
- window functions( row_number, rank, dense_rank, lag(previous valu), lead(next value))
- date format



===========================================================================


# PySpark DataFrame – Syntax, Meaning & Simple Examples

## 1. DataFrame

**Meaning:** A DataFrame is a distributed collection of data organized into rows and columns, similar to a database table.

```python
data = [
    (1, "Alice", 50000),
    (2, "Bob", 60000),
    (3, "Charlie", 55000)
]

columns = ["emp_id", "emp_name", "salary"]

df = spark.createDataFrame(data, columns)

display(df)
```

**Output:**

| emp_id | emp_name | salary |
|---:|---|---:|
| 1 | Alice | 50000 |
| 2 | Bob | 60000 |
| 3 | Charlie | 55000 |

## 2. printSchema()

**Meaning:** Displays all column names, their data types, and whether they allow NULL values.

```python
df.printSchema()
```

**Output:**
```text
root
 |-- emp_id: long (nullable = true)
 |-- emp_name: string (nullable = true)
 |-- salary: long (nullable = true)
```

**Use:** To understand the structure and data types of a DataFrame.

## 3. withColumn()

**Meaning:** Creates a new column or modifies an existing column.

```python
from pyspark.sql.functions import col

df = df.withColumn("bonus", col("salary") * 0.10)

display(df)
```

**Output:**

| emp_id | emp_name | salary | bonus |
|---:|---|---:|---:|
| 1 | Alice | 50000 | 5000 |
| 2 | Bob | 60000 | 6000 |
| 3 | Charlie | 55000 | 5500 |

**Remember:** If the column already exists, `withColumn()` replaces its expression.

## 4. withColumnRenamed()

**Meaning:** Renames an existing column.

```python
df = df.withColumnRenamed("emp_name", "employee_name")

display(df)
```

**Result:** `emp_name` becomes `employee_name`.

## 5. filter()

**Meaning:** Selects only the rows that satisfy a condition.

```python
df.filter(col("salary") > 50000).show()
```

**Output:**

| emp_id | employee_name | salary |
|---:|---|---:|
| 2 | Bob | 60000 |
| 3 | Charlie | 55000 |

**Other syntax:**
```python
df.where(col("salary") > 50000).show()
```

`filter()` and `where()` are equivalent in PySpark.

## 6. String filtering

| Method | Meaning | Example |
|---|---|---|
| `contains()` | Finds text anywhere in a string | `df.filter(col("name").contains("Ali"))` |
| `startswith()` | Finds text at the beginning | `df.filter(col("name").startswith("Al"))` |
| `endswith()` | Finds text at the end | `df.filter(col("name").endswith("ice"))` |
| `like()` | SQL-style pattern matching | `df.filter(col("name").like("A%"))` |

### Understanding LIKE wildcards

| Pattern | Meaning | Example match |
|---|---|---|
| `"A%"` | Starts with A | Alice |
| `"%e"` | Ends with e | Alice |
| `"%li%"` | Contains li anywhere | Alice |
| `"_ob"` | Any one character followed by ob | Bob |

- `%` = Zero or more characters.
- `_` = Exactly one character.

## 7. dropDuplicates()

**Meaning:** Removes duplicate rows based on one or more specified columns.

```python
df.dropDuplicates(["emp_id"]).show()
```

**Meaning:** If multiple rows have the same `emp_id`, only one row is retained.

You can also use multiple columns:

```python
df.dropDuplicates(["emp_id", "emp_name"]).show()
```

**Important:** When other column values differ, Spark does not guarantee which duplicate row will be retained.

## 8. distinct()

**Meaning:** Removes duplicate entire rows from a DataFrame.

```python
df.distinct().show()
```

**Difference:**

| dropDuplicates() | distinct() |
|---|---|
| Can check selected columns | Checks all columns |
| Removes duplicates based on specified columns | Removes duplicate complete rows |
| Can be used without arguments to check all columns | Always checks all columns |

## 9. groupBy()

**Meaning:** Groups rows based on one or more columns so that we can calculate aggregates.

```python
from pyspark.sql.functions import sum, avg, count

data = [
    ("HR", 30000),
    ("HR", 40000),
    ("IT", 50000),
    ("IT", 60000)
]

df = spark.createDataFrame(data, ["department", "salary"])

result = df.groupBy("department").agg(
    sum("salary").alias("total_salary"),
    avg("salary").alias("average_salary"),
    count("*").alias("employee_count")
)

display(result)
```

**Output:**

| department | total_salary | average_salary | employee_count |
|---|---:|---:|---:|
| HR | 70000 | 35000 | 2 |
| IT | 110000 | 55000 | 2 |

**Remember:** `groupBy()` creates groups; `agg()` calculates values for each group.

## 10. Joins

**Meaning:** Joins combine data from two DataFrames based on a matching condition.

Example DataFrames:

```python
employees = [
    (1, "Alice", 101),
    (2, "Bob", 102),
    (3, "Charlie", 103)
]

departments = [
    (101, "HR"),
    (102, "IT"),
    (104, "Finance")
]

emp_df = spark.createDataFrame(
    employees, ["emp_id", "emp_name", "dept_id"]
)

dept_df = spark.createDataFrame(
    departments, ["dept_id", "dept_name"]
)
```

### Types of joins

| Join type | Meaning |
|---|---|
| Inner | Returns only matching rows from both DataFrames |
| Left | Returns all left rows and matching right rows |
| Right | Returns all right rows and matching left rows |
| Full Outer / Outer | Returns all rows from both sides; unmatched values become NULL |
| Left Semi | Returns left-side rows that have a match on the right; only left columns are returned |
| Left Anti | Returns left-side rows that do not have a match on the right |
| Cross | Returns every possible combination of rows |

### Syntax

```python
# Inner join
emp_df.join(dept_df, "dept_id", "inner").show()

# Left join
emp_df.join(dept_df, "dept_id", "left").show()

# Right join
emp_df.join(dept_df, "dept_id", "right").show()

# Full outer join
emp_df.join(dept_df, "dept_id", "outer").show()

# Left semi join
emp_df.join(dept_df, "dept_id", "left_semi").show()

# Left anti join
emp_df.join(dept_df, "dept_id", "left_anti").show()
```

**Remember:** `left_semi` and `left_anti` return only columns from the left DataFrame.

## 11. union()

**Meaning:** Combines rows from two DataFrames vertically, matching columns by position.

```python
df1 = spark.createDataFrame(
    [(1, "Alice"), (2, "Bob")],
    ["id", "name"]
)

df2 = spark.createDataFrame(
    [(2, "Bob"), (3, "Charlie")],
    ["id", "name"]
)

df1.union(df2).show()
```

**Output:** Four rows, including the duplicate Bob row.

### Removing duplicates

```python
df1.union(df2).distinct().show()
```

**Output:** Three unique complete rows.

## 12. unionAll()

**Meaning:** Combines rows and retains duplicates. In PySpark, `unionAll()` is an alias for `union()`.

```python
df1.unionAll(df2).show()
```

**Remember:** Both `union()` and `unionAll()` retain duplicates.

## 13. unionByName()

**Meaning:** Combines rows by matching column names instead of column positions.

```python
df1.unionByName(df2).show()
```

**Removing duplicates:**

```python
df1.unionByName(df2).distinct().show()
```

**Comparison:**

| Syntax | Meaning |
|---|---|
| `union()` | Combines by column position; retains duplicates |
| `union().distinct()` | Combines by position; removes duplicate complete rows |
| `unionAll()` | Same behavior as `union()` |
| `unionByName()` | Combines by column name; retains duplicates |
| `unionByName().distinct()` | Combines by column name; removes duplicate complete rows |

## 14. StructType and StructField

**StructType meaning:** Represents the complete schema of a DataFrame.

**StructField meaning:** Represents one individual column in that schema.

Think of it like this:

- StructType = Employee table structure.
- StructField = Individual columns such as emp_id, emp_name, and salary.

**When do we use them?**

When creating a DataFrame with a manually defined schema, especially when we want to specify each column's data type.

### Example

```python
from pyspark.sql.types import (
    StructType,
    StructField,
    IntegerType,
    StringType,
    DoubleType
)

data = [
    (1, "Alice", 50000.0),
    (2, "Bob", 60000.0)
]

schema = StructType([
    StructField("emp_id", IntegerType(), True),
    StructField("emp_name", StringType(), True),
    StructField("salary", DoubleType(), True)
])

df = spark.createDataFrame(data, schema)

df.printSchema()
```

**Output:**
```text
root
 |-- emp_id: integer (nullable = true)
 |-- emp_name: string (nullable = true)
 |-- salary: double (nullable = true)
```

**Remember:**

- `StructType()` = Groups all column definitions.
- `StructField()` = Defines one column.
- `IntegerType()` = Integer data type.
- `StringType()` = String data type.
- `DoubleType()` = Double data type.
- `True` = Column allows NULL values.
- `False` = Column is declared as non-nullable.

## 15. Pivot

**Meaning:** Converts unique row values into separate columns and applies an aggregation.

Example input:

| department | gender | salary |
|---|---|---:|
| HR | Male | 30000 |
| HR | Female | 40000 |
| IT | Male | 50000 |
| IT | Female | 60000 |

**Code:**

```python
data = [
    ("HR", "Male", 30000),
    ("HR", "Female", 40000),
    ("IT", "Male", 50000),
    ("IT", "Female", 60000)
]

df = spark.createDataFrame(
    data, ["department", "gender", "salary"]
)

result = df.groupBy("department").pivot("gender").sum("salary")

display(result)
```

**Output:**

| department | Female | Male |
|---|---:|---:|
| HR | 40000 | 30000 |
| IT | 60000 | 50000 |

**Remember:** Pivot turns row values into columns. It generally requires an aggregation such as `sum()`, `count()`, or `avg()`.

## 16. Unpivot

**Meaning:** Converts multiple columns into rows.

Example input:

| department | Female | Male |
|---|---:|---:|
| HR | 40000 | 30000 |
| IT | 60000 | 50000 |

**Code (Spark SQL):**

```python
df.createOrReplaceTempView("salary_pivot")

result = spark.sql("""
    SELECT department, gender, salary
    FROM salary_pivot
    UNPIVOT (
        salary FOR gender IN (Female, Male)
    )
""")

display(result)
```

**Output:**

| department | gender | salary |
|---|---|---:|
| HR | Female | 40000 |
| HR | Male | 30000 |
| IT | Female | 60000 |
| IT | Male | 50000 |

**Remember:** Unpivot turns columns into rows. It is the reverse reshaping operation of pivot.

---

## Quick Revision

| Concept | One-line meaning |
|---|---|
| DataFrame | Data organized into rows and columns |
| `printSchema()` | Displays column names and data types |
| `withColumn()` | Creates or modifies a column |
| `withColumnRenamed()` | Renames a column |
| `filter()` | Filters rows based on a condition |
| `contains()` | Finds text anywhere |
| `startswith()` | Finds text at the beginning |
| `endswith()` | Finds text at the end |
| `like()` | Matches SQL-style patterns |
| `dropDuplicates()` | Removes duplicates based on selected columns |
| `distinct()` | Removes duplicate complete rows |
| `groupBy()` | Groups rows for aggregation |
| `join()` | Combines two DataFrames |
| `union()` | Combines rows by position |
| `unionAll()` | Same as union; retains duplicates |
| `unionByName()` | Combines rows by column names |
| `StructType` | Complete DataFrame schema |
| `StructField` | One column definition |
| `pivot()` | Converts row values into columns |
| `unpivot` | Converts columns into rows |

**Important:** Most PySpark DataFrame transformations return a new DataFrame. They do not modify the original DataFrame in place. Assign the result to a variable if you want to keep it.

