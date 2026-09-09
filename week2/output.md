# INFOMAN1 – Week 2 Lab: Conceptual ERD Case Study
**Name:** [John Russel Gacayan]
**Student ID:** [2510790]
**Section:** [BSIT-II]

### Task 1 — Candidate Entities

1. **Customer** – This is an entity because the shop has many customers, and each customer may bring one or more cars for repair.

2. **Car** – This is an entity because each car has its own model, plate number, and color, and belongs to a customer.

3. **Mechanic** – This is an entity because the shop employs several mechanics, and each mechanic has a name and a specialty.

4. **Service Appointment** – This is an entity because each appointment represents a scheduled service and has its own date and repair note.

### Task 2 — Define Attributes per Entity

**1. Customer**

* Customer_ID (Primary Key) — Integer
* Name — String

**2. Car**

* Car_ID (Primary Key) — Integer
* Model — String
* Plate_Number — String
* Color — String

**3. Mechanic**

* Mechanic_ID (Primary Key) — Integer
* Name — String
* Specialty — String

**4. Service Appointment**

* Appointment_ID (Primary Key) — Integer
* Date — Date
* Repair_Note — String

### Task 3 — Identify and Classify Relationships

**1. Customer — owns — Car**
A customer can own one or more cars, while each car belongs to exactly one customer. Therefore, the relationship is **one-to-many (1:N)**.

**2. Car — has — Service Appointment**
A car can have many service appointments over time, while each service appointment is for one car. Therefore, the relationship is **one-to-many (1:N)**.

**3. Mechanic — works on — Service Appointment**
A mechanic can work on many service appointments, while each service appointment is handled by one mechanic. Therefore, the relationship is **one-to-many (1:N)**.

### Task 4 - Conceptual ERD

![Conceptual ERD](ERD.png)

The conceptual ERD shows the main entities, their attributes, and the relationships between customers, cars, mechanics, and service appointments.

