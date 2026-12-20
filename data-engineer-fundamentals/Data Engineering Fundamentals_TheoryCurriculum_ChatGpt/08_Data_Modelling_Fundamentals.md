# 08 – Data Modelling Fundamentals

## 1. Learning Objectives

By the end of this category, you should be able to:

- Explain what data modelling is and why data engineers need it.
- Understand conceptual, logical, and physical data models.
- Identify entities, attributes, relationships, identifiers, and keys.
- Understand relationship cardinality and optionality.
- Read and interpret Entity Relationship Diagrams (ERDs).
- Identify business rules and functional dependencies.
- Understand normalization as a data modelling consideration.
- Understand how a data model evolves from business requirements to a technical design.
- Design a foundational operational data model for the LogiTrack business.
- Explain data modelling decisions in technical interviews.

**Important scope:** This category focuses on foundational data modelling. It does not create physical database tables, execute SQL DDL, or implement pipelines. Analytical modelling techniques will be covered separately in Category 09.

---

# 2. What Is Data Modelling?

## 2.1 Simple Definition

Data modelling is the process of identifying, organizing, and defining how business data should be structured and how different pieces of data relate to one another.

In simple words:

**Data modelling is deciding what data we need, how to organize it, and how different data elements connect.**

Imagine LogiTrack manages thousands of shipments.

It needs to store information about:

- Customers
- Shipments
- Warehouses
- Delivery partners
- Shipment locations
- Shipment status events
- Payments

If all this information is stored without a clear structure, the system can develop duplicate records, inconsistent information, and confusing relationships.

Data modelling gives us a structured way to organize this information.

## 2.2 Why Do We Need Data Modelling?

Consider a shipment record:

| Shipment ID | Customer Name | Customer Phone | Warehouse | Delivery Partner |
|---|---|---|---|---|
| SH1001 | ABC Retail | 9876543210 | Hyderabad WH | FastMove |
| SH1002 | ABC Retail | 9876543210 | Hyderabad WH | FastMove |
| SH1003 | XYZ Stores | 9123456780 | Chennai WH | QuickShip |

At first, this structure looks reasonable.

But imagine that ABC Retail creates 10,000 shipments.

The customer name and phone number are repeated across thousands of records.

This creates several problems:

1. The same customer information is stored repeatedly.
2. Updating a phone number requires updating many records.
3. Some records may have the new phone number while others retain the old one.
4. It becomes difficult to maintain customer information consistently.
5. Relationships between business entities are not clearly represented.

Data modelling helps us identify separate business entities and define their relationships.

For example:

- Customer information belongs to a Customer entity.
- Shipment information belongs to a Shipment entity.
- A shipment references the customer who created it.

## 2.3 Business Analogy

Think about organizing a hospital.

A hospital maintains separate information about:

- Patients
- Doctors
- Appointments
- Departments
- Prescriptions

A patient can have multiple appointments. A doctor can attend multiple appointments.

Instead of storing every detail repeatedly in one large document, the hospital organizes information into related structures.

Data modelling applies the same principle to business data.

## 2.4 Data Engineer's Responsibility

A data engineer should understand:

- What business entities exist.
- What attributes describe those entities.
- How entities are related.
- What uniquely identifies each record.
- What business rules must be preserved.
- What data structure supports the required processing and reporting.

A data engineer does not simply copy source columns into destination tables without understanding their meaning.

## 2.5 Advantages and Limitations

**Advantages**

- Improves data organization.
- Reduces unnecessary duplication.
- Makes relationships understandable.
- Supports data integrity.
- Helps developers and business teams communicate.
- Provides a foundation for database and analytical design.

**Limitations and trade-offs**

- Requires time and business understanding.
- Models may become outdated as business processes change.
- A model that is too complicated can make implementation difficult.
- Different workloads may require different models.

**When to use it:** Whenever a system, database, data warehouse, or data platform needs a clear structure for storing and relating information.

---

# 3. Core Components of a Data Model

The four foundational components are:

1. Entity
2. Attribute
3. Relationship
4. Identifier

## 3.1 Entity

An entity represents a real-world business object, concept, or event about which we want to store information.

LogiTrack examples:

- Customer
- Shipment
- Warehouse
- Delivery Partner
- Shipment Event
- Payment

Think of an entity as something the business wants to track independently.

| Business requirement | Possible entity |
|---|---|
| Track registered customers | Customer |
| Track every shipment | Shipment |
| Track warehouse facilities | Warehouse |
| Track delivery companies | Delivery Partner |
| Track shipment status changes | Shipment Event |
| Track shipment payments | Payment |

**Why does an entity matter?**

It helps separate different business concepts instead of mixing unrelated information into one structure.

**Common mistake:** Treating every column as an entity. A customer's name is an attribute, not normally an independent entity in this model.

## 3.2 Attribute

An attribute describes an entity.

For example, the Customer entity may have:

| Entity | Attributes |
|---|---|
| Customer | Customer_ID |
| Customer | Customer_Name |
| Customer | Email |
| Customer | Phone |
| Customer | Registration_Date |

The Shipment entity may have:

| Entity | Attributes |
|---|---|
| Shipment | Shipment_ID |
| Shipment | Customer_ID |
| Shipment | Origin_Warehouse_ID |
| Shipment | Destination_Location_ID |
| Shipment | Created_Timestamp |
| Shipment | Current_Status |

**Simple analogy:** If an entity is a person, attributes are details such as name, age, and phone number.

**Why do attributes matter?**

They describe what information the business needs to maintain about each entity.

**Common mistake:** Adding attributes without confirming their business meaning, ownership, or expected format.

## 3.3 Relationship

A relationship describes how two or more entities are connected.

For example:

- A Customer creates Shipments.
- A Warehouse dispatches Shipments.
- A Delivery Partner handles Shipments.
- A Shipment has Shipment Events.

A relationship should represent an actual business rule, not just a technical connection.

## 3.4 Identifier

An identifier distinguishes one instance of an entity from another.

For example:

| Customer_ID | Customer_Name |
|---|---|
| C101 | ABC Retail |
| C102 | ABC Retail |
| C103 | XYZ Stores |

Although two customers have the same name, their Customer_ID values distinguish them.

Identifiers are important because names, phone numbers, and other descriptive values may change or may not be unique.

---

# 4. Types of Data Models

Data models are commonly developed at three levels:

1. Conceptual data model
2. Logical data model
3. Physical data model

These models represent different levels of detail.

## 4.1 Conceptual Data Model

### Meaning

A conceptual data model gives a high-level view of the major business entities and their relationships.

It focuses on business understanding rather than database implementation.

### LogiTrack Example

The conceptual model identifies:

- Customer
- Shipment
- Warehouse
- Delivery Partner
- Shipment Event
- Payment

It also identifies relationships such as:

- A Customer creates Shipments.
- A Shipment has Shipment Events.
- A Warehouse is associated with Shipments.
- A Delivery Partner handles Shipments.

At this stage, we do not need to define every column, database data type, or physical constraint.

### Why is it needed?

- Helps business stakeholders understand the data structure.
- Confirms the important business entities.
- Identifies missing business concepts.
- Provides a starting point for detailed modelling.

### Advantages

- Easy for business teams to understand.
- Focuses on business meaning.
- Avoids premature technical decisions.

### Limitations

- Does not provide enough detail for database implementation.
- Does not define detailed attributes or data types.

**Interview importance:** Be prepared to explain why a conceptual model is created before detailed technical design.

## 4.2 Logical Data Model

### Meaning

A logical data model describes the entities, attributes, identifiers, and relationships in greater detail.

It focuses on the logical organization of data, independently of a particular database platform.

### LogiTrack Example

Customer:

| Attribute | Meaning |
|---|---|
| Customer_ID | Unique customer identifier |
| Customer_Name | Customer's business name |
| Email | Customer email |
| Phone | Customer contact number |

Shipment:

| Attribute | Meaning |
|---|---|
| Shipment_ID | Unique shipment identifier |
| Customer_ID | Customer associated with shipment |
| Origin_Warehouse_ID | Dispatch warehouse |
| Destination_Location_ID | Destination location |
| Created_Timestamp | Shipment creation time |
| Current_Status | Current business status |

The logical model also defines that Customer_ID in Shipment references the Customer entity.

### Why is it needed?

- Defines the detailed business structure.
- Identifies keys and relationships.
- Helps validate business rules.
- Provides a clear design before selecting physical implementation details.

### Advantages

- More detailed than a conceptual model.
- Supports data validation and design reviews.
- Can be adapted to different database technologies.

### Limitations

- May not include database-specific implementation decisions.
- Requires more detailed business and data understanding.

## 4.3 Physical Data Model

### Meaning

A physical data model describes how the logical design will be implemented in a particular database or storage technology.

It can include:

- Physical table names.
- Column names.
- Data types.
- Primary key and foreign key implementation.
- Nullability.
- Constraints.
- Indexes.
- Partitioning and storage considerations.

### LogiTrack Example

The logical model says that Shipment has a Shipment_ID attribute.

The physical model decides how Shipment_ID is represented in a selected database, including its physical data type and constraints.

We are not implementing that physical structure in this category.

### Why is it needed?

- Translates logical design into an implementable structure.
- Helps developers understand database requirements.
- Supports performance and storage decisions.

### Advantages

- Implementation-ready.
- Database-specific.
- Supports technical optimization.

### Limitations

- More dependent on a particular technology.
- May need changes when the database platform changes.

## 4.4 Comparison

| Aspect | Conceptual | Logical | Physical |
|---|---|---|---|
| Main focus | Business concepts | Data structure | Technical implementation |
| Audience | Business and technical teams | Analysts, architects, engineers | Developers and DB engineers |
| Entities | Yes | Yes | Represented through tables or equivalent structures |
| Attributes | Usually limited | Detailed | Detailed |
| Relationships | High-level | Detailed | Implemented technically |
| Data types | Usually no | Technology-independent types may be defined | Platform-specific types |
| Database-specific | No | Generally no | Yes |
| Main purpose | Understand business data | Design logical structure | Implement the design |

**Remember:**

- Conceptual = What business things exist?
- Logical = What information describes them and how are they related?
- Physical = How will we implement them technically?

**Common mistake:** Assuming that conceptual, logical, and physical models are three unrelated models. They are different levels of detail describing the same business data requirements.

---

# 5. Relationship Cardinality

Cardinality describes how many instances of one entity can be associated with instances of another entity.

The most common relationship types are:

- One-to-One (1:1)
- One-to-Many (1:M)
- Many-to-One (M:1)
- Many-to-Many (M:N)

## 5.1 One-to-One (1:1)

One record in Entity A is associated with at most one record in Entity B, and vice versa.

### Example

Suppose LogiTrack maintains a separate Shipment Insurance Policy record.

A shipment can have one insurance policy, and each policy belongs to one shipment.

Conceptually:

Customer-independent Shipment — Shipment Insurance Policy

**Business rule:** Each shipment can have at most one insurance policy, and each insurance policy belongs to exactly one shipment.

### Why use it?

- Separates information with a distinct lifecycle.
- Supports optional or sensitive details.
- Can help organize entities with different responsibilities.

### Limitation

Sometimes splitting one entity into two creates unnecessary complexity.

Do not create a 1:1 relationship without a meaningful business or technical reason.

## 5.2 One-to-Many (1:M)

One record in Entity A can be associated with multiple records in Entity B.

### Example

One customer can create many shipments.

<pre>
Customer
   |
   | 1
   |
   |----< Many
          |
       Shipment
</pre>

Example:

| Customer_ID | Customer_Name |
|---|---|
| C101 | ABC Retail |
| C102 | XYZ Stores |

| Shipment_ID | Customer_ID |
|---|---|
| SH1001 | C101 |
| SH1002 | C101 |
| SH1003 | C102 |

Customer C101 has two shipments.

### Why is it important?

This relationship is extremely common in business systems.

Examples:

- One customer has many orders.
- One department has many employees.
- One warehouse handles many shipments.
- One shipment has many shipment events.

### Technical consideration

In a relational model, the foreign key is normally placed on the many side.

For example, Customer_ID is included in Shipment as a reference to Customer.

## 5.3 Many-to-One (M:1)

Many-to-One is the reverse perspective of One-to-Many.

For example:

- Many shipments belong to one customer.
- Many shipments can originate from one warehouse.

The relationship is the same; only the direction of description changes.

## 5.4 Many-to-Many (M:N)

Many records in Entity A can be associated with many records in Entity B.

### Example

Suppose a shipment can pass through multiple warehouses, and a warehouse can handle many shipments.

A shipment may visit Hyderabad, Bengaluru, and Chennai warehouses.

Each warehouse may handle thousands of shipments.

This is a many-to-many relationship.

<pre>
Shipment              Warehouse
    |                     |
    | Many                | Many
    |                     |
    +------ Relationship -+
</pre>

### Why does it need special treatment?

In a relational model, a many-to-many relationship is generally represented through an associative entity, also called a junction or bridge entity.

For LogiTrack, we can introduce:

**Shipment_Warehouse_Visit**

| Attribute | Meaning |
|---|---|
| Shipment_ID | Shipment reference |
| Warehouse_ID | Warehouse reference |
| Visit_Sequence | Order of the warehouse visit |
| Arrival_Timestamp | Arrival time |
| Departure_Timestamp | Departure time |

Now:

- One Shipment can have many Warehouse Visits.
- One Warehouse can appear in many Warehouse Visits.

The associative entity resolves the many-to-many relationship into two one-to-many relationships.

### Advantages

- Represents the relationship explicitly.
- Allows attributes about the relationship itself.
- Supports more detailed business history.

### Common mistake

Trying to store multiple Warehouse_ID values in one ordinary relational column.

A relationship with its own business information often deserves its own entity.

---

# 6. Relationship Optionality

Cardinality answers how many records can be related.

Optionality answers whether the relationship is mandatory or optional.

Consider a shipment and a delivery partner.

Business rule A:

- Every shipment must have a delivery partner.

Business rule B:

- A shipment may initially be created without a delivery partner.
- A delivery partner is assigned later.

These rules lead to different designs.

## 6.1 Mandatory Relationship

A relationship is mandatory when the business rule requires the relationship to exist.

Example:

Every Shipment must belong to a Customer.

A shipment without a customer is invalid according to this rule.

## 6.2 Optional Relationship

A relationship is optional when an entity can exist without a related record.

Example:

A shipment can be created before a delivery partner is assigned.

The Delivery Partner relationship is optional at that stage.

## 6.3 Cardinality and Optionality Together

A useful way to express relationships is by combining minimum and maximum participation.

| Business rule | Minimum | Maximum |
|---|---:|---:|
| A shipment must have one customer | 1 | 1 |
| A customer may create many shipments | 0 | Many |
| A shipment may have one assigned delivery partner | 0 | 1 |
| A shipment must have one or more shipment events after tracking begins | 1 | Many |

The exact minimum and maximum depend on business requirements.

**Important:** Do not assume that every shipment must have an event immediately when it is created. Confirm the process lifecycle first.

## 6.4 Why Optionality Matters

- Helps identify valid and invalid records.
- Influences nullability and constraints in physical design.
- Makes business rules explicit.
- Helps data engineers understand incomplete relationships.

**Interview point:** Cardinality and optionality are related but different. Cardinality defines the number of possible related records; optionality defines whether participation is required.

---

# 7. Entity Relationship Diagrams (ERDs)

## 7.1 What Is an ERD?

An Entity Relationship Diagram is a visual representation of entities and their relationships.

It helps people understand how business data is organized.

An ERD commonly shows:

- Entities.
- Attributes.
- Primary identifiers.
- Foreign-key relationships.
- Cardinality.
- Optionality.

## 7.2 Why Do We Use ERDs?

Imagine explaining the complete LogiTrack data structure through a long paragraph.

It would be difficult to understand.

An ERD provides a visual representation of the same structure.

It is useful for:

- Business discussions.
- Database design.
- Technical reviews.
- Data mapping.
- Development handovers.
- Identifying missing relationships.

## 7.3 Example: LogiTrack Relationship Overview

<pre>
Customer
   |
   | 1
   |
   | Many
Shipment
   |
   | 1
   |----------------------|
   |                      |
   | Many                 | Many
Shipment_Event       Shipment_Warehouse_Visit
                          |
                          |
                    Warehouse

Shipment
   |
   | Many
   |
   | 1
Delivery_Partner
</pre>

This is a simplified conceptual representation, not a complete physical database design.

It illustrates:

- One customer can create many shipments.
- One shipment can have many events.
- One shipment can have many warehouse visits.
- One warehouse can appear in many warehouse visits.
- Many shipments may be handled by one delivery partner.

## 7.4 Common ERD Notations

Different modelling tools use different notations.

Two commonly encountered styles are:

**Chen notation**

- Rectangles represent entities.
- Ovals represent attributes.
- Diamonds represent relationships.

**Crow's Foot notation**

- Boxes represent entities.
- Lines represent relationships.
- Crow's-foot symbols represent many.
- Circles and bars can represent optionality and mandatory participation.

You do not need to memorize every visual symbol immediately. Focus first on correctly interpreting the business relationship.

## 7.5 Common ERD Mistakes

- Missing relationships.
- Incorrect cardinality.
- Confusing attributes with entities.
- Omitting identifiers.
- Creating relationships without business justification.
- Failing to represent historical events.
- Assuming optional relationships are mandatory.

---

# 8. Keys and Identifiers in Data Modelling

A key helps identify records and establish relationships between entities.

Detailed database key concepts were introduced in Category 05. Here, we focus on how key decisions affect the model.

## 8.1 Primary Key

A primary key uniquely identifies an entity instance.

Example:

Customer_ID uniquely identifies a customer.

A primary key should:

- Uniquely identify each record.
- Not be null.
- Remain stable enough to serve as an identifier.

## 8.2 Foreign Key

A foreign key represents a reference to another entity's key.

Example:

Shipment.Customer_ID references Customer.Customer_ID.

This establishes the relationship between Shipment and Customer.

## 8.3 Natural Key

A natural key is derived from a meaningful business attribute.

Possible examples:

- A business registration number.
- A government-issued business identifier.
- A shipment tracking number, if the business guarantees its uniqueness and stability.

### Advantages

- Has business meaning.
- Can be useful for matching source records.
- May already exist in operational systems.

### Limitations

- May change.
- May be reused.
- May not be globally unique across multiple source systems.
- Can contain business-specific formatting.

## 8.4 Surrogate Key

A surrogate key is an identifier created for technical identification rather