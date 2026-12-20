# Category 14 – Data Testing and Validation

## 1. Learning Objectives

By the end of this category, you should understand:

- What data testing and validation mean.
- Why data testing is essential in data engineering.
- The difference between testing, validation, and data quality.
- Different levels and types of data testing.
- Unit, integration, system, regression, and acceptance testing.
- Source-to-target reconciliation.
- Schema, data type, null, uniqueness, and referential integrity tests.
- Transformation and business rule testing.
- Incremental load and CDC testing.
- Batch and streaming pipeline testing.
- Negative, boundary, and edge-case testing.
- Test data management.
- Performance and reliability testing.
- Defect management and root cause analysis.
- How to build a testing strategy for LogiTrack.

---

## 2. What Is Data Testing?

Data testing is the process of checking whether data, transformations, pipelines, and data products behave as expected.

It verifies that:
- Data is loaded correctly.
- Records are not unexpectedly lost or duplicated.
- Column structures and data types are correct.
- Business rules are implemented correctly.
- Relationships between datasets are maintained.
- Incremental loads process the correct records.
- Reports produce accurate results.

### Simple example

Suppose LogiTrack has 10,000 shipment records in its source database.

The data engineer builds a pipeline to copy them into the Bronze layer.

A basic test checks:

- Did the pipeline complete?
- Were all expected records copied?
- Are the expected columns present?
- Were data types preserved?
- Were unexpected duplicates introduced?

A successful pipeline execution does not automatically mean the data is correct.

**Important:** Pipeline success is an execution result. Data correctness must be tested separately.

---

## 3. Testing vs Validation vs Data Quality

These concepts are related but have different meanings.

| Concept | Meaning | Example |
|---|---|---|
| Data Testing | Checking whether a component or process behaves as expected | Verify a transformation |
| Data Validation | Checking whether data meets defined requirements | Confirm delivery timestamps are valid |
| Data Quality | The overall condition of data against quality dimensions | Completeness, accuracy, consistency |
| Reconciliation | Comparing two representations of data | Compare source and target totals |

### LogiTrack example

- Testing: Verify the delivery-duration calculation.
- Validation: Confirm delivered shipments have valid delivery timestamps.
- Quality: Measure how many records have missing shipment IDs.
- Reconciliation: Compare source shipment counts with target shipment counts.

Testing is one of the ways data engineers maintain and demonstrate data quality.

---

## 4. Why Data Testing Is Important

Without proper testing, a pipeline can produce incorrect business results even when it completes successfully.

### Example

Suppose a transformation calculates delivery duration:

`Delivery_Duration = Actual_Delivery_Time - Shipment_Created_Time`

An incorrect implementation reverses the calculation:

`Delivery_Duration = Shipment_Created_Time - Actual_Delivery_Time`

The pipeline may still run successfully, but the business receives negative delivery durations.

Testing helps detect:
- Incorrect calculations.
- Missing records.
- Duplicate records.
- Unexpected data type changes.
- Incorrect joins.
- Wrong filters.
- Broken incremental logic.
- Changes that affect previously working outputs.

### Business impact

Incorrect LogiTrack data may cause:
- Misleading delivery performance reports.
- Incorrect operational decisions.
- Unnecessary customer escalations.
- Incorrect service-level agreement (SLA) measurements.
- Loss of confidence in the data platform.

---

## 5. Testing Levels

Testing can be performed at different levels, from individual transformation logic to the complete data solution.

### 5.1 Unit Testing

Unit testing checks a small individual component independently.

Examples:
- A function that standardizes delivery status.
- A function that calculates delivery duration.
- A function that validates shipment IDs.
- A transformation that derives a delivery category.

**LogiTrack example**

Input:

| Created_Time | Delivered_Time |
|---|---|
| 09:00 | 13:00 |

Expected result:

`Delivery_Duration_Hours = 4`

A unit test checks whether the calculation returns the expected result.

### 5.2 Integration Testing

Integration testing verifies that multiple components work together correctly.

Examples:
- Source database to Bronze ingestion.
- Bronze to Silver transformation.
- Silver to Gold transformation.
- API ingestion and database ingestion together.
- Pipeline orchestration and data processing.

**LogiTrack example**

Check whether:
1. Shipment records are read from SQL.
2. Delivery events are read from the API.
3. Both datasets are standardized.
4. The records are correctly joined.
5. The resulting Silver dataset contains expected delivery information.

### 5.3 System Testing

System testing checks the complete solution against its technical and functional requirements.

Example:

Verify the complete LogiTrack data flow:

```text
SQL Database + REST API + CSV
              |
              v
         Ingestion
              |
              v
           Bronze
              |
              v
           Silver
              |
              v
            Gold
              |
              v
       Business Reports
```

The test covers the overall solution, not just one transformation.

### 5.4 Regression Testing

Regression testing checks whether a change has broken existing functionality.

Example:

The engineering team changes the delivery-status mapping logic.

Previously:

- `DEL` → `Delivered`
- `TRANSIT` → `In Transit`

After the change, the team verifies that existing mappings still work and that historical reports have not been unintentionally affected.

### 5.5 User Acceptance Testing (UAT)

UAT verifies whether the solution satisfies business expectations.

Business users review the output and confirm whether it meets their requirements.

**LogiTrack example**

The Operations team checks:
- Total shipment count.
- Delivered shipment count.
- Failed delivery count.
- Average delivery duration.
- Regional delivery performance.

The business confirms whether the figures match agreed definitions and expectations.

### Testing-level comparison

| Testing Level | Focus |
|---|---|
| Unit | Individual functions or transformations |
| Integration | Interaction between components |
| System | Complete solution |
| Regression | Existing functionality after changes |
| UAT | Business acceptance |

---

## 6. Types of Data Testing

Testing levels describe the scope of testing. Data test types describe what is being checked.

### 6.1 Schema Testing

Schema testing verifies the structure of a dataset.

Check:
- Expected columns exist.
- Unexpected columns are handled.
- Column names are correct.
- Data types match expectations.
- Required columns are present.

Example expected schema:

| Column | Expected Type |
|---|---|
| Shipment_ID | String |
| Customer_ID | String |
| Shipment_Status | String |
| Shipment_Created_Time | Timestamp |
| Actual_Delivery_Time | Timestamp |

A source system might change `Shipment_ID` from a string to an integer. Schema testing should detect whether this change is acceptable.

### 6.2 Data Type Testing

Checks whether values are represented using the expected data types.

Examples:
- Shipment ID should be a string.
- Delivery duration should be numeric.
- Delivery timestamp should be a timestamp.
- Shipment count should be an integer.

Why is Shipment ID usually a string?

Because identifiers are labels, not quantities. Values such as `000123` should not lose leading zeros.

### 6.3 Null Testing

Checks whether required fields contain missing values.

Example rule:

`Shipment_ID` must not be null.

A nullable delivery timestamp may be acceptable for a shipment that has not yet been delivered.

Null rules must reflect business meaning rather than treating every null as invalid.

### 6.4 Uniqueness Testing

Checks whether a field or combination of fields is unique according to the data model.

Example:

`Shipment_ID` should identify one current shipment entity.

However, a shipment event history may legitimately contain multiple records for the same Shipment_ID.

Therefore, uniqueness must be defined at the correct entity and grain.

### 6.5 Referential Integrity Testing

Checks whether relationships between datasets are valid.

Example:

Every shipment's `Customer_ID` should reference a valid customer in the customer dataset, unless the business explicitly permits unmatched or historical references.

Conceptually:

```text
Shipment.Customer_ID
          |
          v
Customer.Customer_ID
```

An unmatched reference may indicate:
- Missing customer data.
- Incorrect source identifiers.
- Late-arriving records.
- Invalid relationships.

### 6.6 Range and Boundary Testing

Checks whether values fall within acceptable limits.

Examples:
- Shipment weight must be greater than zero.
- Delivery duration must not be negative.
- Shipment count cannot be negative.
- A delivery timestamp must satisfy the approved chronological rules.

Boundary tests check values at the edges of allowed ranges.

If shipment weight must be greater than zero, test:
- `-1`
- `0`
- A small positive value
- A typical value
- An unusually large value

The expected result should be defined by the business rule.

### 6.7 Format Testing

Checks whether data follows an expected format.

Examples:
- Email address format.
- Date format.
- Phone number representation.
- Shipment identifier pattern.
- Country or region codes.

A value can have a valid data type but an invalid business format.

### 6.8 Duplicate Testing

Checks whether unexpected duplicate records exist.

Example:

| Shipment_ID | Status |
|---|---|
| S101 | In Transit |
| S101 | In Transit |

This may be an accidental duplicate.

But:

| Shipment_ID | Status | Event_Time |
|---|---|---|
| S101 | In Transit | 09:00 |
| S101 | Delivered | 13:00 |

This may be legitimate status history.

A duplicate test must consider the intended grain and business key.

### 6.9 Business Rule Testing

Checks whether data satisfies business-defined conditions.

Examples:
- Delivered shipments must have an actual delivery timestamp.
- Cancelled shipments should not be counted as successful deliveries.
- Delivery duration must use the approved start and end events.
- A failed delivery should not be classified as delivered.

Business rules must be approved by the relevant business owner.

---

## 7. Source-to-Target Testing

Source-to-target testing verifies that data has moved from source systems into target datasets correctly.

### Example

Source table:

`Source_Shipments`

Target table:

`Bronze_Shipments`

Expected mapping:

| Source Column | Target Column |
|---|---|
| shipment_id | Shipment_ID |
| customer_id | Customer_ID |
| status | Shipment_Status |
| created_at | Shipment_Created_Time |

Tests should verify:
- Every expected field is mapped.
- Values are not unintentionally changed.
- Data types are correct.
- Records are not unexpectedly lost.
- Transformation rules are applied correctly.

### Direct mapping test

If a field is mapped without transformation, compare source and target values.

### Transformed mapping test

If the source status is `DEL`, and the target status is `Delivered`, test the approved mapping rule rather than expecting the raw values to be identical.

**Important:** Source and target do not always need identical values. They must satisfy the documented mapping and transformation rules.

---

## 8. Data Reconciliation Testing

Reconciliation compares data between two stages or systems to identify missing, extra, or inconsistent data.

### 8.1 Record Count Reconciliation

Compare source and target record counts.

Example:

| Location | Record Count |
|---|---:|
| Source | 10,000 |
| Bronze | 10,000 |

This is a useful initial check.

However, matching counts do not prove that the same records exist.

### 8.2 Key-Based Reconciliation

Compare business keys between source and target.

Example:
- Source contains S101, S102, S103.
- Target contains S101, S102, S104.

Both contain three records, but S103 is missing and S104 is unexpected.

Key-based reconciliation identifies the difference.

### 8.3 Aggregate Reconciliation

Compare important business totals.

Examples:
- Total shipment count.
- Total shipment weight.
- Total shipping charges.
- Total delivered shipments.
- Total failed shipments.

### 8.4 Hash-Based Reconciliation

A hash is a calculated value derived from data.

It can help compare records or groups of records efficiently.

If corresponding records produce different hashes, the records may differ.

Hash comparisons require consistent:
- Column selection.
- Column ordering.
- Null handling.
- Data normalization.
- Data serialization.

A hash match is useful evidence but should be designed carefully for the required assurance level.

### Reconciliation comparison

| Method | What It Detects | Limitation |
|---|---|---|
| Count comparison | Difference in total records | Cannot identify equal-count substitutions |
| Key comparison | Missing and unexpected keys | Does not prove all non-key values match |
| Aggregate comparison | Differences in totals and metrics | Different records may produce equal totals |
| Hash comparison | Potential record-content differences | Depends on consistent hash inputs and handling |

A strong reconciliation strategy often combines several methods.

---

## 9. Transformation Testing

Transformation testing checks whether data-processing logic produces the expected output.

### Example 1: Status Standardization

Source values:

| Source Status |
|---|
| DEL |
| TRANSIT |
| FAIL |

Expected Silver values:

| Silver Status |
|---|
| Delivered |
| In Transit |
| Delivery Failed |

Test each mapping, including unknown values.

### Example 2: Delivery Duration

Business rule:

`Delivery_Duration_Hours = Actual_Delivery_Time - Shipment_Created_Time`

Input:

- Created: 09:00
- Delivered: 13:00

Expected:

- Duration: 4 hours.

Test:
- Normal delivery.
- Delivery across midnight.
- Missing delivery time.
- Delivery timestamp earlier than creation time.
- Time zone differences, if relevant.

### Example 3: Filtering

Suppose the Gold table includes only completed shipments for a particular KPI.

Test whether:
- Delivered shipments are included.
- In-transit shipments are excluded.
- Cancelled shipments are excluded.
- Failed shipments are handled according to the KPI definition.

### Example 4: Join Testing

Suppose Silver Shipments is joined with Silver Customers.

Test:
- Expected join keys.
- Expected join type.
- Number of unmatched records.
- Unexpected row multiplication.
- Correct output grain.

A one-to-many join can increase row counts. That may be correct for event history, but incorrect if the target is supposed to contain one row per shipment.

---

## 10. Incremental Load Testing

Incremental loading processes only new or changed records rather than reprocessing the entire dataset.

Testing must verify that the incremental logic selects the correct records.

### Example

Suppose the previous watermark is:

`2026-12-18 00:00:00`

The current source contains:

| Shipment_ID | Last_Modified |
|---|---|
| S101 | 2026-12-17 18:00 |
| S102 | 2026-12-18 03:00 |
| S103 | 2026-12-18 08:00 |

If the incremental condition is:

`Last_Modified > Previous_Watermark`

Expected records:
- S102
- S103

S101 should not be selected.

### Incremental testing scenarios

1. New records are selected.
2. Updated records are selected.
3. Unchanged records are not unnecessarily reprocessed.
4. The watermark advances only after successful processing.
5. A failed run does not incorrectly advance the watermark.
6. Rerunning a batch does not create unintended duplicates.
7. Records at the watermark boundary are handled consistently.
8. Late-arriving records are considered.
9. Time zone and precision differences are handled.
10. Deletes are captured if the source and design require them.

### Important: Idempotency Testing

Idempotency means that repeating the same operation produces the same intended final state without introducing unintended side effects.

Example:

A batch processes shipment S101 twice.

The target should not contain two current shipment records merely because the batch was rerun.

Testing should verify the designed upsert, merge, or deduplication behavior.

---

## 11. Change Data Capture (CDC) Testing

CDC identifies inserts, updates, and deletes from a source system.

A CDC test verifies that each change is reflected correctly in the target.

Example:

| Change Type | Source Change | Expected Target Behaviour |
|---|---|---|
| Insert | New shipment S101 | Insert target record |
| Update | S101 status changes | Update current-state record or add history, depending on design |
| Delete | S101 is deleted | Apply approved delete handling |

Testing must confirm:
- Inserts are captured.
- Updates are captured.
- Deletes are handled correctly.
- Changes are processed in the correct order.
- Duplicate events are handled safely.
- Reprocessing does not corrupt target state.

**Important:** CDC does not automatically define whether a target should overwrite history or preserve it. That behavior comes from the data model and business requirements.

---

## 12. Batch and Streaming Testing

### Batch Testing

Batch pipelines process data in scheduled groups.

Example:

LogiTrack loads the previous day's shipment records every morning.

Test:
- Correct date range.
- Complete input files.
- Expected record counts.
- Successful transformation.
- Correct output partition.
- Safe reruns.
- Recovery after failure.

### Streaming Testing

Streaming pipelines process continuously arriving events or small increments.

Example:

A delivery partner sends shipment-status events as they occur.

Test:
- Event schema.
- Event ordering.
- Duplicate events.
- Late-arriving events.
- Event-time processing.
- Checkpoint recovery.
- Failure handling.
- Output correctness.

### Batch vs Streaming Testing

| Area | Batch | Streaming |
|---|---|---|
| Input | Bounded dataset | Continuously arriving events |
| Main concern | Complete processing of a batch | Correct continuous event processing |
| Timing | Scheduled | Continuous or near-real-time |
| Important tests | Completeness, rerun, reconciliation | Ordering, duplicates, lateness, recovery |
| Recovery | Rerun or restart batch | Restart from checkpoint or approved recovery point |

---

## 13. Negative Testing

Negative testing checks how a system behaves when it receives invalid, incomplete, or unexpected input.

Examples:
- Missing Shipment_ID.
- Invalid timestamp.
- Unknown shipment status.
- Corrupted CSV file.
- Unexpected JSON structure.
- Invalid numeric value.
- Missing source file.
- API returns an error.
- Duplicate event.
- Empty dataset.

The expected behavior should be defined.

Possible outcomes:
- Reject the record.
- Send it to quarantine.
- Apply an approved correction.
- Raise a warning.
- Fail the pipeline.
- Continue processing valid records.

A negative test should verify both the detected error and the resulting system behavior.

---

## 14. Boundary and Edge-Case Testing

Edge cases are unusual conditions that may expose hidden defects.

Examples for LogiTrack:

### Timestamp cases
- Delivery happens across midnight.
- Delivery time equals shipment creation time.
- Delivery timestamp is earlier than creation time.
- Timestamp is missing.
- Timestamp uses a different time zone.

### Identifier cases
- Leading zeros.
- Very long identifiers.
- Empty identifiers.
- Duplicate identifiers.
- Unexpected characters.

### File cases
- Empty file.
- Header-only file.
- Extra columns.
- Missing columns.
- Incorrect delimiter.
- Corrupted file.
- Unexpected encoding.

### Business cases
- Shipment cancelled after dispatch.
- Delivery attempt failed multiple times.
- Shipment status arrives out of order.
- Customer record arrives after shipment record.
- Shipment has no delivery event.

Testing these cases improves reliability beyond normal happy-path scenarios.

---

## 15. Test Data Management

Test data is the data used to verify a solution.

Good test data should represent normal, unusual, invalid, and boundary conditions.

### Types of test data

| Type | Purpose |
|---|---|
| Positive test data | Valid expected input |
| Negative test data | Invalid input |
| Boundary test data | Values at acceptable limits |
| Synthetic test data | Artificially generated data |
| Masked test data | Protected data derived from real data |
| Historical test data | Data used to verify historical behavior |

### LogiTrack test dataset

| Shipment_ID | Status | Created_Time | Delivered_Time | Expected Result |
|---|---|---|---|---|
| S101 | Delivered | 09:00 | 13:00 | Valid, 4 hours |
| S102 | In Transit | 10:00 | NULL | Valid if delivery time is optional |
| S103 | Delivered | 11:00 | NULL | Invalid under the delivered-timestamp rule |
| S104 | Delivered | 15:00 | 14:00 | Invalid if delivery cannot precede creation |
| NULL | In Transit | 08:00 | NULL | Invalid if Shipment_ID is mandatory |

Use synthetic or appropriately protected data whenever production personal information is unnecessary.

---

## 16. Performance and Reliability Testing

Data testing also includes verifying whether a solution can process data within expected operational limits.

### Performance Testing

Checks how efficiently the solution processes data.

Examples:
- Pipeline duration.
- Query execution time.
- Data throughput.
- Memory usage.
- Resource utilization.

### Load Testing

Checks system behavior under an expected workload.

Example:

Can LogiTrack process its normal daily shipment volume within the scheduled processing window?

### Stress Testing

Checks system behavior under unusually high or extreme workloads.

Example:

Can the platform handle a sudden increase in shipment events during a peak season?

### Recovery Testing

Checks whether the system can recover after failure.

Example:
- A pipeline fails halfway through processing.
- The system restarts.
- The data is reprocessed safely.
- No unintended duplicate records are created.
- The final target state is correct.

### Reliability Testing

Checks whether the solution behaves consistently over time.

Examples:
- Repeated successful runs.
- Stable output quality.
- Recovery from temporary source failures.
- Consistent handling of late-arriving data.

---

## 17. Testing Across Bronze, Silver, and Gold

Testing should be designed for each medallion layer.

### Bronze Layer Testing

Focus:
- Source file or table availability.
- Schema and format.
- Ingestion completeness.
- Source metadata.
- Duplicate ingestion.
- Raw record preservation.
- Ingestion timestamp.
- Error handling.

Example:

Verify that all expected source shipment records were ingested and that source values were preserved according to the Bronze design.

### Silver Layer Testing

Focus:
- Data type standardization.
- Null handling.
- Deduplication.
- Status standardization.
- Referential integrity.
- Business validation.
- Transformation correctness.

Example:

Verify that source statuses are standardized and invalid shipment records are handled according to approved rules.

### Gold Layer Testing

Focus:
- Business metrics.
- Aggregations.
- Join correctness.
- KPI definitions.
- Reporting grain.
- Reconciliation.
- Historical accuracy.

Example:

Verify that the delivered shipment count matches the approved business definition and that the average delivery duration is calculated correctly.

### Layer comparison

| Layer | Main Testing Focus |
|---|---|
| Bronze | Ingestion and source preservation |
| Silver | Cleansing and transformation correctness |
| Gold | Business logic and analytical correctness |

---

## 18. Defect Management

A defect is a problem discovered during testing.

A good defect record should include:

- Defect ID.
- Title.
- Description.
- Affected pipeline or dataset.
- Environment.
- Steps to reproduce.
- Expected result.
- Actual result.
- Sample record or evidence.
- Severity.
- Priority.
- Assigned owner.
- Current status.

### Severity vs Priority

Severity describes the impact of the defect.

Priority describes how urgently it should be addressed.

Example:

A missing customer name in an optional descriptive field may have low severity.

An incorrect delivery KPI affecting an executive report may have high severity.

A defect can be high severity and high priority, but severity and priority are not the same thing.

### Common defect lifecycle

```text
Defect Identified
       |
       v
Defect Logged
       |
       v
Assigned to Owner
       |
       v
Root Cause Analysis
       |
       v
Fix Implemented
       |
       v
Retesting
       |
       v
Regression Testing
       |
       v
Defect Closed
```

---

## 19. Root Cause Analysis

Root cause analysis identifies the underlying reason a defect occurred rather than only correcting its visible symptom.

### LogiTrack scenario

The Gold delivery report shows fewer delivered shipments than expected.

Possible investigation:

1. Check the Gold aggregation logic.
2. Check the Silver delivered-status mapping.
3. Check whether delivery events were joined correctly.
4. Check Bronze ingestion counts.
5. Check API response completeness.
6. Check whether late-arriving events were processed.
7. Check whether an incremental watermark excluded records.

Possible root cause:

The delivery partner API changed `DELIVERED` to `DEL`, but the transformation mapping was not updated.

The correct fix is to address the mapping and add a test for the new source value, not simply adjust the Gold count.

---

## 20. Test Automation

Test automation means executing defined tests through code or testing tools rather than relying entirely on manual checks.

Examples:
- Automated schema validation.
- Automated null checks.
- Automated uniqueness checks.
- Automated reconciliation.
- Automated business-rule checks.
- Automated regression suites.
- Automated pipeline test execution.

### Why automate?

- Repeatability.
- Faster feedback.
- Consistency.
- Early defect detection.
- Easier regression testing.
- Reduced manual effort.

### LogiTrack example

Every time the Silver transformation changes, an automated test suite checks:
- Required columns.
- Expected data types.
- Unique shipment grain.
- Valid status values.
- Delivered timestamp rules.
- Delivery-duration calculations.

Tests should produce clear results and useful failure messages.

Automation does not eliminate the need for business review or UAT.

---

## 21. Test Strategy and Test Plan

A test strategy defines the overall approach to testing.

A test plan describes the specific tests, scope, resources, schedule, and responsibilities for a particular release or project.

### Example test strategy for LogiTrack

**Scope**
- Shipment ingestion.
- Delivery event ingestion.
- Silver transformations.
- Gold performance calculations.

**Test levels**
- Unit.
- Integration.
- System.
- Regression.
- UAT.

**Test categories**
- Schema.
- Completeness.
- Uniqueness.
- Referential integrity.
- Transformation.
- Reconciliation.
- Incremental processing.
- Performance.
- Recovery.

**Entry criteria**
- Requirements approved.
- Test environment available.
- Test data prepared.
- Expected outputs documented.

**Exit criteria**
- Critical defects resolved.
- Required tests passed.
- Reconciliation completed.
- Business acceptance obtained where required.
- Test evidence recorded.

---

## 22. Practical End-to-End Testing Scenario – LogiTrack

Assume LogiTrack has three sources:

1. Shipment SQL database.
2. Delivery partner REST API.
3. Daily CSV file.

The pipeline creates Bronze, Silver, and Gold datasets.

### Step 1: Source testing

Check:
- Database availability.
- API response.
- CSV file availability.
- Source schema.
- Required fields.
- Source record counts.

### Step 2: Bronze testing

Check:
- All expected inputs were ingested.
- Raw records were preserved.
- File metadata was captured.
- Duplicate ingestion was prevented or handled.
- Failed records were traceable.

### Step 3: Silver testing

Check:
- Column names and data types.
- Status standardization.
- Required fields.
- Duplicate rules.
- Timestamp validity.
- Customer references.
- Delivery event ordering.

### Step 4: Gold testing

Check:
- Correct shipment grain.
- Correct KPI definitions.
- Correct joins and aggregations.
- Accurate delivery duration.
- Expected business totals.

### Step 5: Reconciliation

Compare:
- Source versus Bronze.
- Bronze versus Silver, accounting for documented rejects and transformations.
- Silver versus Gold, accounting for aggregation and filtering.
- Gold metrics versus approved business calculations.

### Step 6: Incremental testing

Check:
- New shipments.
- Updated shipment statuses.
- Late-arriving delivery events.
- Repeated batch execution.
- Failed-run recovery.
- Watermark behavior.

### Step 7: Regression testing

Run existing tests after any code or configuration changes.

### Step 8: UAT

Ask Operations to validate the delivery-performance results against agreed business expectations.

### Expected outcome

The team has evidence that the data solution is technically correct, operationally reliable, and suitable for its intended business use.

---

## 23. Common Data Testing Mistakes

1. Assuming a successful pipeline means correct data.
2. Checking only record counts.
3. Testing only happy-path records.
4. Ignoring null and duplicate rules.
5. Applying uniqueness checks at the wrong data grain.
6. Ignoring join multiplication.
7. Failing to test late-arriving records.
8. Advancing watermarks before successful processing.
9. Ignoring rerun and idempotency behavior.
10. Comparing source and target values without considering approved transformations.
11. Testing Silver but ignoring Gold business metrics.
12. Skipping regression testing after changes.
13. Using production personal data unnecessarily in test environments.
14. Failing to document expected results.
15. Closing defects without retesting.
16. Automating tests without clear failure messages.
17. Treating data quality thresholds as universal instead of business-defined.
18. Failing to involve business users in UAT.

---

## 24. Data Engineer Responsibilities – Testing Checklist

A data engineer should be able to:

- Understand business and technical requirements.
- Identify testable conditions.
- Define expected results.
- Test individual transformations.
- Validate source-to-target mappings.
- Verify schema and data types.
- Check nulls, duplicates, and relationships.
- Test business rules.
- Reconcile source and target data.
- Test incremental and CDC processing.
- Verify idempotency and rerun safety.
- Test batch and streaming behavior.
- Test negative and boundary cases.
- Validate Bronze, Silver, and Gold outputs.
- Automate repeatable checks.
- Investigate defects.
- Perform regression testing.
- Support UAT.
- Maintain test evidence.

---

## 25. Interview Questions and Answers

### Q1. What is data testing?

Data testing verifies whether datasets, transformations, and pipelines meet expected technical and business requirements.

### Q2. What is the difference between unit and integration testing?

Unit testing checks an individual component independently. Integration testing checks whether multiple components work together correctly.

### Q3. What is regression testing?

Regression testing verifies that existing functionality still works after a code, configuration, or platform change.

### Q4. What is UAT?

User Acceptance Testing is performed by business users or designated representatives to confirm that the solution meets agreed business expectations.

### Q5. Why is record count reconciliation insufficient?

Two datasets can have identical counts but contain different records. Key-based, value-based, and aggregate comparisons provide stronger evidence.

### Q6. How do you validate a source-to-target mapping?

I verify the expected columns, data types, field mappings, transformation rules, record completeness, and sample values. I also check documented exceptions and reconcile the output against the source.

### Q7. How do you test incremental loads?

I test new and updated records, watermark boundaries, late-arriving records, failed-run behavior, reruns, duplicate prevention, and watermark advancement after successful processing.

### Q8. What is idempotency?

Idempotency means that repeating an operation produces the same intended final state without creating unintended side effects.

### Q9. How do you test a join?

I validate join keys, join type, expected output grain, unmatched records, null keys, and unexpected row multiplication.

### Q10. How do you test a Gold layer?

I validate business definitions, aggregation logic, joins, measures, dimensions, grain, and reconciliation against trusted source or independently calculated business results.

### Q11. What is negative testing?

Negative testing verifies how a system behaves when it receives invalid, missing, unexpected, or corrupted inputs.

### Q12. How would you investigate a successful pipeline that produces incorrect data?

I would trace the output through Gold, Silver, and Bronze, then inspect the source data, mappings, filters, joins, transformation logic, and incremental processing. I would identify the root cause, correct it, add a regression test, and reconcile the corrected output.

---

## 26. Category Completion Checklist

- [ ] Understand testing, validation, quality, and reconciliation.
- [ ] Explain why data testing matters.
- [ ] Understand unit, integration, system, regression, and UAT.
- [ ] Perform schema and data type validation.
- [ ] Validate nulls, uniqueness, and referential integrity.
- [ ] Test ranges, formats, and business rules.
- [ ] Understand source-to-target testing.
- [ ] Perform count, key, aggregate, and hash reconciliation.
- [ ] Test transformations, filters, and joins.
- [ ] Test incremental loads and CDC.
- [ ] Understand idempotency.
- [ ] Test batch and streaming pipelines.
- [ ] Perform negative, boundary, and edge-case testing.
- [ ] Understand test data management.
- [ ] Perform performance and recovery testing.
- [ ] Test Bronze, Silver, and Gold separately.
- [ ] Understand defect management and root cause analysis.
- [ ] Understand test automation and test planning.
- [ ] Explain the end-to-end LogiTrack testing approach.

---

## 27. Final Summary

Data testing provides evidence that a data solution works as expected.

The most important principles are:

1. A successful pipeline does not guarantee correct data.
2. Test individual transformations and complete workflows.
3. Validate schemas, data types, nulls, uniqueness, and relationships.
4. Test business rules, joins, filters, and calculations.
5. Reconcile data across source and target systems.
6. Test incremental loads, CDC, reruns, and late-arriving data.
7. Include negative, boundary, and edge cases.
8. Validate each medallion layer according to its purpose.
9. Automate repeatable tests.
10. Investigate root causes and preserve test evidence.

**Key Data Engineering principle:** Never assume that data is correct because a pipeline completed successfully. Verify the data against documented technical and business expectations.

---

## 28. Knowledge Checkpoint – LogiTrack

LogiTrack's daily pipeline completed successfully. The source contains 10,000 shipment records, and the Bronze layer also contains 10,000 records.

However, the Operations team reports that the Gold dashboard shows fewer delivered shipments than expected.

**Question:** How would you investigate this issue systematically?

Consider:
- Why matching record counts are not enough.
- Source-to-target reconciliation.
- Status transformation rules.
- Join logic and output grain.
- Incremental loading and late-arriving events.
- Gold aggregation logic.
- Root cause analysis and regression testing.

Explain your investigation step by step before moving to the next category.