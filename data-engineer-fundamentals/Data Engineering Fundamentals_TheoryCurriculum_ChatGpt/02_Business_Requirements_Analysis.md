# 02 – Business Requirements and Analysis
## LogiTrack Data Engineering Fundamentals

---

## 1. Learning Objectives

By completing this category, you should understand:

- What business requirements are.
- Why requirement gathering is important.
- How to identify business stakeholders.
- How to conduct requirement-gathering sessions.
- How to identify business problems and root causes.
- How to distinguish business, functional and non-functional requirements.
- How to document requirements.
- How to prioritize requirements.
- How to identify assumptions, constraints and dependencies.
- How to define measurable acceptance criteria.
- How to validate and obtain approval for requirements.
- How to translate business requirements into data requirements.

**Continuous case study:** LogiTrack – Logistics and Shipment Management Platform.

**Scope:** Theory and solution analysis only. No physical database creation, DDL, data loading or pipeline implementation.

---

# 2. What Are Requirements?

## 2.1 Requirement – Meaning

A requirement describes something a business needs, expects or must have from a system, process or solution.

In simple words:

A requirement explains what needs to be achieved or what a solution must provide.

### LogiTrack example

The Operations Manager says:

"We need to identify shipments that are delivered late so that we can improve delivery performance."

This statement represents a business need.

We must investigate it further:

- What does late delivery mean?
- Which shipments should be included?
- Which date determines whether a shipment is late?
- Who needs this information?
- How frequently should it be available?
- What level of detail is required?

The answers help us convert a general request into clear requirements.

### Why requirements matter

Without clear requirements:

- Developers may build the wrong solution.
- Reports may show incorrect business metrics.
- Different teams may interpret the same requirement differently.
- Important data may be missed.
- Projects may experience rework and delays.

**Importance: Critical.**

## 2.2 Requirement vs Business Problem vs Business Objective

These concepts are related but not identical.

| Concept | Meaning | LogiTrack example |
|---|---|---|
| Business objective | What the business wants to achieve | Improve delivery performance |
| Business problem | What is preventing the objective | Management cannot identify recurring delivery delays |
| Requirement | What the business needs | A consolidated report showing delayed shipments |

### Relationship

```text
Business Objective
       |
       v
Business Problem
       |
       v
Business Need
       |
       v
Business Requirement
       |
       v
Solution Design
```

**Importance: Critical.**

---

# 3. Requirement Gathering

## 3.1 What Is Requirement Gathering?

Requirement gathering is the process of collecting information from stakeholders to understand their needs, expectations and problems.

It is also commonly called requirement elicitation.

The goal is to discover what the business actually needs rather than immediately assuming what should be developed.

### LogiTrack example

The Operations Manager requests a delivery performance dashboard.

A Data Engineer or Business Analyst should not immediately start designing tables.

First, they should understand:

1. Why is the dashboard needed?
2. Which business decisions will it support?
3. Which delivery metrics are important?
4. Which business regions should be included?
5. How frequently should information refresh?
6. Who will use the dashboard?
7. Which existing reports or systems contain relevant information?

**Importance: Critical.**

## 3.2 Requirement Gathering Techniques

Different techniques help collect requirements.

| Technique | Meaning | LogiTrack example |
|---|---|---|
| Interviews | Direct discussions with individuals | Interview the Operations Manager |
| Workshops | Group discussions with stakeholders | Discuss delivery metrics with operations and finance |
| Questionnaires | Structured questions sent to stakeholders | Collect reporting needs from regional managers |
| Observation | Watch how users perform activities | Observe dispatch employees updating shipment status |
| Document Analysis | Review existing documentation | Study existing delivery reports |
| Existing System Analysis | Understand current applications and reports | Examine the shipment management system |
| Brainstorming | Generate possible ideas collectively | Identify possible causes of delayed delivery |

### When to use which technique?

- Use interviews when detailed individual understanding is required.
- Use workshops when multiple teams need to agree.
- Use observation when actual business activities may differ from documented processes.
- Use document analysis when existing rules and reports are available.
- Use questionnaires when collecting similar information from many users.

**Importance: High.**

## 3.3 Asking the Right Questions

A good requirement-gathering session asks questions that uncover business meaning.

### LogiTrack example

Stakeholder statement:

"We need a report showing delayed deliveries."

Useful follow-up questions:

| Question | Why ask it? |
|---|---|
| What is considered a delayed delivery? | Define the business rule |
| Which shipments should be included? | Define the reporting scope |
| Which date should be used? | Identify the correct date field |
| Should cancelled shipments be excluded? | Define exclusions |
| Should returned shipments be included? | Clarify business treatment |
| Which regions should be shown? | Define analytical dimensions |
| Who will use the report? | Identify users |
| How frequently must it refresh? | Define freshness expectations |
| How far back should history be available? | Define historical requirements |
| What decisions will the report support? | Understand business value |

A Data Engineer must learn to ask questions instead of making assumptions.

**Importance: Critical.**

---

# 4. Identifying Stakeholders

## 4.1 What Is Stakeholder Identification?

Stakeholder identification means identifying all individuals or groups who influence, use, approve or are affected by a project.

### LogiTrack stakeholders

| Stakeholder | Responsibility in the project |
|---|---|
| Operations Manager | Defines delivery performance needs |
| Regional Manager | Defines regional reporting needs |
| Logistics Manager | Explains carrier and shipment processes |
| Warehouse Manager | Explains warehouse processing requirements |
| Finance Manager | Defines cost and revenue reporting needs |
| Customer Support Manager | Defines customer complaint analysis needs |
| Business Analyst | Gathers and documents requirements |
| Data Architect | Defines architectural direction |
| Data Engineer | Evaluates and designs data integration |
| Data Analyst | Defines analytical and reporting needs |
| Project Manager | Coordinates project delivery |

## 4.2 Stakeholder Roles

Stakeholders may have different responsibilities.

| Role | Meaning |
|---|---|
| Requirement Provider | Explains business needs |
| Requirement Reviewer | Reviews requirement correctness |
| Requirement Approver | Formally approves requirements |
| Requirement User | Uses the final solution |
| Technical Contributor | Evaluates technical feasibility |

One person may perform multiple roles.

For example, the Operations Manager may provide, review and approve delivery-related requirements.

**Importance: High.**

## 4.3 Stakeholder Communication

Different stakeholders use different terminology.

For example:

- Operations may say "late shipment."
- Finance may say "delivery cost variance."
- Customer Support may say "customer complaint."
- Data Engineering may say "shipment status and delivery timestamp."

The project team must create a shared understanding of these terms.

This reduces ambiguity and prevents inconsistent reporting.

**Importance: High.**

---

# 5. Understanding Business Problems

## 5.1 Problem Identification

Problem identification means clearly describing what is not working as expected.

### LogiTrack example

Initial statement:

"Delivery performance reporting is not reliable."

This statement is too broad.

We must investigate:

- Are shipment records missing?
- Are delivery dates incorrect?
- Are tracking events delayed?
- Are different systems using different status definitions?
- Are reports calculating delivery performance differently?
- Are delivery partner records inconsistent?

The investigation helps identify the actual problem.

## 5.2 Root Cause Analysis

Root cause analysis identifies the underlying reason behind a problem.

A visible issue may be a symptom rather than the actual cause.

### Example

Problem: Delivery performance reports show inconsistent results.

Possible causes:

1. Different reports use different date fields.
2. Shipment status values are inconsistent.
3. Some delivery records are missing.
4. Shipment IDs do not match across systems.
5. Historical records are being overwritten.

A Data Engineer should investigate the data and system behavior rather than assume that a pipeline is the cause.

## 5.3 Five Whys Technique

The Five Whys technique repeatedly asks why to investigate an underlying cause.

### LogiTrack example

**Problem:** Management receives inconsistent delivery reports.

- Why 1? Different reports calculate delivery delays differently.
- Why 2? They use different definitions of promised delivery.
- Why 3? The business definition was never standardized.
- Why 4? Different teams created their reports independently.
- Why 5? There was no agreed reporting definition and ownership process.

Possible root cause:

Lack of standardized business definitions and governance.

### Important note

Five Whys is a simple investigation technique. It does not guarantee that exactly five questions will reveal the root cause.

**Importance: High.**

---

# 6. Types of Requirements

Requirements can be classified into several categories.

## 6.1 Business Requirements

Business requirements describe the high-level goals and outcomes the organization wants to achieve.

### LogiTrack examples

- Improve delivery performance visibility.
- Reduce delivery delays.
- Improve shipment tracking transparency.
- Provide management with reliable operational insights.
- Identify delivery partner performance issues.

Business requirements explain why the project exists.

**Importance: Critical.**

## 6.2 Stakeholder Requirements

Stakeholder requirements describe what a particular stakeholder or user needs.

### LogiTrack examples

Operations Manager:

- View delayed shipments by region.
- Compare delivery partner performance.
- Identify shipments pending delivery.

Finance Manager:

- Analyze transportation costs.
- Compare delivery expenses by region.
- Review shipment cost trends.

Stakeholder requirements translate broader business goals into the needs of specific groups.

**Importance: High.**

## 6.3 Functional Requirements

Functional requirements describe what a system or solution must do.

### LogiTrack examples

- The solution must combine shipment and delivery information.
- The solution must calculate delivery delay.
- The solution must allow filtering by region.
- The solution must provide delivery partner performance information.
- The solution must retain historical delivery information.

Functional requirements describe expected capabilities or behavior.

**Importance: Critical.**

## 6.4 Non-Functional Requirements

Non-functional requirements describe how well a solution must operate or what quality characteristics it must satisfy.

### LogiTrack examples

- Reports should refresh within the agreed time window.
- Data must be protected from unauthorized access.
- Processing should support increasing shipment volumes.
- Data pipelines should be monitored.
- Data should meet agreed reliability and availability expectations.

### Common non-functional requirement categories

| Category | Meaning | LogiTrack example |
|---|---|---|
| Performance | How quickly a system operates | Report response time |
| Scalability | Ability to handle growth | Increasing shipment volumes |
| Availability | Whether a service is accessible | Reporting platform availability |
| Reliability | Ability to operate consistently | Dependable daily data processing |
| Security | Protection from unauthorized access | Restrict sensitive customer data |
| Maintainability | Ease of modification and support | Reusable pipeline design |
| Data Quality | Accuracy and completeness of data | Valid shipment and delivery dates |
| Recoverability | Ability to recover after failure | Reprocess failed data loads |

**Importance: Critical.**

## 6.5 Technical Requirements

Technical requirements describe technology-related conditions that the solution must satisfy.

### LogiTrack examples

- Use Databricks as the primary data engineering platform.
- Use PySpark for Bronze and Silver transformations.
- Use SQL or Spark SQL for Gold analytical transformations.
- Use Delta Lake for managed analytical data.
- Use Unity Catalog for data governance.

Technical requirements should be aligned with business needs and architecture decisions.

**Importance: High.**

## 6.6 Data Requirements

Data requirements describe the information needed to satisfy business and functional requirements.

### LogiTrack examples

For delivery performance analysis:

| Data element | Purpose |
|---|---|
| Shipment ID | Identify a shipment |
| Order ID | Connect shipment to order |
| Customer ID | Identify the customer |
| Delivery Partner ID | Identify the delivery partner |
| Promised Delivery Date | Determine expected delivery |
| Actual Delivery Date | Determine actual delivery |
| Shipment Status | Understand shipment state |
| Region ID | Analyze regional performance |
| Tracking Event Timestamp | Understand shipment movement |

Data requirements will be explored in detail in Category 07.

**Importance: Critical.**

## 6.7 Regulatory and Compliance Requirements

These requirements arise from applicable laws, regulations, contracts and organizational policies.

Examples may include:

- Protecting customer personal information.
- Restricting access to sensitive information.
- Retaining records for required periods.
- Maintaining audit evidence.
- Applying approved data deletion policies.

The exact obligations depend on the business, jurisdiction and data being processed.

**Importance: High.**

---

# 7. Requirement Classification – Comparison

| Requirement type | Main question answered | Example |
|---|---|---|
| Business | Why is the project needed? | Improve delivery visibility |
| Stakeholder | What does a particular user need? | Operations Manager needs regional views |
| Functional | What must the solution do? | Calculate delivery delays |
| Non-functional | How well must it work? | Refresh within the agreed time |
| Technical | What technical conditions apply? | Use Databricks |
| Data | What information is required? | Promised and actual delivery dates |
| Regulatory | What obligations must be followed? | Protect personal information |

### Important distinction

These requirement types are related, but they should not be treated as interchangeable.

For example:

"Improve delivery visibility" is a business requirement.

"Calculate delivery delays" is a functional requirement.

"Use promised and actual delivery dates" is a data requirement.

"Refresh within 30 minutes" is a non-functional requirement if that target has been agreed.

"Use Databricks" is a technical requirement.

---

# 8. Requirement Documentation

## 8.1 What Is Requirement Documentation?

Requirement documentation is the process of recording requirements in a clear, structured and traceable format.

It ensures that stakeholders, architects, developers, testers and business users share the same understanding.

## 8.2 Business Requirements Document (BRD)

A Business Requirements Document captures high-level business needs, objectives, scope and expected outcomes.

### Typical BRD contents

- Project overview.
- Business background.
- Business problem.
- Business objectives.
- Project scope.
- Stakeholders.
- High-level business requirements.
- Business rules.
- Assumptions.
- Constraints.
- Risks.
- Success criteria.
- Approval information.

### LogiTrack example

Project: Delivery Performance Analytics.

Business problem:

Management cannot consistently measure delayed shipments across regions and delivery partners.

Business objective:

Improve delivery performance visibility and support operational decisions.

Expected outcome:

A consistent view of shipment delivery performance.

## 8.3 Software Requirements Specification (SRS)

An SRS describes system requirements in more technical and structured detail.

It may include:

- Functional requirements.
- Non-functional requirements.
- Interfaces.
- System behavior.
- Constraints.
- Data-related requirements.
- Acceptance conditions.

An SRS is often used in software engineering projects. Data projects may use different combinations of specifications, requirement documents and technical designs.

## 8.4 Functional Requirements Specification

This document or section describes the functions the solution must provide.

### Example

| ID | Requirement | Description |
|---|---|---|
| FR-001 | Shipment Integration | Combine shipment information from approved sources |
| FR-002 | Delivery Status | Provide standardized shipment status |
| FR-003 | Delay Calculation | Calculate delivery delay using approved business definitions |
| FR-004 | Regional Analysis | Support delivery performance analysis by region |
| FR-005 | Partner Analysis | Support delivery partner performance analysis |

## 8.5 Non-Functional Requirements Specification

This document or section records quality and operational expectations.

| ID | Category | Requirement |
|---|---|---|
| NFR-001 | Performance | Meet the agreed reporting freshness target |
| NFR-002 | Security | Restrict access according to approved roles |
| NFR-003 | Reliability | Detect and report processing failures |
| NFR-004 | Scalability | Support expected business growth |
| NFR-005 | Recoverability | Support recovery and controlled reprocessing |

### BRD vs SRS

| Area | BRD | SRS |
|---|---|---|
| Main focus | Business needs | System requirements |
| Main audience | Business stakeholders and project team | Technical and delivery teams |
| Detail | High-level | More detailed |
| Question | Why and what does the business need? | What must the system do? |
| Example | Improve delivery visibility | Calculate delay using agreed dates |

**Importance: High.**

---

# 9. Requirement Prioritization

## 9.1 What Is Requirement Prioritization?

Requirement prioritization means deciding which requirements are most important and should be addressed first.

Projects often have limited time, resources and budgets.

Not every requirement can be delivered immediately.

### LogiTrack example

| Requirement | Priority | Reason |
|---|---|---|
| Identify delayed shipments | Must Have | Core business need |
| Standardize shipment status | Must Have | Required for reliable reporting |
| Analyze by region | Should Have | Important operational insight |
| Analyze by delivery partner | Should Have | Supports performance improvement |
| Add advanced predictive analytics | Could Have | Future enhancement |
| Custom dashboard themes | Could Have | Lower business priority |

## 9.2 MoSCoW Prioritization

MoSCoW is a common prioritization technique.

| Category | Meaning | LogiTrack example |
|---|---|---|
| Must Have | Essential | Calculate delivery delay |
| Should Have | Important | Compare partner performance |
| Could Have | Useful but optional | Advanced visual customization |
| Won't Have (this release) | Excluded from current release | Predictive delivery optimization |

"Won't Have" means intentionally excluded from the current delivery scope, not necessarily rejected forever.

**Importance: High.**

## 9.3 Priority vs Severity

These terms are not the same.

- Priority indicates how urgently something should be addressed.
- Severity indicates how serious the impact of a problem or defect is.

Example:

A report calculation defect that misclassifies most deliveries may have high severity and high priority.

A minor formatting issue may have low severity and lower priority.

---

# 10. Scope, Assumptions, Constraints and Dependencies

## 10.1 Project Scope

Scope defines what is included and excluded from a project.

### LogiTrack in-scope examples

- Shipment performance reporting.
- Delivery delay analysis.
- Delivery partner performance analysis.
- Regional performance analysis.
- Historical delivery reporting.

### LogiTrack out-of-scope examples

- Rebuilding the order management application.
- Replacing the transportation management system.
- Building a customer mobile application.
- Changing the carrier contract management process.

Scope helps prevent uncontrolled expansion of project work.

**Importance: Critical.**

## 10.2 Assumptions

An assumption is something considered true for planning purposes but not yet fully confirmed.

### LogiTrack examples

- Shipment records contain a usable shipment identifier.
- Promised delivery dates are available.
- Delivery events are recorded by the tracking system.
- Approved source access will be provided.

Assumptions must be validated.

If an assumption is incorrect, the design may need to change.

## 10.3 Constraints

A constraint is a limitation that restricts the solution or project.

### LogiTrack examples

- Limited project budget.
- Fixed delivery deadline.
- Restricted access to source systems.
- Existing security policies.
- Limited historical data availability.
- Technology restrictions.

## 10.4 Dependencies

A dependency is something that must be available or completed before another activity can proceed.

### LogiTrack examples

- Source system access depends on IT approval.
- Data mapping depends on source schema information.
- Final metric definitions depend on business approval.
- Development depends on an approved solution design.

### Comparison

| Concept | Meaning | LogiTrack example |
|---|---|---|
| Scope | What is included or excluded | Delivery analytics only |
| Assumption | What is believed to be true | Promised date exists |
| Constraint | What limits the project | Fixed budget |
| Dependency | What another activity relies on | Source access approval |

**Importance: Critical.**

---

# 11. Acceptance Criteria

## 11.1 What Are Acceptance Criteria?

Acceptance criteria define the conditions that must be satisfied for a requirement or deliverable to be considered acceptable.

They make requirements testable.

### Weak requirement

"The delivery report should be accurate."

This is unclear because accuracy has not been defined.

### Improved requirement

"The delivery performance report must calculate late deliveries using the business-approved promised delivery date and actual delivery date definitions."

Possible acceptance criteria:

- Every included shipment has a valid shipment identifier.
- The agreed delivery status definitions are applied.
- Late delivery is calculated using the approved date logic.
- Cancelled shipments are handled according to the approved exclusion rule.
- Results reconcile against the agreed reference source within the approved tolerance.

The business must approve the exact definitions and tolerances.

## 11.2 SMART Requirements

SMART is a useful framework for making objectives specific and measurable.

| Element | Meaning | LogiTrack example |
|---|---|---|
| Specific | Clearly defined | Measure late shipments |
| Measurable | Can be quantified | Calculate late delivery percentage |
| Achievable | Realistic | Based on available data |
| Relevant | Supports business objectives | Improves delivery performance |
| Time-bound | Has a timeframe | Provide daily performance reporting |

SMART is especially useful for objectives and success criteria. Not every technical requirement needs to be written as a SMART statement.

**Importance: High.**

---

# 12. Requirement Validation and Approval

## 12.1 Requirement Validation

Requirement validation checks whether documented requirements correctly represent the business need.

Questions include:

- Does the requirement solve the actual business problem?
- Is it clear?
- Is it complete?
- Is it consistent with other requirements?
- Is it realistic?
- Can it be tested?
- Has the correct stakeholder reviewed it?

## 12.2 Requirement Verification vs Validation

These concepts are related but different.

| Concept | Main question | Example |
|---|---|---|
| Verification | Are requirements documented correctly and consistently? | Check requirement completeness and consistency |
| Validation | Are these the correct requirements for the business? | Confirm the delivery report meets management needs |

A simple way to remember:

- Verification: Are we specifying it correctly?
- Validation: Are we specifying the right thing?

## 12.3 Requirement Sign-Off

Sign-off is formal confirmation from authorized stakeholders that the documented requirements are accepted.

For LogiTrack, the Operations Manager may approve the delivery metric definitions, while the project owner may approve the overall project scope.

Approval responsibilities should be explicitly defined.

**Importance: High.**

---

# 13. Requirement Traceability

## 13.1 What Is Requirement Traceability?

Requirement traceability means tracking each requirement throughout the project lifecycle.

It connects business needs to design, implementation, testing and delivery.

### LogiTrack example

| Business requirement | Data requirement | Design area | Test |
|---|---|---|---|
| Identify delayed shipments | Promised and actual delivery dates | Delivery performance model | Delay calculation test |
| Compare partners | Delivery partner ID | Partner dimension or reporting attribute | Partner grouping test |
| Analyze regions | Region identifier | Regional reporting model | Regional reconciliation test |
| Retain history | Historical shipment status changes | Historical data design | Historical record test |

## 13.2 Requirement Traceability Matrix (RTM)

An RTM is a document or structured record that links requirements to their related design and testing artifacts.

Typical columns:

- Requirement ID.
- Requirement description.
- Business owner.
- Priority.
- Source.
- Related data requirements.
- Design reference.
- Test case ID.
- Status.
- Approval status.

### Why it matters

Traceability helps ensure:

- Every requirement has a solution.
- Every important requirement is tested.
- Missing requirements are identified.
- Changes can be assessed.
- Business expectations remain connected to delivery.

**Importance: High.**

---

# 14. Requirement Changes

## 14.1 What Is Requirement Change Management?

Requirement change management is the controlled process of reviewing, approving and tracking changes to previously agreed requirements.

Business needs can change during a project.

### LogiTrack example

Initially, management requests daily delivery performance reporting.

Later, they request hourly reporting.

This change may affect:

- Source data availability.
- Data extraction frequency.
- Processing design.
- Compute requirements.
- Storage and cost.
- Monitoring.
- Testing.
- Delivery timeline.

A Data Engineer must evaluate the impact before accepting the change.

## 14.2 Change Request Process

```text
Change Request
      |
      v
Record the Change
      |
      v
Analyze Business Impact
      |
      v
Analyze Technical Impact
      |
      v
Estimate Cost and Timeline
      |
      v
Stakeholder Review
      |
      v
Approval or Rejection
      |
      v
Update Requirements
      |
      v
Update Design and Tests
```

## 14.3 Scope Creep

Scope creep occurs when additional requirements are introduced without proper evaluation or control.

Example:

The original LogiTrack project covers delivery reporting.

During development, stakeholders also request:

- Inventory optimization.
- Predictive analytics.
- Customer mobile tracking.
- Automated carrier allocation.

These additions may significantly increase the project scope.

Change management helps control this situation.

**Importance: High.**

---

# 15. From Business Requirements to Data Requirements

This is a key responsibility in Data Engineering.

Business requirements describe the business need. Data requirements identify the information needed to meet that need.

### Complete LogiTrack example

**Step 1 – Business objective**

Improve delivery performance.

**Step 2 – Business problem**

Management cannot reliably identify delayed shipments.

**Step 3 – Business requirement**

Provide consolidated delivery performance reporting.

**Step 4 – Functional requirement**

Calculate late delivery and support analysis by region and delivery partner.

**Step 5 – Business definitions**

- Define promised delivery.
- Define actual delivery.
- Define completed delivery.
- Define late delivery.
- Define excluded shipments.

**Step 6 – Data requirements**

- Shipment ID.
- Promised delivery date.
- Actual delivery date.
- Shipment status.
- Delivery partner ID.
- Region ID.
- Tracking event timestamp.

**Step 7 – Source identification**

Identify the systems that contain each required data element.

**Step 8 – Data modelling**

Determine the entities, relationships, attributes and required analytical grain.

**Step 9 – Solution design**

Determine how the data will be integrated, transformed, stored and made available.

The later curriculum categories will explore each of these stages.

---

# 16. Common Mistakes

1. Starting technical design before understanding business requirements.
2. Treating stakeholder requests as complete requirements.
3. Not asking follow-up questions.
4. Confusing business requirements with functional requirements.
5. Ignoring non-functional requirements.
6. Not identifying the requirement owner.
7. Making assumptions without documenting them.
8. Ignoring project constraints and dependencies.
9. Writing requirements that cannot be tested.
10. Failing to prioritize requirements.
11. Not obtaining stakeholder approval.
12. Failing to track requirement changes.
13. Not connecting requirements to test cases.
14. Collecting data without understanding how it supports a business outcome.

---

# 17. Interview Preparation

### Q1. What is requirement gathering?

Requirement gathering is the process of collecting and understanding stakeholder needs, business problems and expectations before designing a solution.

### Q2. What is the difference between business and functional requirements?

Business requirements describe the business outcome that must be achieved. Functional requirements describe what the solution must do to support that outcome.

### Q3. What are non-functional requirements?

They describe quality attributes and operating expectations, such as performance, scalability, availability, security and reliability.

### Q4. How do you gather requirements as a Data Engineer?

I understand the business objective, identify stakeholders, conduct discussions, review existing systems and reports, clarify business definitions, identify data needs, document assumptions and validate the requirements with stakeholders.

### Q5. What is an RTM?

A Requirement Traceability Matrix links requirements to related design elements, implementation work and test cases.

### Q6. What is scope creep?

Scope creep is the uncontrolled expansion of project scope through additional requirements without proper evaluation and approval.

### Q7. What is the difference between verification and validation?

Verification checks whether requirements are documented correctly and consistently. Validation checks whether they represent the actual business need.

### Q8. What is requirement prioritization?

It is the process of ranking requirements based on business value, urgency, risk, dependency and available resources.

### Q9. What is an assumption?

An assumption is something treated as true for planning purposes but still requiring confirmation.

### Q10. Why are acceptance criteria important?

They define measurable conditions that determine whether a requirement or deliverable meets the agreed expectations.

---

# 18. Category Completion Checklist

- [ ] Explain what a requirement is.
- [ ] Distinguish business objectives, problems and requirements.
- [ ] Explain requirement gathering.
- [ ] Understand requirement-gathering techniques.
- [ ] Identify stakeholders and their responsibilities.
- [ ] Ask appropriate requirement questions.
- [ ] Understand root cause analysis.
- [ ] Explain the Five Whys technique.
- [ ] Distinguish business requirements.
- [ ] Distinguish stakeholder requirements.
- [ ] Distinguish functional requirements.
- [ ] Distinguish non-functional requirements.
- [ ] Understand technical and data requirements.
- [ ] Understand requirement documentation.
- [ ] Understand BRD and SRS.
- [ ] Prioritize requirements using MoSCoW.
- [ ] Distinguish scope, assumptions, constraints and dependencies.
- [ ] Define acceptance criteria.
- [ ] Understand SMART objectives.
- [ ] Understand requirement verification and validation.
- [ ] Understand stakeholder sign-off.
- [ ] Explain requirement traceability and RTM.
- [ ] Understand requirement change management.
- [ ] Explain how business requirements become data requirements.

---

# 19. Category Summary

The central principle of this category is:

**A Data Engineer must understand and validate what the business needs before deciding how to build the data solution.**

For LogiTrack, the request for a delivery performance report is only the starting point.

We must clarify business definitions, identify stakeholders, understand functional and non-functional expectations, identify required data and obtain approval.

Only then can we confidently move toward process analysis and source-system investigation.

## Next Category

**03 – Business Process Analysis**

We will study process mapping, process flows, business events, decision points, process bottlenecks, exception handling and how to identify data-generation points throughout the LogiTrack business lifecycle.