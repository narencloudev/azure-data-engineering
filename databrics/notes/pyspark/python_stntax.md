# Python Syntax – Categories, Meanings and Examples

## 1. Variables and Operators

| Syntax | Category | Simple meaning | Example |
|---|---|---|---|
| `name` | Variable | Stores a value | `name = "Alice"` |
| `=` | Assignment operator | Assigns a value to a variable | `age = 25` |
| `+` | Arithmetic operator | Addition | `10 + 5` |
| `-` | Arithmetic operator | Subtraction | `10 - 5` |
| `*` | Arithmetic operator | Multiplication | `10 * 5` |
| `/` | Arithmetic operator | Division | `10 / 5` |
| `==` | Comparison operator | Checks equality | `age == 25` |
| `!=` | Comparison operator | Checks inequality | `age != 25` |
| `>` | Comparison operator | Greater than | `age > 20` |
| `<` | Comparison operator | Less than | `age < 30` |
| `+=` | Assignment operator | Adds and assigns | `age += 1` |

## 2. Brackets and Symbols

| Syntax | Name | Category / purpose | Simple example |
|---|---|---|---|
| `()` | Parentheses | Function or class call; grouping | `print("Hello")` |
| `[]` | Square brackets | List creation or accessing items | `names = ["Alice", "Bob"]` |
| `{}` | Curly brackets | Dictionary or set creation | `{"name": "Alice"}` |
| `:` | Colon | Starts a code block or separates dictionary keys and values | `if age > 18:` |
| `,` | Comma | Separates values or arguments | `print("Alice", 25)` |
| `.` | Dot operator | Accesses methods or attributes | `df.show()` |
| `""` | Double quotes | Defines a string | `"Alice"` |
| `''` | Single quotes | Defines a string | `'Alice'` |
| `#` | Hash symbol | Adds a comment | `# Employee data` |
| `*` | Unpacking operator | Unpacks iterable elements as arguments | `func(*values)` |
| `**` | Double unpacking operator | Unpacks dictionary entries as keyword arguments | `func(**data)` |

## 3. Python Data Types

| Data type | Meaning | Simple example |
|---|---|---|
| `int` | Whole number | `age = 25` |
| `float` | Decimal number | `salary = 50000.5` |
| `str` | Text | `name = "Alice"` |
| `bool` | True or False | `is_active = True` |
| `list` | Collection of values; changeable | `[10, 20, 30]` |
| `tuple` | Collection of values; immutable | `(10, 20, 30)` |
| `dict` | Key-value pairs | `{"name": "Alice"}` |
| `set` | Collection of unique values | `{10, 20, 30}` |
| `None` | Represents no value | `result = None` |

## 4. Functions and Methods

| Syntax | Category | Simple meaning | Example |
|---|---|---|---|
| `def` | Keyword | Defines a function | `def greet():` |
| `return` | Keyword | Sends a result back | `return 10` |
| `()` | Function call | Executes a function | `greet()` |
| `print()` | Built-in function | Displays output | `print("Hello")` |
| `len()` | Built-in function | Returns length | `len("Alice")` |
| `type()` | Built-in function | Returns data type | `type(25)` |
| `range()` | Built-in function | Generates a sequence of numbers | `range(5)` |
| `.upper()` | String method | Converts text to uppercase | `"alice".upper()` |
| `.lower()` | String method | Converts text to lowercase | `"ALICE".lower()` |

## 5. Conditional Statements and Loops

| Syntax | Category | Simple meaning | Example |
|---|---|---|---|
| `if` | Conditional | Executes code when condition is true | `if age > 18:` |
| `elif` | Conditional | Checks another condition | `elif age == 18:` |
| `else` | Conditional | Executes when previous conditions are false | `else:` |
| `for` | Loop | Iterates through items | `for x in names:` |
| `while` | Loop | Repeats while condition is true | `while age < 30:` |
| `break` | Loop control | Stops the loop | `break` |
| `continue` | Loop control | Skips current iteration | `continue` |
| `pass` | Placeholder | Does nothing; keeps block syntactically valid | `pass` |
| `in` | Membership operator | Checks whether a value exists in a collection | `"Alice" in names` |

## 6. Importing Modules and Classes

| Syntax | Category | Simple meaning | Example |
|---|---|---|---|
| `import` | Keyword | Imports a module | `import math` |
| `from` | Keyword | Imports from a module | `from math import sqrt` |
| `as` | Keyword | Creates an alias | `import pandas as pd` |
| `class` | Keyword | Defines a class | `class Employee:` |
| `object` | Concept | Instance created from a class | `emp = Employee()` |

## 7. PySpark Schema Syntax

| Syntax | Category | Simple meaning | Example |
|---|---|---|---|
| `StructType` | PySpark class | Defines complete DataFrame schema | `StructType([...])` |
| `StructField` | PySpark class | Defines an individual column | `StructField("id", IntegerType(), True)` |
| `IntegerType()` | PySpark data type | Whole number column | `IntegerType()` |
| `StringType()` | PySpark data type | Text column | `StringType()` |
| `DoubleType()` | PySpark data type | Decimal number column | `DoubleType()` |
| `BooleanType()` | PySpark data type | True/False column | `BooleanType()` |
| `True` | Boolean value | Allows NULL values in schema | `StructField("id", IntegerType(), True)` |
| `False` | Boolean value | Does not allow NULL values according to schema | `StructField("id", IntegerType(), False)` |

### Complete PySpark Schema Example

```python
from pyspark.sql.types import StructType, StructField, IntegerType, StringType, DoubleType

schema = StructType([
    StructField("emp_id", IntegerType(), True),
    StructField("emp_name", StringType(), True),
    StructField("salary", DoubleType(), True)
])
```

**How to read this structure:**

1. `schema` – Variable name.
2. `=` – Assignment operator.
3. `StructType` – Class that defines the complete schema.
4. `()` – Parentheses used to pass arguments to the class constructor.
5. `[]` – List containing multiple column definitions.
6. `StructField()` – Defines each individual column.
7. `,` – Separates the arguments and list items.

## 8. PySpark DataFrame Operations

| Syntax | Category | Simple meaning | Example |
|---|---|---|---|
| `spark` | SparkSession object | Entry point to Spark | `spark.createDataFrame(...)` |
| `createDataFrame()` | Method | Creates a DataFrame | `spark.createDataFrame(data, schema)` |
| `select()` | DataFrame method | Selects columns | `df.select("name")` |
| `filter()` | DataFrame method | Filters rows | `df.filter(df.age > 25)` |
| `withColumn()` | DataFrame method | Adds or replaces a column | `df.withColumn("new_age", df.age + 1)` |
| `drop()` | DataFrame method | Removes columns | `df.drop("age")` |
| `groupBy()` | DataFrame method | Groups rows | `df.groupBy("city")` |
| `agg()` | DataFrame method | Performs aggregations | `df.groupBy("city").agg(...)` |
| `join()` | DataFrame method | Combines DataFrames | `df1.join(df2, "id")` |
| `union()` | DataFrame method | Combines rows vertically | `df1.union(df2)` |
| `distinct()` | DataFrame method | Removes duplicate rows | `df.distinct()` |
| `dropDuplicates()` | DataFrame method | Removes duplicates based on selected columns | `df.dropDuplicates(["id"])` |
| `orderBy()` | DataFrame method | Sorts rows | `df.orderBy("salary")` |
| `show()` | DataFrame method | Displays rows | `df.show()` |
| `count()` | DataFrame method | Counts rows | `df.count()` |
| `printSchema()` | DataFrame method | Displays schema | `df.printSchema()` |

## 9. Important Differences to Remember

| Concept | Difference |
|---|---|
| Variable vs Function | Variable stores a value; function performs an operation. |
| Function vs Method | A method is a function associated with an object or class. |
| Class vs Object | Class is a blueprint; object is an instance of that class. |
| List vs Tuple | List is changeable; tuple is immutable. |
| List vs Dictionary | List stores items; dictionary stores key-value pairs. |
| `()` vs `[]` | Parentheses are commonly used for calls; square brackets are used for lists and indexing. |
| `=` vs `==` | `=` assigns; `==` compares. |
| `True` vs `"True"` | `True` is Boolean; `"True"` is a string. |

## 10. Quick Memory Rules

- `()` → Call or pass arguments.
- `[]` → List or access an item.
- `{}` → Dictionary or set.
- `:` → Start a block or separate dictionary key and value.
- `,` → Separate items.
- `.` → Access a method or attribute.
- `=` → Assign a value.
- `==` → Compare values.
- `#` → Comment.
- `*` → Unpack items.

**Learning tip:** First understand Python syntax and data structures. Then learn how PySpark uses the same Python syntax to work with distributed data.