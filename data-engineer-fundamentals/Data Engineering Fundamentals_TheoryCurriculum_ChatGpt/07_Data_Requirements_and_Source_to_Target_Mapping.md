# Category 07 – Data Requirements and Source-to-Target Mapping

## 1. Purpose of This Category

A business requirement explains what the organization wants to achieve.

A data requirement explains what data is needed to achieve it.

A source-to-target mapping explains how data from source systems will be moved, interpreted, transformed and represented in the target system.

In the LogiTrack case study, the business wants to measure delivery performance, identify delayed shipments and monitor delivery partner performance.

To achieve this, a Data Engineer must determine:

- Which business questions must be answered?
- What data is required?
- Which source systems contain that data?
- Which source fields are needed?
- What does each field mean?
- Where should each field be stored?
- Does the data require transformation?
- What business rules must be applied?
- How will source and target data be validated?
- How can requirements be traced to the final solution?

By the end of this category, you should be able to:

- Differentiate business requirements and data requirements.
- Identify required data elements.
- Understand source-to-target mapping.
- Understand field-level and dataset-level mapping.
- Define transformation rules.
- Understand data lineage and traceability.
- Document data requirements professionally.
- Understand mapping dependencies and assumptions.
- Prepare mapping specifications for solution design.

---

# 2. Business Requirements vs Data Requirements

## 2.1 What Is a Business Requirement?

A business requirement describes a business need, objective or expected outcome.

LogiTrack example:

"The management team wants to monitor delivery performance across all regions."

This describes what the business wants.

## 2.2 What Is a Data Requirement?

A data requirement identifies the information needed to support the business requirement.

For the delivery performance requirement, LogiTrack may need:

- Shipment_ID.
- Shipment_Date.
- Expected_Delivery_Date.
- Actual_Delivery_Date.
- Origin_Location.
- Destination_Location.
- Delivery_Partner_ID.
- Shipment_Status.

These fields provide the information required to measure delivery performance.

## 2.3 Comparison

| Business requirement | Data requirement |
|---|---|
| Describes what the business needs | Describes what data is needed |
| Focuses on business outcomes | Focuses on data elements and characteristics |
| Example: Monitor delivery delays | Example: Expected and actual delivery timestamps |
| Usually defined with business stakeholders | Derived through business analysis and data discovery |

**Remember:** A business requirement tells us what problem to solve. A data requirement tells us what information is needed to solve it.

---

# 3. What Is a Data Requirement?

A data requirement defines the data needed by a business process, application, report or analytical solution.

It can describe:

- Data elements.
- Data types.
- Data formats.
- Data sources.
- Required fields.
- Data relationships.
- Historical requirements.
- Data volume.
- Data frequency.
- Data quality expectations.
- Security and access requirements.
- Retention requirements.

## 3.1 Example: Delivery Performance

Business objective:

Measure the percentage of shipments delivered on time.

Required data:

| Data element | Purpose |
|---|---|
| Shipment_ID | Identify each shipment |
| Shipment_Date | Understand when the shipment was created |
| Expected_Delivery_Date | Establish the delivery commitment |
| Actual_Delivery_Date | Establish actual delivery time |
| Shipment_Status | Identify completion state |
| Region | Analyze regional performance |

The business metric can be defined as:

\[
\text{On-Time Delivery Rate}=
\frac{\text{On-Time Delivered Shipments}}
{\text{Total Eligible Delivered Shipments}}\times100
\]

The business must define exactly what qualifies as on time and which shipments belong in the denominator.

This is why data requirements must include business definitions, not just column names.

---

# 4. Types of Data Requirements

## 4.1 Functional Data Requirements

These describe what data the solution must capture, process or provide.

Examples:

- The solution must capture shipment information.
- The solution must combine shipment and delivery event data.
- The solution must calculate delivery duration.
- The solution must provide delivery performance by region.

## 4.2 Non-Functional Data Requirements

These describe how the data solution must operate.

Examples:

- Data must be available within 15 minutes.
- The solution must support 10 million shipment records.
- Sensitive customer information must be protected.
- Data must be retained for the agreed retention period.
- Processing must meet an agreed recovery objective.

These requirements influence architecture and technology selection.

## 4.3 Historical Data Requirements

These describe how much historical information is needed.

Examples:

- Current shipment information only.
- Previous 12 months of shipment data.
- Five years of delivery history.
- Complete historical status events.

Historical requirements affect ingestion strategy, storage capacity and data modelling.

## 4.4 Data Frequency Requirements

These define how often data must be received or refreshed.

Examples:

- Every 5 minutes.
- Every 15 minutes.
- Hourly.
- Daily.
- Weekly.
- On demand.

## 4.5 Data Quality Requirements

These specify acceptable quality conditions.

Examples:

- Shipment_ID must not be missing.
- Shipment master records must be unique by Shipment_ID.
- Delivery timestamps must follow valid rules.
- Customer references must be valid.

## 4.6 Data Security Requirements

These describe how data must be protected.

Examples:

- Restrict access to customer contact information.
- Encrypt sensitive data where required.
- Maintain access logs.
- Apply role-based permissions.
- Follow applicable privacy and retention policies.

---

# 5. Identifying Required Data

A Data Engineer should not start mapping fields without understanding the business requirement.

A systematic process is useful.

## Step 1: Understand the Business Objective

Example:

LogiTrack wants to measure on-time delivery performance.

## Step 2: Identify the Business Questions

- How many shipments were delivered?
- How many were delivered late?
- Which regions have the highest delay rate?
- Which delivery partners have the best performance?
- How long does delivery normally take?

## Step 3: Identify Required Business Entities

- Shipment.
- Customer.
- Delivery Partner.
- Location.
- Shipment Event.

## Step 4: Identify Required Attributes

For Shipment:

- Shipment_ID.
- Shipment_Date.
- Expected_Delivery_Date.
- Origin_Location_ID.
- Destination_Location_ID.
- Customer_ID.

For Delivery Event:

- Event_ID.
- Shipment_ID.
- Event_Type.
- Event_Timestamp.
- Delivery_Partner_ID.

## Step 5: Identify Data Sources

- Operational SQL database.
- Delivery partner REST API.
- Warehouse CSV file.
- Location reference dataset.

## Step 6: Validate Availability

Check whether the source systems actually contain the required fields and whether the information is accessible.

## Step 7: Document Gaps

If Expected_Delivery_Date is not available in any identified source, document the gap.

Do not silently invent a replacement field or assume that it can be calculated.

---

# 6. What Is Source-to-Target Mapping?

## 6.1 Definition

Source-to-target mapping is the process of documenting how data from one or more source systems corresponds to fields and structures in a target system.

It identifies:

- Source system.
- Source dataset.
- Source field.
- Target dataset.
- Target field.
- Data type.
- Transformation logic.
- Business rules.
- Default handling.
- Null handling.
- Validation rules.

It provides a blueprint for how data should move and change between systems.

## 6.2 Simple Example

Source database:

| ShipmentNo | CustomerCode | ShipmentStatus |
|---|---|---|
| SHP1001 | CUST101 | IN_TRANSIT |

Target analytical dataset:

| Shipment_ID | Customer_ID | Status |
|---|---|---|
| SHP1001 | CUST101 | In Transit |

Mapping:

| Source field | Target field | Transformation |
|---|---|---|
| ShipmentNo | Shipment_ID | Direct mapping |
| CustomerCode | Customer_ID | Direct mapping |
| ShipmentStatus | Status | Standardize status value |

The source field names differ from the target field names, and the status value requires standardization.

---

# 7. Source-to-Target Mapping Components

A professional mapping specification should contain enough information for implementation, testing and maintenance.

## 7.1 Source System

Identifies where the data originates.

Examples:

- LogiTrack operational SQL database.
- Delivery partner API.
- Daily delivery confirmation CSV.

## 7.2 Source Dataset

Identifies the source table, API resource or file.

Examples:

- `Shipment`
- `DeliveryEvent`
- `/tracking/events`
- `delivery_confirmations.csv`

## 7.3 Source Field

Identifies the field in the source.

Examples:

- `ShipmentNo`
- `CustomerCode`
- `EventTime`

## 7.4 Target Dataset

Identifies the destination dataset.

Examples:

- Shipment.
- ShipmentEvent.
- DeliveryPerformance.

## 7.5 Target Field

Identifies the destination field.

Examples:

- `Shipment_ID`
- `Customer_ID`
- `Event_Timestamp`

## 7.6 Data Type

Defines the expected target representation.

Examples:

- String.
- Integer.
- Decimal.
- Date.
- Timestamp.
- Boolean.

## 7.7 Transformation Rule

Explains how the source value must be processed.

Examples:

- Direct mapping.
- Rename.
- Type conversion.
- Standardization.
- Derived calculation.
- Lookup.
- Aggregation.
- Deduplication.

## 7.8 Null Handling

Defines what happens when the source value is missing.

Possible rules:

- Preserve NULL.
- Reject the record.
- Quarantine the record.
- Use an approved default.
- Enrich from a trusted reference.

A default must not be introduced without business approval.

## 7.9 Validation Rule

Defines how the mapped target field should be checked.

Example:

Shipment_ID must not be NULL.

## 7.10 Business Definition

Explains what the target field means.

Example:

`Actual_Delivery_Timestamp` represents the timestamp at which the shipment was confirmed as delivered according to the agreed authoritative delivery event.

This is important because similar field names may have different meanings across source systems.

---

# 8. Types of Source-to-Target Mapping

## 8.1 One-to-One Mapping

One source field maps to one target field.

Example:

`ShipmentNo` → `Shipment_ID`

This is generally straightforward.

## 8.2 One-to-Many Mapping

One source field contributes to multiple target fields.

Example:

A source field `CustomerFullName` may be separated into:

- Customer_First_Name.
- Customer_Last_Name.

This is possible only if the source format and business rules support reliable separation.

## 8.3 Many-to-One Mapping

Multiple source fields contribute to one target field.

Example:

- `FirstName`
- `LastName`

Combined into:

- `Customer_Full_Name`

## 8.4 Many-to-Many Mapping

Multiple source fields contribute to multiple target fields, often involving complex transformation or relationship logic.

Example:

Shipment and delivery event information may be combined to produce multiple delivery performance attributes.

## 8.5 Mapping Comparison

| Mapping type | Meaning | Example |
|---|---|---|
| One-to-one | One source to one target | ShipmentNo → Shipment_ID |
| One-to-many | One source to multiple targets | Full name → First and Last Name |
| Many-to-one | Multiple sources to one target | FirstName + LastName → Full Name |
| Many-to-many | Multiple source fields and target fields are related | Shipment and event fields → delivery performance attributes |

---

# 9. Types of Transformation Rules

Transformation rules explain how source data becomes target data.

## 9.1 Direct Mapping

The source value is copied without changing its business meaning.

Example:

`ShipmentNo` → `Shipment_ID`

## 9.2 Renaming

The value remains unchanged, but the target field uses a different name.

Example:

`CustomerCode` → `Customer_ID`

Renaming is often documented separately from actual value transformation.

## 9.3 Data Type Conversion

The source representation is converted into the target data type.

Example:

Source: `Shipment_Date = "2026-12-18"`

Target: Date value representing 18 December 2026.

Conversion should validate the input format and handle invalid values.

## 9.4 Standardization

Different representations are converted into a common format.

Example:

- `DELIVERED`
- `delivered`
- `Delivered`

Standardized target value:

`Delivered`

## 9.5 Lookup Transformation

A source value is matched with a reference dataset.

Example:

Source:

`WarehouseCode = WH001`

Reference data:

`WH001` → `Hyderabad Warehouse`

Target may contain the standardized warehouse name or identifier.

## 9.6 Derived Transformation

A new value is calculated from existing values.

Example:

Delivery duration:

\[
\text{Delivery Duration}=
\text{Actual Delivery Timestamp}-
\text{Shipment Timestamp}
\]

The calculation requires agreed definitions, time-zone handling and valid timestamps.

## 9.7 Conditional Transformation

A value is assigned based on a condition.

Example:

If Actual_Delivery_Date is later than Expected_Delivery_Date, classify the shipment as Late.

The business must define treatment for missing timestamps, cancellations and exceptional shipment states.

## 9.8 Aggregation

Multiple records are combined to calculate a summarized value.

Example:

Count delivered shipments by region.

This is different from simple field mapping and should be documented as a dataset-level transformation.

## 9.9 Deduplication

Repeated records are identified and handled according to a defined business key and ordering rule.

Example:

If the same delivery event arrives more than once, retain the authoritative event representation based on agreed event identity and source rules.

Do not assume the latest ingestion timestamp always represents the most correct business event.

## 9.10 Transformation Summary

| Transformation | Purpose | Example |
|---|---|---|
| Direct mapping | Copy value | ShipmentNo → Shipment_ID |
| Renaming | Change field name | CustomerCode → Customer_ID |
| Type conversion | Change representation | Text date → Date |
| Standardization | Normalize values | IN_TRANSIT → In Transit |
| Lookup | Match reference data | WH001 → Hyderabad |
| Derived | Calculate a new value | Delivery duration |
| Conditional | Apply business condition | Late vs On Time |
| Aggregation | Summarize records | Shipment count by region |
| Deduplication | Handle repeated records | Repeated event ID |

---

# 10. Field-Level vs Dataset-Level Mapping

## 10.1 Field-Level Mapping

Field-level mapping describes the relationship between individual source and target fields.

Example:

| Source field | Target field | Rule |
|---|---|---|
| ShipmentNo | Shipment_ID | Direct |
| CustomerCode | Customer_ID | Direct |
| EventTime | Event_Timestamp | Timestamp conversion |

## 10.2 Dataset-Level Mapping

Dataset-level mapping describes how complete datasets are created from one or more source datasets.

Example:

Target dataset: DeliveryPerformance.

Sources:

- Shipment.
- DeliveryEvent.
- DeliveryPartner.
- Location.

Rules:

- Combine shipment and delivery event information.
- Identify the authoritative delivery event.
- Calculate delivery duration.
- Associate the destination region.
- Apply delivery eligibility rules.

## 10.3 Comparison

| Field-level mapping | Dataset-level mapping |
|---|---|
| Focuses on individual attributes | Focuses on complete datasets |
| Defines field relationships | Defines source-to-target dataset relationships |
| Documents conversions and renaming | Documents joins, filters, aggregations and dependencies |
| Example: EventTime → Event_Timestamp | Example: Shipment + DeliveryEvent → DeliveryPerformance |

Both are necessary for a complete mapping specification.

---

# 11. Business Rules and Transformation Rules

These concepts are closely related but have different purposes.

## 11.1 Business Rule

A business rule defines an expected business condition.

Example:

A shipment is considered on time when it is delivered on or before the agreed delivery deadline.

## 11.2 Transformation Rule

A transformation rule explains how the data solution implements that business condition.

Example:

Compare Actual_Delivery_Timestamp with Expected_Delivery_Timestamp and assign the appropriate On_Time_Flag.

## 11.3 Comparison

| Business rule | Transformation rule |
|---|---|
| Defines business meaning | Defines data processing logic |
| Often approved by business stakeholders | Implemented by the data team |
| Example: On-time means delivered by the deadline | Example: Compare actual and expected timestamps |
| Determines correctness | Implements the required behavior |

A technical transformation must not change the intended business definition.

---

# 12. Data Mapping Dependencies

Mapping often depends on other datasets.

Example:

To populate DeliveryPerformance, LogiTrack needs:

- Shipment data.
- Delivery event data.
- Customer data.
- Location reference data.
- Delivery partner reference data.

These datasets may have dependencies.

## 12.1 Reference Data

Reference data provides standard values used to interpret or classify other data.

Examples:

- Country codes.
- Region codes.
- Shipment status codes.
- Warehouse codes.
- Delivery partner codes.

## 12.2 Master Data

Master data represents important business entities that are shared across systems.

Examples:

- Customers.
- Delivery partners.
- Warehouses.
- Products or shipment service types.

Master data and reference data are related but not identical.

## 12.3 Lookup Dependency

A mapping may require a lookup to convert source values into standardized target values.

Example:

| Source region code | Standard region |
|---|---|
| HYD | Hyderabad |
| BLR | Bengaluru |
| CHN | Chennai |

The mapping must identify the trusted reference dataset and the expected behavior when a code is unknown.

---

# 13. Source-to-Target Mapping Specification

A mapping document is a formal artifact used by Data Engineers, Data Architects, developers and testers.

A useful mapping template includes:

| Column | Description |
|---|---|
| Mapping ID | Unique mapping reference |
| Business requirement ID | Related requirement |
| Source system | Origin system |
| Source dataset | Table, file or API resource |
| Source field | Source attribute |
| Source data type | Existing data type |
| Target dataset | Destination dataset |
| Target field | Destination attribute |
| Target data type | Expected target type |
| Transformation rule | Required processing logic |
| Business definition | Meaning of target data |
| Null handling | Treatment of missing values |
| Quality rule | Validation requirement |
| Mandatory flag | Whether the field is required |
| Mapping status | Proposed, approved or rejected |
| Assumptions | Unconfirmed conditions |
| Owner | Person or team responsible |

This template should be adapted to the complexity of the project.

---

# 14. LogiTrack Source-to-Target Mapping Example

## 14.1 Business Requirement

Management wants to monitor shipment delivery performance by region and delivery partner.

## 14.2 Identified Sources

**Source 1: Operational SQL database**

Dataset: Shipment

Fields:

- ShipmentNo.
- CustomerCode.
- ShipmentDate.
- ExpectedDeliveryDate.
- OriginLocationCode.
- DestinationLocationCode.

**Source 2: Delivery partner REST API**

Dataset: Tracking Events

Fields:

- event_id.
- shipment_id.
- status.
- event_time.
- partner_code.

**Source 3: Location reference CSV**

Dataset: Location Reference

Fields:

- LocationCode.
- City.
- Region.
- Country.

## 14.3 Target Dataset

Conceptual target: DeliveryPerformance.

| Target field | Source | Transformation |
|---|---|---|
| Shipment_ID | Shipment.ShipmentNo | Direct mapping |
| Customer_ID | Shipment.CustomerCode | Direct mapping |
| Shipment_Timestamp | Shipment.ShipmentDate | Timestamp conversion |
| Expected_Delivery_Timestamp | Shipment.ExpectedDeliveryDate | Timestamp conversion |
| Actual_Delivery_Timestamp | Tracking Events.event_time | Select authoritative delivered event |
| Delivery_Status | Tracking Events.status | Standardize status |
| Delivery_Partner_ID | Tracking Events.partner_code | Reference mapping |
| Destination_City | Location Reference.City | Lookup using destination code |
| Destination_Region | Location Reference.Region | Lookup using destination code |
| Delivery_Duration | Shipment and Tracking Events | Calculate using approved timestamps |

## 14.4 Important Questions Before Approval

The mapping is not complete until these questions are answered:

1. Can one shipment have multiple delivery events?
2. How do we identify the final delivered event?
3. What happens if the delivery partner sends duplicate events?
4. Which system is authoritative for actual delivery time?
5. What happens if the location code is missing?
6. How should unknown delivery partner codes be handled?
7. Are timestamps stored in UTC or local time?
8. How are cancelled shipments treated in delivery performance?
9. What happens when a shipment is delivered but has no expected delivery timestamp?
10. How often must the target dataset be refreshed?

These questions expose design decisions that must be resolved before implementation.

---

# 15. Data Lineage and Traceability

## 15.1 What Is Data Lineage?

Data lineage describes where data comes from, how it changes and where it is used.

Example:

Operational Shipment table  
→ Shipment ingestion  
→ Standardized Shipment dataset  
→ DeliveryPerformance dataset  
→ Management dashboard.

Lineage helps answer:

- Where did this field originate?
- Which transformations were applied?
- Which source systems contributed to this report?
- Which downstream datasets depend on it?
- What could be affected if the source field changes?

## 15.2 What Is Requirements Traceability?

Requirements traceability connects business requirements to the data requirements, mappings, implementation components and tests that satisfy them.

Example:

| Traceability stage | LogiTrack example |
|---|---|
| Business requirement | Measure on-time delivery |
| Data requirement | Expected and actual delivery timestamps |
| Source mapping | Map source timestamps to target fields |
| Transformation | Calculate on-time flag |
| Quality rule | Validate timestamp completeness |
| Test case | Verify on-time calculation |
| Business outcome | On-time delivery reporting |

## 15.3 Why Is Traceability Important?

It helps prevent:

- Missing business requirements.
- Unused data fields.
- Unapproved transformation logic.
- Incomplete testing.
- Unclear ownership.
- Unintended impact from source changes.

A well-designed solution should be able to explain why each important target field exists and which requirement it supports.

---

# 16. Data Requirements and Mapping Challenges

## 16.1 Missing Source Fields

A business requirement may request a field that does not exist in any identified source.

Example:

Management needs the promised delivery date, but the source only contains shipment creation date.

Action:

- Confirm the requirement.
- Investigate other sources.
- Determine whether the field can be reliably derived.
- Document the gap.
- Obtain business approval for the proposed approach.

## 16.2 Different Field Names

Different systems may use different names for the same business concept.

Example:

- ShipmentNo.
- shipment_id.
- TrackingReference.

Confirm that these fields represent the same business identifier before mapping them.

## 16.3 Different Data Types

Example:

Source API: event_time as text.

Target: timestamp.

The mapping must define parsing, time-zone interpretation and invalid-value handling.

## 16.4 Different Business Definitions

Two systems may use the word "Delivered" differently.

One may mean that a delivery partner marked the shipment as delivered. Another may mean that proof of delivery has been received.

The mapping must preserve the agreed business meaning.

## 16.5 Multiple Sources for One Target Field

Example:

Actual delivery timestamp may appear in both the partner API and a delivery confirmation file.

The solution needs an authority and conflict-resolution rule.

## 16.6 Source Schema Changes

A source system may:

- Rename a column.
- Change a data type.
- Add a new field.
- Remove a field.
- Change an API response structure.

Mapping specifications should include assumptions and change-handling expectations.

---

# 17. Mapping Approval and Change Management

A mapping specification should not be treated as approved merely because a developer created it.

A typical process includes:

1. Identify the business requirement.
2. Identify source datasets.
3. Confirm field definitions.
4. Draft source-to-target mapping.
5. Define transformations and quality rules.
6. Review with technical stakeholders.
7. Confirm business definitions.
8. Resolve assumptions and gaps.
9. Obtain approval.
10. Maintain changes through version control or an agreed documentation process.

If a mapping changes, the team should assess its impact on:

- Downstream datasets.
- Pipeline logic.
- Data quality rules.
- Reports and dashboards.
- Test cases.
- Business definitions.

---

# 18. Common Mistakes

1. Starting field mapping without understanding the business requirement.
2. Assuming similarly named fields have identical meanings.
3. Mapping every source column without identifying its purpose.
4. Ignoring source and target data types.
5. Failing to document NULL handling.
6. Treating all transformations as simple renaming.
7. Ignoring reference data dependencies.
8. Failing to define which source is authoritative.
9. Overlooking time zones in timestamp mapping.
10. Assuming repeated source identifiers are always duplicates.
11. Leaving business rules undocumented.
12. Failing to define target field meanings.
13. Ignoring historical data requirements.
14. Failing to connect mapping rules to test cases.
15. Implementing unapproved assumptions.
16. Forgetting to assess downstream impact when mappings change.

---

# 19. Interview Preparation

## Basic Questions

**1. What is a data requirement?**

A data requirement identifies the data elements, characteristics and availability needed to satisfy a business or technical requirement.

**2. What is source-to-target mapping?**

It documents how source fields and datasets correspond to target fields and datasets, including required transformation and validation rules.

**3. Why is source-to-target mapping important?**

It provides a clear implementation and testing specification, improves traceability and reduces ambiguity.

**4. What is a transformation rule?**

A transformation rule defines how source data must be converted, standardized, derived or otherwise processed to produce the required target data.

**5. What is data lineage?**

Data lineage describes the origin, movement and transformations of data through a system.

## Mapping Questions

**6. What is one-to-one mapping?**

One source field maps to one target field.

**7. What is many-to-one mapping?**

Multiple source fields contribute to one target field.

**8. What is the difference between field-level and dataset-level mapping?**

Field-level mapping defines individual attribute relationships. Dataset-level mapping defines how complete datasets are created using operations such as joins, filters and aggregations.

**9. What is the difference between a business rule and a transformation rule?**

A business rule defines the required business behavior. A transformation rule describes how the data solution implements that behavior.

**10. What information should a mapping document contain?**

Source and target names, fields, data types, transformation rules, business definitions, null handling, quality checks, assumptions, dependencies and approval status.

## Scenario-Based Questions

**11. The business requests a target field that does not exist in the source. What would you do?**

I would investigate other source systems, determine whether the field can be reliably derived, document the gap and obtain business approval before finalizing the mapping.

**12. Two systems provide different actual delivery timestamps. What would you do?**

I would compare the field definitions, source authority, timestamps, event history and business rules before deciding which value should populate the target.

**13. The source API returns a timestamp as text. What must be documented?**

The expected format, time zone, parsing rule, invalid-value handling and target timestamp type.

**14. Why should every target field have a business definition?**

Because a technical field name alone may not communicate its meaning, especially when similar fields have different definitions across systems.

**15. How do you ensure a business requirement is implemented and tested?**

I would maintain traceability from the business requirement to data requirements, source mappings, transformation logic and test cases.

---

# 20. Category Completion Checklist

## Data Requirements

- [ ] Explain business requirements vs data requirements.
- [ ] Identify required data elements.
- [ ] Explain functional data requirements.
- [ ] Explain non-functional data requirements.
- [ ] Understand historical and frequency requirements.
- [ ] Understand data quality and security requirements.

## Source-to-Target Mapping

- [ ] Explain source-to-target mapping.
- [ ] Identify source and target datasets.
- [ ] Identify source and target fields.
- [ ] Explain