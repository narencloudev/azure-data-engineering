# 09 – Analytical Data Modelling

## 1. Learning Objectives

By the end of this category, you should be able to:

- Explain what analytical data modelling is and why it is required.
- Differentiate operational and analytical data models.
- Understand OLTP and OLAP systems.
- Understand facts, dimensions, measures, and grain.
- Design fact tables and dimension tables.
- Understand star schema and snowflake schema.
- Identify different types of fact tables.
- Understand dimension types and Slowly Changing Dimensions (SCD).
- Understand surrogate keys, natural keys, and dimension relationships.
- Understand role-playing, conformed, junk, and degenerate dimensions.
- Understand data warehouse modelling principles.
- Design a foundational LogiTrack analytical model.
- Explain analytical modelling decisions in data engineering interviews.

**Scope:** This category focuses on analytical data modelling concepts and logical design. We will not create physical tables, write DDL, or implement pipelines here.

---

# 2. What Is Analytical Data Modelling?

## 2.1 Simple Definition

Analytical data modelling is the process of organizing data so that business users can efficiently analyze information, measure performance, identify trends, and make decisions.

In simple words:

**Analytical data modelling organizes business data in a way that makes reporting and analysis easier.**

Consider LogiTrack.

The operations team wants to answer:

- How many shipments were created this month?
- How many shipments were successfully delivered?
- Which delivery partner has the highest delivery success rate?
- Which warehouse has the longest processing time?
- Which region has the highest shipment volume?
- How many shipments were delayed?
- What is the average delivery duration?

The operational system may store customer, shipment, warehouse, partner, and event information in separate structures.

A business report needs to combine and analyze that information.

Analytical modelling organizes the information into a structure that supports these questions.

## 2.2 Operational Model vs Analytical Model

Consider a customer creating a shipment.

An operational system needs to:

- Create the shipment.
- Update its current status.
- Assign a delivery partner.
- Record delivery events.
- Process payments.

An analytical system needs to:

- Count shipments.
- Calculate delivery performance.
- Compare delivery partners.
- Analyze historical trends.
- Measure warehouse efficiency.

The purpose of the data structure is different.

| Aspect | Operational data model | Analytical data model |
|---|---|---|
| Primary purpose | Run business operations | Analyze business performance |
| Typical users | Applications and operational teams | Analysts, managers, executives |
| Data | Current and transactional records | Historical and integrated data |
| Design focus | Transaction integrity | Query and analytical usability |
| Common structure | Normalized relational model | Dimensional model |
| Typical operations | Insert, update, delete | Read, aggregate, compare |
| Example | Create shipment | Calculate monthly delivery success |

### Why do we need a separate analytical model?

A business should not necessarily run complex analytical reports directly against its operational application database.

Doing so may:

- Affect operational performance.
- Require complicated joins.
- Make historical analysis difficult.
- Create inconsistent reporting definitions.
- Mix application requirements with analytical requirements.

An analytical model provides a structure designed for reporting and analysis.

## 2.3 OLTP vs OLAP

These two terms describe different types of system workloads.

### OLTP – Online Transaction Processing

OLTP systems process everyday business transactions.

LogiTrack OLTP examples:

- Creating a shipment.
- Updating a shipment status.
- Assigning a delivery partner.
- Recording a payment.
- Updating a customer contact number.

Characteristics:

- Frequent inserts and updates.
- Individual record processing.
- Transaction consistency.
- Operational business workflows.
- Often normalized data structures.

### OLAP – Online Analytical Processing

OLAP systems support analytical queries and reporting.

LogiTrack OLAP examples:

- Total shipments by month.
- Delivery success rate by partner.
- Average warehouse processing time.
- Delayed shipments by region.
- Shipment trends over multiple years.

Characteristics:

- Read-heavy analytical workloads.
- Aggregations over many records.
- Historical comparisons.
- Multiple dimensions of analysis.
- Often dimensional data structures.

### Comparison

| Aspect | OLTP | OLAP |
|---|---|---|
| Meaning | Transaction processing | Analytical processing |
| Main goal | Execute business operations | Analyze business data |
| Example | Create a shipment | Analyze shipment performance |
| Query pattern | Individual records | Large datasets and aggregations |
| Data focus | Operational transactions | Historical and integrated data |
| Typical model | Normalized | Dimensional |
| Workload | Many small transactions | Analytical queries |

**Important:** OLTP and OLAP describe workload patterns and system purposes. They are not simply names for SQL databases and data warehouses. Technologies can support different workloads, and actual architecture depends on the use case.

## 2.4 Advantages and Limitations of Analytical Modelling

**Advantages**

- Simplifies business reporting.
- Supports consistent KPI calculations.
- Makes historical analysis easier.
- Improves analytical query organization.
- Supports multiple business dimensions.
- Provides reusable facts and dimensions.

**Limitations and trade-offs**

- Requires careful definition of grain and measures.
- Historical changes need explicit handling.
- Multiple source systems can create identity and consistency challenges.
- A model designed for one reporting requirement may not fit every analytical workload.
- Maintaining dimensions and facts requires governance.

**When to use it:** When a business needs integrated, historical, repeatable reporting and analysis across business processes.

---

# 3. Understanding Facts, Dimensions, and Measures

These are the central building blocks of dimensional modelling.

## 3.1 What Is a Fact?

A fact represents a business event, measurement, or activity that an organization wants to analyze.

LogiTrack examples:

- A shipment being created.
- A shipment being delivered.
- A warehouse processing a shipment.
- A payment being received.
- A delivery attempt occurring.

Facts are usually represented in fact tables in dimensional models.

Examples of measurable facts:

- Shipment count.
- Shipping cost.
- Shipment weight.
- Delivery duration.
- Number of delivery attempts.
- Payment amount.

### Simple analogy

In a supermarket:

- A product is what is sold.
- A customer is who buys it.
- A date tells us when it happened.
- The sale amount measures how much was sold.

The sale is the business event.

In LogiTrack, a shipment event or completed shipment is the business activity we want to measure.

### Why do facts matter?

Facts allow the business to quantify performance.

Without facts, we may know which customers and warehouses exist, but we cannot measure shipment volumes, costs, or delivery performance.

## 3.2 What Is a Dimension?

A dimension provides descriptive context for analyzing facts.

Examples:

| Dimension | Descriptive information |
|---|---|
| Customer | Customer name, type, region |
| Date | Day, month, quarter, year |
| Warehouse | Warehouse name, city, region |
| Delivery Partner | Partner name, service type |
| Location | City, state, country |
| Shipment | Shipment number, service type, priority |

A dimension answers questions such as:

- Which customer?
- Which warehouse?
- Which partner?
- Which region?
- Which date?
- Which shipment type?

### Example

Suppose LogiTrack reports:

**Total delivered shipments = 12,500**

This number alone does not explain much.

The business may want to know:

- By which month?
- By which region?
- By which delivery partner?
- By which customer?
- By which service type?

Dimensions provide the context needed to analyze facts.

## 3.3 What Is a Measure?

A measure is a numerical value that can be analyzed or aggregated.

Examples:

- Shipment_Count.
- Shipping_Cost.
- Shipment_Weight.
- Delivery_Duration_Minutes.
- Payment_Amount.
- Delivery_Attempt_Count.

Measures are commonly stored in fact tables.

### Types of Measures

Measures can be categorized by how they behave when aggregated.

#### A. Additive Measures

An additive measure can be summed across all relevant dimensions.

Example:

Shipment_Count.

If there are:

- 100 shipments in Hyderabad.
- 200 shipments in Chennai.

Total shipment count is 300.

Shipping cost is another possible additive measure, assuming the business defines it consistently.

#### B. Semi-Additive Measures

A semi-additive measure can be summed across some dimensions but not across others.

Example:

Warehouse inventory balance.

You may sum inventory across warehouses for a particular date, but summing daily inventory balances across multiple dates usually does not produce a meaningful total.

In LogiTrack, an outstanding shipment balance at a particular reporting time may be semi-additive.

#### C. Non-Additive Measures

A non-additive measure cannot generally be summed meaningfully.

Examples:

- Delivery success percentage.
- Average delivery duration.
- On-time delivery rate.

If one region has an 80% success rate and another has a 90% success rate, adding them to get 170% is meaningless.

Percentages and averages should usually be recalculated from their underlying components or aggregated using an appropriate weighted method.

## 3.4 Facts vs Dimensions vs Measures

| Concept | Meaning | LogiTrack example |
|---|---|---|
| Fact | Business event or measurement record | Shipment delivery |
| Dimension | Descriptive context | Customer, Date, Partner |
| Measure | Numerical value | Delivery duration |
| Fact table | Stores fact records and dimensional references | FactShipment |
| Dimension table | Stores descriptive attributes | DimCustomer |

**Remember:**

- Fact = What happened?
- Dimension = Who, what, where, and when?
- Measure = How much or how many?

---

# 4. Grain – The Most Important Fact Table Decision

## 4.1 What Is Grain?

Grain defines exactly what one row in a fact table represents.

In simple words:

**Grain tells us the meaning of one record in a fact table.**

Before designing a fact table, you must decide what one row means.

This is one of the most important decisions in dimensional modelling.

## 4.2 LogiTrack Example

Imagine a table containing:

| Shipment_ID | Event_Type | Event_Timestamp |
|---|---|---|
| SH1001 | Created | 09:00 |
| SH1001 | Dispatched | 10:30 |
| SH1001 | In Transit | 15:00 |
| SH1001 | Delivered | 18:00 |

What does one row represent?

It represents one shipment event, not one shipment.

The grain is:

**One row per shipment event.**

Therefore, the same Shipment_ID can appear multiple times.

Now consider another analytical table:

| Shipment_ID | Created_Date | Delivered_Date | Delivery_Duration |
|---|---|---|---|
| SH1001 | 2026-12-01 | 2026-12-02 | 1 day |
| SH1002 | 2026-12-01 | 2026-12-03 | 2 days |

Here, the grain is:

**One row per shipment.**

The same shipment should not appear multiple times in this fact table if the grain is truly one row per shipment.

## 4.3 Why Does Grain Matter?

Suppose we want to calculate total shipment count.

If the event-level table contains four rows for SH1001, counting rows gives four.

But the actual shipment count is one.

Without understanding grain, we may produce incorrect reports.

Grain determines:

- What each record represents.
- Which dimensions can be associated with the fact.
- Which measures are valid.
- Whether records can be aggregated safely.
- How duplicates should be interpreted.

## 4.4 Common Grain Types

| Grain | Meaning | LogiTrack example |
|---|---|---|
| Transaction grain | One row per transaction | One row per shipment creation |
| Event grain | One row per business event | One row per shipment status event |
| Line-item grain | One row per item in a transaction | One row per package or item in a shipment |
| Periodic snapshot grain | One row per entity per reporting period | One row per shipment per day |
| Accumulating snapshot grain | One row per process instance updated as milestones occur | One row per shipment lifecycle |

## 4.5 How to Define Grain

Use this sequence:

1. Identify the business process.
2. Identify the event or measurement to analyze.
3. Define exactly what one record represents.
4. Identify the dimensions that describe that record.
5. Identify the measures that make sense at that grain.
6. Confirm the definition with business stakeholders.

Example:

Business requirement: Analyze every shipment status change.

Grain: One row per shipment event.

Business requirement: Analyze the overall delivery duration of each shipment.

Grain: One row per shipment.

## 4.6 Common Grain Mistakes

- Designing a fact table before defining its grain.
- Mixing shipment-level and event-level records in the same fact without a clear design.
- Counting event records as shipment records.
- Adding measures that do not belong at the selected grain.
- Assuming Shipment_ID must always be unique in every fact table.

**Interview importance:** If asked to design a fact table, state the grain first. It demonstrates that you understand what each row represents.

---

# 5. Fact Tables

## 5.1 What Is a Fact Table?

A fact table stores measurable business events or observations along with references to related dimensions.

It generally contains:

- Foreign keys to dimensions.
- Numerical measures.
- Business identifiers or degenerate identifiers where appropriate.
- Date or time references.
- Other fact-related information required by the grain.

Example conceptual structure:

**FactShipment**

| Shipment_Key | Customer_Key | Date_Key | Partner_Key | Shipment_Count | Shipping_Cost |
|---|---|---|---|---:|---:|
| 1001 | 101 | 20261201 | 201 | 1 | 250 |
| 1002 | 102 | 20261201 | 202 | 1 | 300 |

This is an illustrative design. It is not a physical table specification.

## 5.2 Characteristics of Fact Tables

- Often contain many records.
- Usually have a clearly defined grain.
- Contain references to dimensions.
- Store measures or event-related information.
- Support aggregation and analytical queries.

## 5.3 Types of Fact Tables

Three important types are:

1. Transaction fact table.
2. Periodic snapshot fact table.
3. Accumulating snapshot fact table.

### A. Transaction Fact Table

A transaction fact table stores one row for each individual business event or transaction at its defined grain.

LogiTrack example:

One row per shipment event.

| Event_ID | Shipment_ID | Event_Type | Event_Timestamp |
|---|---|---|---|
| E001 | SH1001 | Created | 09:00 |
| E002 | SH1001 | Dispatched | 10:30 |
| E003 | SH1001 | Delivered | 18:00 |

Use it when the business needs detailed event-level analysis.

Possible questions:

- How many shipment events occurred?
- How many delivery attempts happened?
- How long did shipments remain at each stage?

Advantages:

- Detailed historical records.
- Flexible analysis.
- Supports investigation of individual events.

Limitations:

- Can contain a large number of records.
- Requires careful handling of event duplicates.
- Aggregation must respect event-level grain.

### B. Periodic Snapshot Fact Table

A periodic snapshot fact table stores a summary of business status or measurements at a defined regular interval.

Example:

One row per shipment per day.

| Date | Shipment_ID | Current_Status |
|---|---|---|
| Dec 01 | SH1001 | In Transit |
| Dec 02 | SH1001 | Out for Delivery |
| Dec 03 | SH1001 | Delivered |

This allows the business to understand the state of shipments over time.

Use it when the business needs regular snapshots of balances, statuses, or operational conditions.

Examples outside LogiTrack:

- Daily inventory balance.
- Monthly account balance.
- Daily active customer count.

Advantages:

- Supports historical state analysis.
- Makes period-based reporting easier.
- Useful for tracking changing operational conditions.

Limitations:

- Repeated snapshots can increase data volume.
- Snapshot frequency must be selected carefully.
- Missing snapshots can affect interpretation.

### C. Accumulating Snapshot Fact Table

An accumulating snapshot represents a business process with multiple milestones.

A single row is associated with a process instance and is updated as milestones occur.

LogiTrack example:

One row per shipment lifecycle.

| Shipment_ID | Created_Time | Pickup_Time | Dispatch_Time | Delivery_Time |
|---|---|---|---|---|
| SH1001 | 09:00 | 10:00 | 11:00 | 18:00 |
| SH1002 | 09:30 | 11:00 | 12:30 | 20:00 |

The row is initially created when the shipment enters the process. As milestones happen, the corresponding milestone values are populated.

Use it when the business wants to analyze the duration between process milestones.

Possible measures:

- Creation to pickup duration.
- Pickup to dispatch duration.
- Dispatch to delivery duration.
- Total delivery duration.

Advantages:

- Easy to analyze process duration.
- Milestones are available in one record.
- Useful for workflow and process performance.

Limitations:

- Records are updated as the process progresses.
- It is not a complete replacement for event history.
- Repeated or unexpected milestones require careful handling.

## 5.4 Comparison of Fact Table Types

| Aspect | Transaction | Periodic Snapshot | Accumulating Snapshot |
|---|---|---|---|
| Grain | One event or transaction | One entity per period | One process instance |
| Record behavior | Usually appended | New record per period | Updated as milestones occur |
| History | Detailed event history | Periodic state history | Process milestone history |
| LogiTrack example | Shipment events | Daily shipment status | Shipment lifecycle |
| Main use | Detailed activity analysis | Trend and state analysis | Process duration analysis |

**Important:** These fact types are not interchangeable. Select the type based on the business process and analytical questions.

---

# 6. Dimension Tables

## 6.1 What Is a Dimension Table?

A dimension table stores descriptive information that gives context to facts.

Examples:

- DimCustomer.
- DimDate.
- DimWarehouse.
- DimDeliveryPartner.
- DimLocation.
- DimShipment.

A dimension table often contains:

- A surrogate key.
- A business identifier.
- Descriptive attributes.
- Classification fields.
- Hierarchies.
- Historical validity information when required.

## 6.2 Example: DimCustomer

| Customer_Key | Customer_ID | Customer_Name | Customer_Type | Region |
|---|---|---|---|---|
| 101 | C101 | ABC Retail | Business | South |
| 102 | C102 | XYZ Stores | Business | East |
| 103 | C103 | QuickMart | Business | West |

The dimension makes customer-level analysis easier.

Business questions:

- Which customer creates the most shipments?
- What is the delivery success rate by customer?
- Which region contributes the most shipment volume?

## 6.3 Example: DimWarehouse

| Warehouse_Key | Warehouse_ID | Warehouse_Name | City | Region |
|---|---|---|---|---|
| 201 | W101 | Hyderabad WH | Hyderabad | South |
| 202 | W102 | Chennai WH | Chennai | South |
| 203 | W103 | Delhi WH | Delhi | North |

Business questions:

- Which warehouse processes the most shipments?
- Which warehouse has the longest processing time?
- Which region has the highest warehouse workload?

## 6.4 Dimension Attributes and Hierarchies

Dimensions may contain hierarchies that support different levels of analysis.

Example: Date dimension.

| Date | Month | Quarter | Year |
|---|---|---|---|
| 2026-12-01 | December | Q4 | 2026 |
| 2026-12-02 | December | Q4 | 2026 |

The business can analyze:

- Daily delivery volume.
- Monthly delivery volume.
- Quarterly delivery volume.
- Yearly delivery volume.

Example: Geography hierarchy.

City → State → Country

This supports location-based analysis at different levels.

## 6.5 Why Dimensions Matter

Dimensions make facts understandable.

Without dimensions, a fact table may contain identifiers and measures that are difficult for business users to interpret.

Dimensions provide the descriptive context needed for filtering, grouping, and comparison.

---

# 7. Star Schema

## 7.1 What Is a Star Schema?

A star schema is a dimensional model where a central fact table connects directly to surrounding dimension tables.

It resembles a star.

Example:

```text
                 DimCustomer
                      |
                      |
DimDate -------- FactShipment -------- DimDeliveryPartner
                      |
                      |
                 DimWarehouse
                      |
                      |
                  DimLocation
```

The fact table is at the center.

Dimension tables surround it.

## 7.2 LogiTrack Example

Fact table:

`FactShipment`

Dimensions:

- `DimCustomer`
- `DimDate`
- `DimDeliveryPartner`
- `DimWarehouse`
- `DimLocation`
- `DimShipment`

Possible business questions:

- Shipments by customer.
- Shipments by month.
- Delivery performance by partner.
- Shipment volume by warehouse.
- Shipment count by destination city.

## 7.3 Characteristics

- Central fact table.
- Dimension tables connect directly to the fact.
- Dimensions often contain descriptive attributes in a relatively denormalized structure.
- Easy for analysts to understand.
- Commonly used in data warehouses and analytical platforms.

## 7.4 Advantages

- Simple structure.
- Easier analytical queries.
- Clear relationship between facts and dimensions.
- Good usability for BI reporting.
- Often reduces the complexity of analytical joins.

## 7.5 Limitations

- Descriptive information may be repeated across dimension records.
- Large dimensions may contain many attributes.
- Some enterprise hierarchies may require more complex structures.
- Historical dimension management still requires careful design.

## 7.6 When to Use It

Use a star schema when business reporting needs a clear, user-friendly structure with facts connected to descriptive dimensions.

---

# 8. Snowflake Schema

## 8.1 What Is a Snowflake Schema?

A snowflake schema is a dimensional model where some dimension structures are further normalized into related tables.

Instead of keeping all descriptive information in one dimension table, some attributes are separated into additional related structures.

## 8.2 LogiTrack Example

A star-style location dimension might contain:

| Location_Key | City | State | Country |
|---|---|---|---|
| 1 | Hyderabad | Telangana | India |
| 2 | Warangal | Telangana | India |
| 3 | Chennai | Tamil Nadu | India |

A snowflake-style design may separate these into:

- DimLocation.
- DimState.
- DimCountry.

Conceptual relationship:

```text
FactShipment
     |
DimLocation
     |
  DimState
     |
 DimCountry
```

## 8.3 Why Use It?

- Reduces repeated descriptive information.
- Can support shared hierarchical structures.
- May improve control over complex reference data.
- Can help manage large or reusable hierarchies.

## 8.4 Advantages

- Less repeated descriptive information in some structures.
- Explicit hierarchical relationships.
- Reusable reference structures.

## 8.5 Limitations

- More joins.
- Greater structural complexity.
- Potentially harder for business users to understand.
- Query design may become more complicated.

## 8.6 Star vs Snowflake

| Aspect | Star Schema | Snowflake Schema |
|---|---|---|
| Dimension design | More denormalized | More normalized |
| Structure | Simpler | More complex |
| Number of joins | Often fewer | Often more |
| Redundancy | May be higher | May be lower |
| Business usability | Usually simpler | Can require more understanding |
| Example | Location details in one dimension | Location, State, Country separated |

**Important:** Snowflake schema is not the same as Snowflake, the cloud data platform. Here, snowflake refers to a dimensional modelling pattern.

---

# 9. Dimension Types

Dimensions can be classified according to how they are used and managed.

Important dimension types include:

- Slowly Changing Dimensions.
- Role-playing dimensions.
- Conformed dimensions.
- Junk dimensions.
- Degenerate dimensions.
- Static dimensions.
- Inferred dimensions.

## 9.1 Slowly Changing Dimensions (SCD)

### What Is an SCD?

A Slowly Changing Dimension is a technique for managing changes to descriptive information in dimension data over time.

Consider a LogiTrack customer.

Initially:

| Customer_ID | Customer_Name | Region |
|---|---|---|
| C101 | ABC Retail | South |

Later, the customer's region changes.

| Customer_ID | Customer_Name | Region |
|---|---|---|
| C101 | ABC Retail | West |

The business needs to decide:

Should the analytical system show only the latest region, or should it preserve the historical region?

This is the purpose of SCD strategies.

### SCD Type 0 – Retain Original Value

The original attribute value is retained and not updated.

Example:

A customer's original registration date should remain unchanged.

**Use when:** The original value is intended to be permanent.

### SCD Type 1 – Overwrite

The old value is replaced with the new value.

Before:

| Customer_ID | Customer_Name | Region |
|---|---|---|
| C101 | ABC Retail | South |

After:

| Customer_ID | Customer_Name | Region |
|---|---|---|
| C101 | ABC Retail | West |

The old region is no longer available in that dimension record.

**Advantages**

- Simple.
- Maintains only the latest value.
- Does not increase dimension history records for the changed attribute.

**Limitations**

- Historical values are lost.
- Historical reports may show the latest descriptive value rather than the value applicable at the time of the event.

**Use when:** Historical changes are not required for that attribute.

### SCD Type 2 – Create a New Historical Version

A new dimension record is created when a tracked attribute changes.

Example:

| Customer_Key | Customer_ID | Customer_Name | Region | Effective_From | Effective_To | Is_Current |
|---|---|---|---|---|---|---|
| 101 | C101 | ABC Retail | South | Jan 01 | Jun 30 | No |
| 205 | C101 | ABC Retail | West | Jul 01 | NULL | Yes |

The business identifier remains C101.

The surrogate key changes because the new row represents a new historical version.

**Advantages**

- Preserves history.
- Supports historical reporting.
- Allows facts to reference the dimension version applicable at the time of the event.

**Limitations**

- Increases dimension records.
- Requires effective-date and current-record management.
- Requires correct fact-to-dimension key assignment.

**Use when:** Historical attribute values matter to business reporting.

### SCD Type 3 – Maintain Limited Previous History

SCD Type 3 stores the current value and one or more previous values in the same record.

Example:

| Customer_ID | Current_Region | Previous_Region |
|---|---|---|
| C101 | West | South |

**Advantages**

- Simple access to current and previous values.
- Limited historical tracking.

**Limitations**

- Does not preserve unlimited history.
- Requires additional columns for the selected previous values.
- Less flexible than Type 2.

**Use when:** The business needs only a limited comparison, such as current versus previous value.

### SCD Type 4 – Separate Historical Table

The current dimension is maintained separately, while historical versions are stored in a history structure.

This separates current-state access from historical storage.

**Use when:** The design requires a distinct current dimension and historical record structure.

### SCD Type 6 – Hybrid Approach

Type 6 combines aspects of Types 1, 2, and 3.

It can maintain historical versions while also supporting current or previous values in the dimension structure.

**Use when:** The reporting requirement needs a combination of current-state and historical views.

### SCD Comparison

| Type | Main behavior | Preserves history? |
|---|---|---|
| Type 0 | Retain original value | Original only |
| Type 1 | Overwrite | No |
| Type 2 | Add a new version | Yes, full tracked history |
| Type 3 | Keep limited previous value | Limited |
| Type 4 | Separate history structure | Yes |
| Type 6 | Hybrid approach | Yes, with additional current/previous handling |

### LogiTrack SCD Decision

Suppose a delivery partner changes its service region.

The business asks:

"Show delivery performance based on the service region applicable when the shipment was processed."

In this case, Type 2 may be appropriate because the business needs historical region values.

But if the business only wants the latest partner region for all reports, Type 1 may be sufficient.

**The decision must come from the reporting requirement, not personal preference.**

## 9.2 Role-Playing Dimension

A role-playing dimension is one dimension used in multiple roles within the same fact table.

Example:

A shipment has:

- Created Date.
- Pickup Date.
- Dispatch Date.
- Delivered Date.

All four dates can reference the same DimDate.

Conceptually:

```text
                  DimDate
                 /   |   \
                /    |    \
       Created Date  |  Delivered Date
                     |
                 Pickup Date
```

The same date dimension plays different roles.

**Why use it?**

- Reuses one standard date structure.
- Supports consistent date hierarchies.
- Avoids unnecessary copies of the same dimension design.

## 9.3 Conformed Dimension

A conformed dimension is a shared dimension that has consistent meaning and structure across multiple fact tables or business processes.

Example:

LogiTrack has:

- FactShipment.
- FactShipmentEvent.
- FactPayment.

All three may use DimCustomer.

The customer definition should be consistent across these facts.

This allows the business to compare shipment activity, event activity, and payments by the same customer.

**Why is it important?**

- Supports consistent enterprise reporting.
- Enables cross-process analysis.
- Reduces conflicting definitions.

## 9.4 Junk Dimension

A junk dimension combines multiple low-cardinality flags and indicators into one dimension.

Low-cardinality attributes have relatively few possible values.

Example:

- Is_Insured: Yes/No.
- Is_Priority: Yes/No.
- Is_International: Yes/No.
- Is_Weekend_Delivery: Yes/No.

Instead of creating a separate dimension for each flag, the model may combine them into a Junk Dimension.

**Advantages**

- Reduces unnecessary small dimensions.
- Organizes related indicators.
- Can simplify the fact structure.

**Limitations**

- Must be managed carefully as combinations grow.
- Not every descriptive attribute belongs in a junk dimension.

## 9.5 Degenerate Dimension

A degenerate dimension is a business identifier stored directly in the fact table without a separate dimension table.

Example:

Shipment_ID may be stored directly in FactShipment.

Why?

The identifier is useful for filtering and tracing individual business transactions, but a separate dimension with only that identifier may not provide meaningful descriptive value.

**Important:** A degenerate dimension does not mean that the identifier is unimportant. It means the identifier is retained in the fact without a separate dimension structure.

## 9.6 Static Dimension

A static dimension contains relatively stable reference information.

Example:

A small set of shipment priority classifications.

The values may change rarely and may be managed as controlled reference data.

## 9.7 Inferred Dimension

An inferred dimension record is created when a fact arrives before the complete dimension information is available.

Example:

A shipment arrives with Customer_ID C999, but the complete customer details have not yet arrived from the source system.

The data platform may create a placeholder customer dimension record so that the fact can be associated with it.

When complete customer information arrives, the placeholder can be updated according to the platform's rules.

**Why use it?**

It helps manage late-arriving dimensions and maintain fact loading continuity.

---

# 10. Keys in Analytical Modelling

Keys connect fact and dimension tables.

## 10.1 Surrogate Key in a Dimension

A dimension generally uses a surrogate key as its technical identifier.

Example:

| Customer_Key | Customer_ID | Customer_Name |
|---|---|---|
| 101 | C101 | ABC Retail |
| 102 | C102 | XYZ Stores |

Customer_Key is the surrogate key.

Customer_ID is the business identifier.

## 10.2 Why Use Surrogate Keys?

Imagine LogiTrack receives customer information from two systems.

System A:

| Customer_ID | Customer_Name |
|---|---|
| 101 | ABC Retail |

System B:

| Customer_ID | Customer_Name |
|---|---|
| 101 | XYZ Stores |

The same source identifier may refer to different entities in different systems.

A data platform may need a governed enterprise identifier or a surrogate key to distinguish the records.

Surrogate keys also support historical dimension versions in SCD Type 2.

## 10.3 Fact-to-Dimension Relationships

A fact table stores the dimension key that identifies the relevant dimension record.

Example:

| Shipment_Key | Customer_Key | Date_Key | Shipment_Count |
|---|---|---|---:|
| 1001 | 101 | 20261201 | 1 |
| 1002 | 102 | 20261201 | 1 |

The Customer_Key connects FactShipment to DimCustomer.

## 10.4 Unknown and Not Applicable Members

Analytical models sometimes use special dimension members to represent situations such as:

- Unknown customer.
- Missing delivery partner.
- Not applicable location.
- Not yet assigned partner.

These should be clearly defined and consistently managed.

Do not confuse an unknown dimension member with a legitimate business value.

For example, a shipment without an assigned partner is not necessarily a data error if partner assignment happens later in the business process.

---

# 11. Measures and KPI Design

A measure is not automatically a business KPI.

A KPI requires a business definition, calculation method, scope, and interpretation.

## 11.1 Shipment Count

Business question:

How many shipments were created?

A simple conceptual calculation is:

`Shipment Count = Count of distinct shipments`

The calculation must respect the fact table grain.

If the selected fact table contains one row per shipment event, counting rows would count events, not shipments.

## 11.2 Delivery Success Rate

Business definition:

The percentage of eligible shipments successfully delivered.

Illustrative formula:

`Delivery Success Rate = Delivered Shipments / Eligible Shipments × 100`

Business questions must be resolved:

- Which shipment statuses count as eligible?
- Are cancelled shipments excluded?
- Are returned shipments considered failed deliveries?
- What is the reporting period?
- Is the metric based on shipment creation date or delivery date?

Without agreed definitions, different reports may calculate different values.

## 11.3 On-Time Delivery Rate

Illustrative formula:

`On-Time Delivery Rate = On-Time Delivered Shipments / Eligible Delivered Shipments × 100`

The business must define:

- What counts as on time?
- Which promised delivery timestamp applies?
- How are rescheduled deliveries handled?
- Are customer-requested delays excluded?

## 11.4 Average Delivery Duration

Illustrative formula:

`Average Delivery Duration = Average(Delivered Timestamp - Created Timestamp)`

Questions:

- Are only delivered shipments included?
- What timezone standard is used?
- How are missing timestamps handled?
- Are extreme durations excluded or investigated?

## 11.5 Additive vs Non-Additive KPI Design

| Measure | Behavior | Aggregation consideration |
|---|---|---|
| Shipment count | Additive | Can be summed across valid dimensions |
| Shipping cost | Usually additive | Depends on consistent cost definition |
| Shipment weight | Usually additive | Requires consistent units |
| Average delivery duration | Non-additive | Recalculate from underlying durations |
| Delivery success rate | Non-additive | Recalculate numerator and denominator |
| Inventory balance | Semi-additive | Do not blindly sum across time |

**Important:** Business definitions should be documented centrally so that the same KPI does not produce different results across reports.

---

# 12. Date Dimension and Time Analysis

Date analysis is important in almost every analytical platform.

A date dimension provides reusable date-related information.

Example:

**DimDate**

| Date_Key | Calendar_Date | Day | Month | Quarter | Year | Weekday |
|---|---|---:|---|---|---:|---|
| 20261201 | 2026-12-01 | 1 | December | Q4 | 2026 | Tuesday |
| 20261202 | 2026-12-02 | 2 | December | Q4 | 2026 | Wednesday |

A date dimension can also include:

- Financial year.
- Financial quarter.
- Weekend indicator.
- Holiday indicator.
- Month name.
- Week number.

## 12.1 Why Use a Date Dimension?

It provides a consistent way to analyze:

- Daily shipment volumes.
- Monthly delivery performance.
- Quarterly shipping costs.
- Year-over-year growth.
- Weekend versus weekday delivery performance.

## 12.2 Multiple Dates in One Business Process

A shipment may have:

- Created date.
- Pickup date.
- Dispatch date.
- Delivery date.

These can all connect to the same date dimension through different roles.

This is a role-playing dimension.

**Common mistake:** Using only the delivery date for every shipment analysis. The correct date depends on the business question.

---

# 13. Analytical Data Modelling and Historical Data

Operational systems often maintain current values, while analytical systems may need to understand how values changed over time.

Consider this scenario:

A delivery partner operates in the South region until June. In July, the service region changes to West.

Question:

Should a shipment delivered in March be reported under South or West?

If the business wants to report historical performance based on the region applicable in March, the model needs historical dimension handling.

This is one reason SCD Type 2 is important.

## 13.1 Effective Dates

A historical dimension record may include:

- Effective_From.
- Effective_To.
- Is_Current.

These attributes identify when a particular version was valid.

## 13.2 Historical Fact Association

A fact should reference the appropriate dimension version for the intended historical interpretation.

If the dimension key is incorrect, historical reports may show misleading results.

## 13.3 Late-Arriving Data

Suppose a delivery event arrives two days late.

The data platform must decide:

- Which business event date applies?
- Which dimension version was valid at event time?
- Whether the historical report needs correction.
- How to handle late-arriving facts.

This is an important real-world analytical modelling concern.

---

# 14. LogiTrack Analytical Model – Putting It Together

Now we will create a conceptual analytical design for LogiTrack.

## 14.1 Business Requirements

The business wants to analyze:

1. Shipment volume.
2. Delivery success rate.
3. On-time delivery.
4. Delivery duration.
5. Warehouse performance.
6. Delivery partner performance.
7. Customer shipment activity.
8. Shipment trends by date.
9. Shipment event frequency.
10. Payment amounts and payment status.

A single fact table may not be sufficient because these questions involve different business processes and grains.

## 14.2 Proposed Fact Tables

### A. FactShipment

**Grain:** One row per shipment.

Purpose:

Analyze shipment-level performance.

Possible measures:

- Shipment_Count.
- Shipment_Weight.
- Shipping_Cost.
- Delivery_Duration.
- On_Time_Flag.
- Delivered_Flag.

Possible dimensional references:

- Customer.
- Created Date.
- Delivered Date.
- Delivery Partner.
- Origin Warehouse.
- Destination Location.
- Shipment.

### B. FactShipmentEvent

**Grain:** One row per shipment event.

Purpose:

Analyze the shipment lifecycle and event history.

Possible measures:

- Event_Count.
- Event_Duration, where appropriately defined.
- Delivery_Attempt_Count, where the event represents an attempt.

Possible dimensional references:

- Shipment.
- Event Date.
- Event Type.
- Customer.
- Warehouse.
- Delivery Partner.
- Location.

### C. FactShipmentDailySnapshot

**Grain:** One row per shipment per snapshot date.

Purpose:

Analyze shipment status and operational backlog over time.

Possible measures:

- Shipment_Count.
- Open_Shipment_Flag.
- Delayed_Shipment_Flag.

This supports questions such as:

- How many shipments were still in transit at the end of each day?
- How did the delivery backlog change over time?

### D. FactPayment

**Grain:** One row per payment transaction.

Purpose:

Analyze shipment payments.

Possible measures:

- Payment_Amount.
- Refund_Amount.
- Transaction_Count.

Possible dimensional references:

- Customer.
- Shipment.
- Payment Date.
- Payment Method.
- Payment Status.

## 14.3 Proposed Dimensions

| Dimension | Purpose |
|---|---|
| DimDate | Date and calendar analysis |
| DimCustomer | Customer analysis |
| DimShipment | Shipment descriptive information |
| DimDeliveryPartner | Delivery partner analysis |
| DimWarehouse | Warehouse analysis |
| DimLocation | Geographic analysis |
| DimEventType | Shipment event analysis |
| DimPaymentMethod | Payment method analysis |
| DimPaymentStatus | Payment status analysis |

These are proposed dimensions. Their final structure depends on business requirements, source data, and shared enterprise definitions.

## 14.4 Conceptual Model

```text
                         DimCustomer
                              |
                              |
DimDate --------------- FactShipment --------------- DimDeliveryPartner
                              |
                              |
                         DimShipment
                              |
                              |
                         DimWarehouse
                              |
                              |
                          DimLocation


                         DimCustomer
                              |
                              |
DimDate ------------- FactShipmentEvent ----------- DimEventType
                              |
                              |
                         DimShipment
                              |
                              |
                         DimLocation


                         DimCustomer
                              |
                              |
DimDate ---------------- FactPayment -------------- DimPaymentMethod
                              |
                              |
                         DimShipment
```

This is a simplified logical overview. It is not a complete physical schema or a final enterprise architecture.

## 14.5 Mapping Business Questions to Facts and Dimensions

| Business question | Fact | Useful dimensions |
|---|---|---|
| How many shipments were created monthly? | FactShipment | DimDate |
| Which customers create the most shipments? | FactShipment | DimCustomer |
| Which partner has the best delivery performance? | FactShipment | DimDeliveryPartner |
| Which warehouse processes the most shipments? | FactShipment or a suitable warehouse activity fact | DimWarehouse |
| How many status events occur each day? | FactShipmentEvent | DimDate, DimEventType |
| How many shipments were still open each day? | FactShipmentDailySnapshot | DimDate, DimShipment |
| What is the total payment amount by month? | FactPayment | DimDate, DimPaymentMethod |

## 14.6 Why Multiple Fact Tables?

Different business processes have different grains.

For example:

- FactShipment: one row per shipment.
- FactShipmentEvent: one row per shipment event.
- FactPayment: one row per payment transaction.

Combining these different grains into one table without a clear design can produce duplicated measures and incorrect aggregations.

**Core principle:** Design fact tables around business processes and clearly defined grains.

---

# 15. Fact Table Grain and Double Counting

This topic deserves special attention because it is a common data engineering problem.

Suppose:

Shipment SH1001 has:

- Three shipment events.
- Two payment transactions.

If we join the event records and payment records directly using Shipment_ID, we may produce six combinations.

| Shipment_ID | Event | Payment |
|---|---|---|
| SH1001 | Created | Payment 1 |
| SH1001 | Created | Payment 2 |
| SH1001 | Dispatched | Payment 1 |
| SH1001 | Dispatched | Payment 2 |
| SH1001 | Delivered | Payment 1 |
| SH1001 | Delivered | Payment 2 |

Now the shipment and payment values can be repeated.

If we sum the payment amount after this join, we may overstate the total.

This is a fan-out or row multiplication problem.

## 15.1 How to Prevent It

- Understand the grain of each fact.
- Avoid joining independent fact tables directly without a controlled analytical design.
- Aggregate each fact to the required reporting grain when appropriate.
- Use conformed dimensions to support cross-process analysis.
- Validate counts and totals before and after joins.
- Define the business meaning of every measure.

**Interview point:** When joining fact tables, matching keys alone do not guarantee that the join preserves the correct grain.

---

# 16. Data Warehouse Modelling Principles

A data warehouse is designed to support integrated, historical, analytical data use cases.

Important modelling principles include:

## 16.1 Business-Driven Design

Start with business questions and KPIs.

Do not build fact tables simply because a source table exists.

## 16.2 Consistent Grain

Every fact table should have a clearly documented grain.

## 16.3 Reusable Dimensions

Dimensions such as Customer and Date should be reusable across related business processes where their definitions are consistent.

## 16.4 Historical Tracking

Identify which attributes require historical preservation and choose appropriate SCD strategies.

## 16.5 Consistent Business Definitions

Define shared KPIs and dimensions consistently.

## 16.6 Traceability

The analytical model should support tracing data back to its source and business meaning.

## 16.7 Extensibility

The model should support reasonable business evolution without unnecessary complexity.

---

# 17. Common Analytical Modelling Mistakes

1. **Not defining grain.**  
   This leads to duplicate counts and incorrect measures.

2. **Mixing different grains.**  
   Shipment-level and event-level data should not be combined carelessly.

3. **Treating every numeric column as a measure.**  
   A numeric identifier is not necessarily a measure.

4. **Confusing facts with dimensions.**  
   Delivery duration is a measure; customer region is descriptive context.

5. **Using the wrong fact type.**  
   A transaction fact and a periodic snapshot solve different analytical needs.

6. **Choosing SCD Type 1 when historical values matter.**  
   Overwriting removes the previous value.

7. **Choosing SCD Type 2 for every attribute.**  
   Historical tracking should be based on business requirements.

8. **Ignoring late-arriving data.**  
   Historical reports may need correction when events arrive late.

9. **Double-counting after joins.**  
   Independent fact tables can multiply rows.

10. **Using inconsistent KPI definitions.**  
    Different reports may calculate different delivery success rates.

11. **Creating unnecessary dimensions.**  
    Model based on analytical requirements.

12. **Assuming star schema is always the best solution.**  
    The right structure depends on the workload and platform.

13. **Ignoring date roles.**  
    Created date and delivered date answer different questions.

14. **Not handling unknown dimension members.**  
    Missing or late-arriving dimension information needs a defined strategy.

15. **Ignoring units and currencies.**  
    Weight, duration, and cost must use consistent definitions for meaningful comparisons.

---

# 18. Data Engineer Responsibilities in Analytical Modelling

A data engineer should be able to:

- Understand analytical requirements.
- Identify business processes to model.
- Define fact table grain.
- Identify facts, measures, and dimensions.
- Understand additive and non-additive measures.
- Review star and snowflake designs.
- Identify appropriate fact table types.
- Support SCD implementation decisions.
- Handle surrogate keys.
- Understand conformed dimensions.
- Support late-arriving facts and dimensions.
- Prevent incorrect joins and double counting.
- Validate KPI calculations.
- Maintain historical accuracy.
- Document model changes.

In practice, data engineers collaborate with data architects, analytics engineers, BI developers, and business stakeholders.

---

# 19. Interview Preparation

## Q1. What is analytical data modelling?

Analytical data modelling organizes data into structures that support reporting, aggregation, historical analysis, and business decision-making.

## Q2. What is the difference between OLTP and OLAP?

OLTP supports day-to-day business transactions, while OLAP supports analytical queries and reporting over larger datasets.

## Q3. What is a fact table?

A fact table stores business events or measurements at a defined grain, usually with references to dimensions.

## Q4. What is a dimension table?

A dimension table stores descriptive information used to filter, group, and analyze facts.

## Q5. What is a measure?

A measure is a value that can be analyzed, such as shipment count, shipping cost, or delivery duration.

## Q6. What is grain?

Grain defines exactly what one row in a fact table represents.

For example, one row per shipment or one row per shipment event.

## Q7. What is a star schema?

A star schema has a central fact table connected directly to surrounding dimension tables.

## Q8. What is a snowflake schema?

A snowflake schema normalizes some dimension structures into additional related tables.

## Q9. What is the difference between transaction, periodic snapshot, and accumulating snapshot facts?

- Transaction: one row per event or transaction.
- Periodic snapshot: one row per entity per reporting period.
- Accumulating snapshot: one row per process instance, updated as milestones occur.

## Q10. What is SCD Type 1?

Type 1 overwrites the old dimension value with the new value and does not preserve that attribute's previous value in the dimension record.

## Q11. What is SCD Type 2?

Type 2 creates a new dimension version when tracked attributes change, preserving historical values.

## Q12. What is a conformed dimension?

A conformed dimension is a shared dimension with consistent meaning and structure across multiple fact tables or business processes.

## Q13. What is a role-playing dimension?

It is one dimension used in multiple roles. For example, DimDate may represent shipment creation date and delivery date.

## Q14. What is a degenerate dimension?

A degenerate dimension is a business identifier stored in the fact table without a separate dimension table, such as Shipment_ID.

## Q15. What is a junk dimension?

A junk dimension combines related low-cardinality flags and indicators into a single dimension.

## Q16. What is a late-arriving dimension?

A late-arriving dimension occurs when fact data arrives before the corresponding complete dimension information. An inferred dimension member may be created temporarily.

## Q17. Why should grain be defined before designing a fact table?

Because grain determines what each record represents, which dimensions apply, and which measures can be calculated correctly. Without it, duplicate counting and incorrect aggregation can occur.

## Q18. Why can joining two fact tables cause double counting?

If the fact tables have different grains, joining them can multiply rows. Measures may then be repeated and incorrectly summed.

## Q19. How would you model shipment delivery performance?

I would first define the business requirements and grain. A shipment-level fact could store one record per shipment with delivery-related measures and references to customer, date, partner, and location dimensions. A separate event-level fact could preserve shipment lifecycle details.

## Q20. How would you choose between SCD Type 1 and Type 2?

I would ask whether the business needs historical values. If only the latest value matters, Type 1 may be suitable. If reports must reflect the attribute value applicable at the time of the business event, Type 2 is generally more appropriate.

---

# 20. Practical Knowledge Checklist

Before moving to Category 10, confirm that you can explain:

- [ ] What analytical data modelling means.
- [ ] Operational vs analytical data models.
- [ ] OLTP vs OLAP.
- [ ] Fact vs dimension vs measure.
- [ ] Additive, semi-additive, and non-additive measures.
- [ ] Fact table grain.
- [ ] Transaction fact tables.
- [ ] Periodic snapshot fact tables.
- [ ] Accumulating snapshot fact tables.
- [ ] Dimension tables and hierarchies.
- [ ] Star schema.
- [ ] Snowflake schema.
- [ ] Star vs snowflake trade-offs.
- [ ] SCD Types 0, 1, 2, 3, 4, and 6.
- [ ] Role-playing dimensions.
- [ ] Conformed dimensions.
- [ ] Junk dimensions.
- [ ] Degenerate dimensions.
- [ ] Static and inferred dimensions.
- [ ] Surrogate keys in analytical models.
- [ ] Unknown dimension members.
- [ ] Date dimensions.
- [ ] KPI definitions and aggregation.
- [ ] Late-arriving facts and dimensions.
- [ ] Fact table double-counting problems.
- [ ] How to design LogiTrack's analytical model.

---

# 21. Category Summary

Analytical data modelling organizes data for business reporting and decision-making.

The most important concepts are:

| Concept | Remember |
|---|---|
| OLTP | Supports operational transactions |
| OLAP | Supports analytical processing |
| Fact | Business event or measurement |
| Dimension | Descriptive context |
| Measure | Numerical value to analyze |
| Grain | Meaning of one fact record |
| Transaction fact | One row per event or transaction |
| Periodic snapshot | One row per entity per period |
| Accumulating snapshot | One row per process instance |
| Star schema | Fact connected directly to dimensions |
| Snowflake schema | Normalized dimension structures |
| SCD Type 1 | Overwrite |
| SCD Type 2 | Preserve historical versions |
| Conformed dimension | Shared consistent dimension |
| Role-playing dimension | One dimension used in multiple roles |
| Junk dimension | Combines low-cardinality flags |
| Degenerate dimension | Identifier stored in the fact |
| Inferred dimension | Temporary or placeholder dimension member |

**LogiTrack takeaway:** A shipment-level fact, event-level fact, daily snapshot, and payment fact represent different business processes and grains. A reliable analytical model keeps these differences clear so that reports calculate shipment volume, delivery performance, warehouse efficiency, and payment totals correctly.

---

# 22. Next Category

**Category 10 – Data Architecture Fundamentals**

In the next category, we will move from data structures to the bigger picture of how an organization's data platform is organized.

Topics will include:

- What data architecture means.
- Data architecture vs data modelling.
- Operational systems and analytical platforms.
- Data warehouses, data lakes, and lakehouses.
- Centralized vs distributed architecture.
- Batch and streaming architecture.
- Medallion architecture.
- Source-to-target data flow.
- Data integration patterns.
- Enterprise data architecture.
- Data platform components.
- LogiTrack end-to-end data architecture.

The distinction to remember:

**Category 08:** How to structure business data.

**Category 09:** How to structure data for analytics.

**Category 10:** How the complete data platform and its components fit together.