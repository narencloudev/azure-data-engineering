# Category 06 – Data Profiling and Data Quality

## 1. Purpose of This Category

Data received from source systems is not automatically reliable.

A source database may contain missing values. A delivery partner API may send duplicate events. A CSV file may contain invalid dates. Different systems may represent the same shipment status differently.

Before using data for business reporting, a Data Engineer must understand its actual condition.

This process involves two closely related activities:

- **Data profiling:** Examining data to understand its structure, content, patterns and problems.
- **Data quality assessment:** Evaluating whether data is fit for its intended business use.

By the end of this category, you should be able to:

- Explain data profiling and its importance.
- Understand the major dimensions of data quality.
- Identify missing, duplicate, invalid and inconsistent data.
- Understand data distribution and statistical profiling.
- Perform conceptual source data assessment.
- Understand data validation and quality rules.
- Investigate data quality problems in LogiTrack.
- Understand how data quality affects downstream pipelines and analytics.
- Define data quality metrics and monitoring requirements.

---

# 2. What Is Data Profiling?

## 2.1 Definition

Data profiling is the process of examining a dataset to understand its structure, content, characteristics, patterns and potential quality issues.

It helps answer questions such as:

- How many records exist?
- Which columns are available?
- Which columns contain NULL values?
- Are there duplicate records?
- Are values within expected ranges?
- Are dates valid?
- Are identifiers unique?
- Are there unexpected patterns?
- Do the values match business expectations?

## 2.2 Simple Example

LogiTrack receives a shipment CSV file.

| Shipment_ID | Customer_ID | Weight | Status |
|---|---|---:|---|
| SHP1001 | CUST101 | 5.5 | Delivered |
| SHP1002 | CUST102 | 8.0 | In Transit |
| SHP1003 | NULL | 3.0 | Pending |
| SHP1004 | CUST104 | -2.0 | Delivered |
| SHP1002 | CUST102 | 8.0 | In Transit |

A Data Engineer examining this dataset may identify:

- One missing Customer_ID.
- One negative weight.
- One repeated shipment record.
- Different shipment statuses.
- A need to verify whether the repeated record is a duplicate or a legitimate repeated observation.

This investigation is data profiling.

## 2.3 Why Is Data Profiling Important?

Without profiling, a pipeline may successfully process incorrect data.

For example:

- Missing customer IDs can affect customer-level reporting.
- Duplicate shipment records can inflate shipment counts.
- Incorrect weights can distort operational metrics.
- Invalid dates can affect delivery duration calculations.
- Inconsistent statuses can produce inaccurate delay reports.

Data profiling helps identify these issues before they affect business outcomes.

---

# 3. Data Profiling vs Data Quality

These concepts are related, but they are not identical.

| Data profiling | Data quality |
|---|---|
| Examines the characteristics of data | Evaluates whether data is suitable for its purpose |
| Identifies patterns and anomalies | Measures and improves data reliability |
| Produces profiling statistics | Uses quality rules and metrics |
| Helps discover problems | Helps determine whether requirements are met |
| Example: 15% of Customer_ID values are missing | Example: Customer_ID must be present for every valid shipment |

**Remember:** Profiling helps us discover what is happening. Data quality assessment helps us decide whether it is acceptable.

---

# 4. Data Quality Dimensions

Data quality is not a single measurement. It consists of multiple dimensions.

## 4.1 Completeness

Completeness measures whether required data is present.

Example:

LogiTrack expects every shipment to have:

- Shipment_ID.
- Customer_ID.
- Shipment_Date.
- Shipment_Status.

If Customer_ID is missing, the record may be incomplete.

**Business impact:** Missing customer identifiers may prevent customer-level shipment analysis.

**Possible measurement:**

Completeness percentage:

`(Number of non-missing required values / Total expected values) × 100`

Suppose 950 out of 1,000 shipment records contain Customer_ID.

Completeness = 95%.

## 4.2 Accuracy

Accuracy measures whether data correctly represents the real-world fact.

Example:

The actual package weight is 5 kg, but the source system records 50 kg.

The value is present and may be within a technically permitted range, but it is inaccurate.

**Business impact:**

- Incorrect shipping charges.
- Incorrect capacity calculations.
- Incorrect operational reports.

Accuracy often requires comparison with a trusted reference, source document or real-world observation.

## 4.3 Consistency

Consistency measures whether data agrees across records, systems or representations.

Example:

The shipment status is:

- Operational database: Delivered.
- Delivery partner API: In Transit.

This disagreement requires investigation.

Possible explanations include:

- Different update times.
- Delayed synchronization.
- Incorrect source data.
- Different status definitions.

**Business impact:** Users may receive conflicting shipment information.

## 4.4 Validity

Validity measures whether values follow defined rules, formats, data types or business constraints.

Examples:

- Weight must be greater than zero.
- Shipment date must follow the accepted date format.
- Status must belong to an approved list.
- Customer_ID must follow the expected identifier pattern.

A value can be present but invalid.

Example: `Weight = -5`.

## 4.5 Uniqueness

Uniqueness measures whether values that should be unique are actually unique.

Example:

Shipment_ID is expected to identify one shipment.

If two unrelated shipment records use the same Shipment_ID, this may violate the uniqueness requirement.

However, repeated Shipment_ID values in a shipment event history may be legitimate because one shipment can have multiple events.

**Important:** Uniqueness must be assessed using the correct business key and record grain.

## 4.6 Timeliness

Timeliness measures whether data is available when it is needed.

Example:

A delivery partner updates a shipment at 10:00 AM, but LogiTrack receives the update at 4:00 PM.

If business users need near-real-time tracking, this delay may violate the timeliness requirement.

## 4.7 Integrity

Integrity measures whether data relationships and business rules are preserved.

Example:

Every Shipment.Customer_ID should reference a valid customer when the business relationship requires it.

A shipment referencing a nonexistent customer represents a referential integrity problem.

## 4.8 Reasonableness

Reasonableness checks whether values appear plausible in their business context.

Example:

- A shipment weight of 5 kg is plausible.
- A shipment weight of 500,000 kg may be suspicious for an ordinary parcel.

A reasonableness check does not automatically prove that a value is wrong. It identifies records that need investigation.

## 4.9 Quality Dimensions Summary

| Dimension | Main question | LogiTrack example |
|---|---|---|
| Completeness | Is required data present? | Customer_ID is missing |
| Accuracy | Is the value correct? | Incorrect package weight |
| Consistency | Does data agree? | Conflicting shipment statuses |
| Validity | Does it follow defined rules? | Negative package weight |
| Uniqueness | Are duplicate records present where uniqueness is expected? | Duplicate Shipment_ID |
| Timeliness | Is data available when required? | Delayed API update |
| Integrity | Are relationships valid? | Shipment references nonexistent customer |
| Reasonableness | Does the value make business sense? | Unusually high package weight |

---

# 5. Types of Data Quality Problems

## 5.1 Missing Values

A missing value occurs when an expected data element is not available.

Examples:

- Customer_ID is NULL.
- Delivery_Date is empty.
- Weight is missing.

Missing values can occur because:

- Users did not enter information.
- Source systems failed to capture it.
- API responses omitted optional fields.
- Data extraction was incomplete.
- Source-to-target mapping was incorrect.

### Important distinction: NULL, Empty String and Zero

| Value | Meaning |
|---|---|
| NULL | Value is unknown, missing or not available |
| Empty string | Text value containing no characters |
| 0 | A numeric value equal to zero |

These values are not interchangeable.

For example, a package weight of zero is different from an unknown package weight.

## 5.2 Duplicate Records

A duplicate occurs when a record or business event is represented more than once when only one representation is expected.

Example:

| Shipment_ID | Status | Event_Time |
|---|---|---|
| SHP1001 | Delivered | 2026-12-18 10:00 |
| SHP1001 | Delivered | 2026-12-18 10:00 |

These records appear identical.

However, consider:

| Shipment_ID | Status | Event_Time |
|---|---|---|
| SHP1001 | Dispatched | 2026-12-17 09:00 |
| SHP1001 | In Transit | 2026-12-17 14:00 |
| SHP1001 | Delivered | 2026-12-18 10:00 |

These are not duplicates. They represent different events in the shipment lifecycle.

**Key lesson:** Never remove duplicate-looking records without understanding the business grain and event history.

## 5.3 Invalid Data

Invalid data does not follow the expected format, type or business rule.

Examples:

- Negative weight.
- Invalid date.
- Unknown shipment status.
- Incorrect customer identifier format.

## 5.4 Inconsistent Data

Inconsistent data represents the same business concept differently.

Example:

| Source | Status |
|---|---|
| Operational DB | In Transit |
| Partner API | IN_TRANSIT |
| CSV file | Transit |

These values may represent the same business meaning but use different formats.

A mapping or standardization rule may be required.

## 5.5 Outliers

An outlier is an observation that differs significantly from the general pattern of a dataset.

Example:

Shipment weights:

`2.0, 2.5, 3.0, 3.2, 2.8, 2500.0`

The value 2500.0 is far from the other observations.

It may be:

- A data entry error.
- A unit conversion issue.
- A legitimate large shipment.

An outlier should be investigated, not automatically deleted.

## 5.6 Truncated or Corrupted Data

Examples:

- Customer name cut off.
- JSON payload incomplete.
- File ends unexpectedly.
- Encoding problems produce unreadable characters.

These problems may originate in source extraction, file transfer, serialization or ingestion.

## 5.7 Incorrect Data Type or Format

Examples:

- Date stored as inconsistent text.
- Weight stored as a string.
- Boolean values represented as Yes, Y, True and 1.
- Timestamp values using different time zones.

The Data Engineer must determine the correct interpretation before standardization.

---

# 6. Data Profiling Techniques

Profiling can be performed at different levels.

## 6.1 Structural Profiling

Structural profiling examines the structure of the dataset.

Questions:

- How many columns exist?
- What are their names?
- What are their data types?
- Are required columns present?
- Does the schema match expectations?

LogiTrack example:

The expected shipment dataset contains Shipment_ID, Customer_ID, Shipment_Date, Status and Weight.

The received file contains Shipment_ID, Customer_ID, Date, Status and Weight.

The column `Date` may need to be mapped to the expected Shipment_Date field after confirming its meaning.

## 6.2 Column Profiling

Column profiling examines individual columns.

Examples:

For Shipment_ID:

- NULL count.
- Distinct count.
- Duplicate count.
- Minimum and maximum length.
- Common formats.

For Weight:

- Minimum.
- Maximum.
- Average.
- Median.
- NULL count.
- Invalid values.

For Status:

- Distinct values.
- Frequency of each value.
- Unexpected values.

## 6.3 Row Profiling

Row profiling examines complete records.

Questions:

- Are required fields present together?
- Does the row satisfy business rules?
- Are combinations of values valid?
- Does the record represent a complete shipment?

Example:

A shipment has Status = Delivered but Delivery_Date is missing.

The row may violate a business rule requiring a delivery timestamp for completed deliveries.

## 6.4 Cross-Column Profiling

Cross-column profiling examines relationships between columns.

Examples:

- Delivery_Date should not be earlier than Shipment_Date.
- Delivered status should correspond to a completed delivery event.
- Package weight must be positive.
- Customer_ID must match the customer reference dataset.

These checks are particularly important because individual columns can appear valid while their combination is incorrect.

## 6.5 Cross-System Profiling

Cross-system profiling compares data from different sources.

Example:

| Shipment_ID | Operational DB status | Partner API status |
|---|---|---|
| SHP1001 | Delivered | Delivered |
| SHP1002 | In Transit | In Transit |
| SHP1003 | Delivered | In Transit |

The third shipment requires investigation.

Before deciding which value is correct, examine:

- Source update timestamps.
- Source authority.
- Event sequence.
- Synchronization delays.
- Status definitions.

---

# 7. Statistical Profiling

Statistical profiling helps summarize numeric and categorical data.

## 7.1 Count

The number of records in a dataset.

Example:

LogiTrack has 100,000 shipment records.

## 7.2 NULL Count

The number of missing values in a column.

Example:

Customer_ID has 500 NULL values.

## 7.3 Distinct Count

The number of different values in a column.

Example:

100,000 shipment records contain 85,000 distinct Customer_ID values.

## 7.4 Minimum and Maximum

The smallest and largest observed values.

Example:

Package weight:

- Minimum: 0.1 kg.
- Maximum: 500 kg.

## 7.5 Average

The arithmetic mean.

\[
\text{Average}=\frac{\text{Sum of values}}{\text{Number of values}}
\]

Example:

Weights = 2, 4, 6 kg.

Average = 4 kg.

## 7.6 Median

The middle value after sorting the observations.

Example:

Weights = 2, 4, 6, 8, 10.

Median = 6.

The median is less affected by extreme values than the mean.

## 7.7 Mode

The most frequently occurring value.

Example:

Shipment statuses:

Delivered, Delivered, In Transit, Delivered, Pending.

Mode = Delivered.

## 7.8 Frequency Distribution

Frequency distribution shows how often each value appears.

Example:

| Status | Count |
|---|---:|
| Delivered | 700 |
| In Transit | 200 |
| Pending | 80 |
| Delayed | 20 |

This helps identify unusual distributions and unexpected categories.

## 7.9 Percentiles

A percentile indicates the value below which a specified percentage of observations falls.

For example, the 95th percentile of delivery duration indicates the value at or below which approximately 95% of observations fall, using the selected percentile definition.

Percentiles help understand distribution and operational performance.

---

# 8. Data Quality Rules

## 8.1 What Is a Data Quality Rule?

A data quality rule is a condition that defines whether a record or dataset meets an expected requirement.

Rules should be based on business requirements, data contracts or agreed technical standards.

## 8.2 Examples of LogiTrack Rules

| Field | Rule | Purpose |
|---|---|---|
| Shipment_ID | Must not be NULL | Every shipment needs an identifier |
| Shipment_ID | Must be unique in the shipment master | Prevent duplicate shipment identities |
| Customer_ID | Must reference a valid customer | Preserve customer relationship |
| Weight | Must be greater than zero | Prevent invalid package weight |
| Status | Must belong to approved status values | Standardize shipment states |
| Shipment_Date | Must be a valid date | Ensure correct date interpretation |
| Delivery_Date | Must not precede Shipment_Date | Preserve chronological logic |
| Delivered status | Delivery timestamp must exist | Ensure completed delivery information is available |

A rule must be applied at the correct level. For example, Shipment_ID may repeat in a shipment event table, but it should be unique in a shipment master table.

## 8.3 Technical Rules vs Business Rules

**Technical rule:** Weight must be numeric.

**Business rule:** Package weight must be greater than zero and within the permitted shipping limit.

**Technical rule:** Delivery_Date must follow an accepted timestamp format.

**Business rule:** Delivery_Date cannot be earlier than Shipment_Date.

Technical rules validate representation. Business rules validate meaning and operational expectations.

---

# 9. Data Quality Measurement

## 9.1 Quality Metrics

A quality metric turns a quality requirement into a measurable value.

Examples:

- Completeness percentage.
- Duplicate percentage.
- Invalid record count.
- Valid record percentage.
- Source-to-target reconciliation difference.
- Data freshness delay.

## 9.2 Example: Completeness

Suppose LogiTrack receives 10,000 shipment records.

9,800 records contain Shipment_ID.

\[
\text{Completeness}=\frac{9800}{10000}\times100=98\%
\]

The completeness rate is 98%.

## 9.3 Example: Duplicate Percentage

Suppose 10,000 records are received and 200 records are identified as duplicates under the agreed business key.

\[
\text{Duplicate Percentage}=\frac{200}{10000}\times100=2\%
\]

The duplicate percentage is 2%.

The definition of a duplicate must be clear. A repeated Shipment_ID in an event history is not necessarily a duplicate.

## 9.4 Example: Valid Record Percentage

Suppose 10,000 records are evaluated and 9,600 satisfy all mandatory quality rules.

\[
\text{Valid Record Percentage}=\frac{9600}{10000}\times100=96\%
\]

The valid record percentage is 96%.

## 9.5 Example: Freshness Delay

The partner API reports that a shipment was updated at 10:00 AM. The data platform receives it at 10:05 AM.

\[
\text{Freshness Delay}=5\text{ minutes}
\]

The acceptable delay depends on the business requirement.

---

# 10. Data Quality Thresholds

A threshold defines the acceptable level of quality.

Example:

| Quality check | Threshold |
|---|---|
| Shipment_ID completeness | 100% |
| Customer_ID completeness | At least 99% |
| Invalid weight records | 0 accepted |
| Duplicate shipment master records | 0 accepted |
| Partner event freshness | Within 10 minutes |

These are illustrative LogiTrack requirements, not universal standards.

## 10.1 Why Are Thresholds Important?

Without thresholds, a Data Engineer may identify 100 invalid records but not know whether the pipeline should:

- Stop.
- Continue.
- Quarantine invalid records.
- Send an alert.
- Request source correction.

Thresholds help define operational decisions.

## 10.2 Hard Failure vs Warning

**Hard failure:** A critical quality rule is violated, so the pipeline should stop or prevent affected data from being published.

Example: The source file is missing the required Shipment_ID column.

**Warning:** A non-critical condition is detected, but processing may continue.

Example: A small number of optional customer contact fields are missing.

The decision should be based on business impact and agreed requirements.

---

# 11. Handling Data Quality Problems

Identifying a problem is not the same as correcting it.

A Data Engineer must decide how to handle each problem.

## 11.1 Reject

Reject a record when it cannot be safely processed.

Example:

Shipment_ID is missing and there is no reliable way to identify the shipment.

## 11.2 Quarantine

Quarantine means separating records that fail quality rules so they can be investigated without losing the original data.

Example:

A shipment has an invalid date.

The record is retained in a controlled exception area for investigation.

## 11.3 Correct

Correct a record only when there is a reliable source or an approved business rule.

Example:

A status value `IN_TRANSIT` is mapped to the standardized value `In Transit`.

This is a controlled standardization, not an arbitrary correction.

## 11.4 Standardize

Convert equivalent representations into a common format.

Examples:

- `delivered`, `DELIVERED`, `Delivered` → `Delivered`.
- Different accepted date formats → a standard date representation.
- `Hyderabad`, `HYD` → a standardized location identifier when the mapping is confirmed.

## 11.5 Deduplicate

Remove repeated records when the business rules establish that they are duplicate representations of the same record or event.

A deduplication strategy may use:

- Business key.
- Event identifier.
- Source system.
- Event timestamp.
- Ingestion timestamp.
- Source priority.

## 11.6 Enrich

Add missing contextual information from a trusted source.

Example:

A shipment contains Warehouse_ID but not Warehouse_Name.

A trusted warehouse reference dataset may supply the name.

Enrichment should preserve traceability to the source.

---

# 12. Data Quality and Business Impact

Data quality problems are not only technical issues. They can create real business consequences.

| Data quality issue | Technical consequence | Business impact |
|---|---|---|
| Missing Customer_ID | Join failures | Incomplete customer reporting |
| Duplicate shipments | Inflated counts | Incorrect shipment volume |
| Incorrect weight | Invalid calculations | Incorrect shipping charges |
| Conflicting status | Inconsistent reporting | Incorrect delivery communication |
| Invalid date | Failed date calculations | Incorrect delivery duration |
| Delayed partner data | Stale analytical data | Poor operational decisions |
| Invalid warehouse reference | Relationship failure | Incorrect warehouse performance |
| Incorrect delivery timestamp | Wrong duration | Misleading delivery SLA reports |

A Data Engineer must connect technical quality problems to business outcomes.

---

# 13. Data Profiling in the Data Engineering Lifecycle

Data profiling should not happen only once.

It can occur at different points.

## 13.1 Before Ingestion

Understand source structure and quality.

Questions:

- What columns exist?
- What are their types?
- Are required fields present?
- What is the expected record count?
- Are identifiers unique?

## 13.2 During Ingestion

Validate incoming data.

Examples:

- File structure.
- Required columns.
- Record counts.
- Data types.
- File completeness.

## 13.3 After Ingestion

Check whether the data was loaded correctly.

Examples:

- Source count vs ingested count.
- Missing records.
- Duplicate records.
- Schema changes.
- Failed records.

## 13.4 During Transformation

Validate transformation outputs.

Examples:

- Standardized status values.
- Correct date conversions.
- Valid customer references.
- Correct business calculations.

## 13.5 Before Publishing

Check whether the data is fit for downstream use.

Examples:

- Required fields are complete.
- Business rules pass.
- Aggregations reconcile.
- Data freshness meets requirements.

---

# 14. Data Reconciliation

## 14.1 What Is Reconciliation?

Data reconciliation compares data between two stages or systems to determine whether information has been transferred or transformed correctly.

Example:

LogiTrack's operational source contains 10,000 shipment records.

The ingestion process loads 9,950 records.

The difference is 50 records.

The Data Engineer must investigate why the records are missing.

## 14.2 Common Reconciliation Checks

| Check | Purpose |
|---|---|
| Record count | Compare source and target counts |
| Sum comparison | Compare numeric totals |
| Key comparison | Identify missing business identifiers |
| Duplicate comparison | Identify repeated records |
| Null comparison | Compare missing values |
| Hash comparison | Compare record content using a suitable hash strategy |
| Timestamp comparison | Check extraction and update timing |

## 14.3 Count Reconciliation Is Not Enough

Suppose the source has 1,000 records and the target also has 1,000 records.

This does not prove that the target is correct.

The target may contain:

- 10 missing source records.
- 10 duplicate records.

The counts would still match.

Therefore, reconciliation should include record-level or key-level checks when required.

---

# 15. Data Quality Ownership

Data quality is a shared responsibility.

| Role | Responsibility |
|---|---|
| Business owner | Defines business expectations and acceptable quality |
| Source system owner | Maintains source application and capture processes |
| Data Engineer | Profiles, validates, monitors and processes data |
| Data Analyst | Investigates data suitability for analytical use |
| Data Governance team | Defines standards, ownership and policies |
| Data Steward | Supports definitions, quality rules and issue resolution |

A Data Engineer should not invent business definitions when they are unclear.

For example, if LogiTrack receives two different delivery statuses, the business owner or source system owner may need to clarify which system is authoritative.

---

# 16. Data Quality Documentation

A professional Data Engineer should document profiling findings and quality requirements.

A useful profiling report includes:

| Field | Description |
|---|---|
| Dataset name | Name of the dataset |
| Source system | Origin of the data |
| Column name | Field being assessed |
| Data type | Observed or expected type |
| Total records | Total number of records |
| NULL count | Missing values |
| Distinct count | Unique values |
| Duplicate count | Duplicate occurrences under a defined rule |
| Minimum / Maximum | Numeric or date boundaries |
| Validity findings | Records violating defined rules |
| Business rule | Expected behavior |
| Quality result | Pass, warning or fail |
| Recommended action | Reject, quarantine, correct or investigate |

A data quality issue log should also capture:

- Issue identifier.
- Dataset.
- Affected field.
- Description.
- Severity.
- Business impact.
- Root cause.
- Owner.
- Resolution status.

---

# 17. LogiTrack Practical Investigation Scenario

LogiTrack receives three datasets:

1. Shipment records from an operational SQL database.
2. Tracking events from a delivery partner REST API.
3. A daily CSV containing delivery confirmations.

The initial profiling reveals:

- Some shipment records have missing Customer_ID values.
- Some tracking events have repeated event identifiers.
- The partner API uses `IN_TRANSIT`, while the operational database uses `In Transit`.
- Some CSV delivery dates are invalid.
- The operational system says Delivered, while the partner API says In Transit for some shipments.
- Some delivery confirmation records arrive several hours late.

A Data Engineer should investigate each problem systematically.

| Problem | Investigation |
|---|---|
| Missing Customer_ID | Check source capture, business requirement and reference data |
| Repeated event IDs | Confirm event identity and delivery retry behavior |
| Different status values | Review status mapping and definitions |
| Invalid dates | Check date formats, source data and parsing assumptions |
| Conflicting statuses | Compare timestamps, event history and source authority |
| Late confirmations | Measure freshness and investigate delivery mechanism |

Do not immediately delete, overwrite or correct the records.

First understand the cause, business meaning and appropriate handling strategy.

---

# 18. Common Mistakes

1. Assuming that successful ingestion means data is good.
2. Confusing data profiling with data cleansing.
3. Treating every repeated identifier as a duplicate.
4. Treating NULL, empty string and zero as identical.
5. Assuming a value is accurate because it has the correct data type.
6. Deleting outliers without investigation.
7. Applying technical validation without understanding business rules.
8. Comparing record counts without comparing keys or content.
9. Ignoring source timestamps during cross-system comparisons.
10. Treating all quality issues as equally severe.
11. Correcting source data without an authoritative reference.
12. Failing to document quality rules and thresholds.
13. Assuming data quality is only the Data Engineer's responsibility.
14. Ignoring data freshness.
15. Failing to monitor quality after the initial assessment.

---

# 19. Interview Preparation

## Basic Questions

**1. What is data profiling?**

Data profiling is the process of examining data to understand its structure, content, patterns and potential quality issues.

**2. What is data quality?**

Data quality describes how well data meets the requirements for its intended business use.

**3. What are the main dimensions of data quality?**

Completeness, accuracy, consistency, validity, uniqueness and timeliness are common dimensions. Integrity and reasonableness are also important assessment areas.

**4. What is the difference between profiling and cleansing?**

Profiling identifies data characteristics and problems. Cleansing applies approved actions to correct or handle data problems.

**5. What is a duplicate record?**

A duplicate is a repeated representation of the same record or event when only one representation is expected under the defined business rules.

## Technical Questions

**6. What is NULL?**

NULL represents a missing, unknown or unavailable value. It is different from an empty string or zero.

**7. What is an outlier?**

An outlier is an observation that differs significantly from the general pattern of the dataset.

**8. What is a distinct count?**

It is the number of different values in a column.

**9. What is data reconciliation?**

It is the process of comparing data between systems or processing stages to verify that records and values have been transferred or transformed correctly.

**10. What is a data quality threshold?**

A threshold defines the acceptable level for a quality metric or rule.

## Scenario-Based Questions

**11. Your source contains 10,000 records, but the target contains 9,900. What would you investigate?**

I would compare source and target keys, examine failed records, check extraction filters, inspect transformation rules and review pipeline logs to identify the missing 100 records.

**12. Your shipment dataset contains duplicate Shipment_ID values. Would you delete them?**

Not immediately. I would first identify the dataset grain. A shipment master may require unique Shipment_ID values, but a shipment event table may legitimately contain multiple records for the same Shipment_ID.

**13. How would you handle missing Customer_ID values?**

I would determine whether Customer_ID is mandatory, investigate the source, check whether a trusted reference can resolve the missing value, and then apply an approved reject, quarantine or correction strategy.

**14. Two systems report different shipment statuses. How would you investigate?**

I would compare timestamps, event history, status definitions, source authority and synchronization behavior before deciding how to reconcile them.

**15. How would you prevent bad data from reaching reporting users?**

I would define quality rules and thresholds, validate incoming data, quarantine invalid records, reconcile processing results and publish only data that meets agreed requirements.

---

# 20. Category Completion Checklist

## Profiling Fundamentals

- [ ] Explain data profiling.
- [ ] Explain data profiling vs data quality.
- [ ] Explain structural profiling.
- [ ] Explain column profiling.
- [ ] Explain row profiling.
- [ ] Explain cross-column profiling.
- [ ] Explain cross-system profiling.

## Data Quality Dimensions

- [ ] Explain completeness.
- [ ] Explain accuracy.
- [ ] Explain consistency.
- [ ] Explain validity.
- [ ] Explain uniqueness.
- [ ] Explain timeliness.
- [ ] Explain integrity.
- [ ] Explain reasonableness.

## Quality Problems

- [ ] Identify missing values.
- [ ] Identify duplicate records.
- [ ] Identify invalid values.
- [ ] Identify inconsistent representations.
- [ ] Understand outliers.
- [ ] Understand corrupted and truncated data.
- [ ] Distinguish NULL, empty string and zero.

## Quality Measurement and Handling

- [ ] Understand count, NULL count and distinct count.
- [ ] Understand minimum, maximum, average, median and mode.
- [ ] Understand frequency distributions and percentiles.
- [ ] Define data quality rules.
- [ ] Calculate completeness and duplicate percentages.
- [ ] Define quality thresholds.
- [ ] Understand hard failures and warnings.
- [ ] Understand reject, quarantine, correct, standardize, deduplicate and enrich.
- [ ] Explain reconciliation.
- [ ] Explain data quality ownership.

## LogiTrack Application

- [ ] Investigate missing customer identifiers.
- [ ] Investigate duplicate tracking events.
- [ ] Standardize shipment statuses.
- [ ] Investigate invalid delivery dates.
- [ ] Compare data across multiple systems.
- [ ] Explain how quality problems affect business reporting.

---

# 21. Final Summary

Data profiling helps a Data Engineer understand the actual condition of source data before relying on it.

Data quality assessment determines whether that data meets business and technical expectations.

For LogiTrack, data quality is essential because shipment information comes from multiple systems. Missing identifiers, duplicate events, inconsistent statuses, invalid dates and delayed updates can all affect shipment tracking and business reporting.

**The key learning sequence is:**

Data Profiling → Quality Dimensions → Data Quality Problems → Profiling Techniques → Statistical Profiling → Quality Rules → Quality Metrics → Thresholds → Data Handling → Reconciliation → Ownership and Monitoring.

**Next category:** Category 07 – Data Requirements and Source-to-Target Mapping.

That category will explain how business requirements are translated into detailed data requirements, how source fields are mapped to target fields, how transformation rules are documented and how data movement requirements are defined before data modelling and solution design.