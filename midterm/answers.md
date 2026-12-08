# INFOMAN1 — Midterm Practical Assessment: Answer Document

**Name:** John Russel Gacayan 
**Student ID:** 2510790
**Repository URL:** ________________________________________  
**Date Submitted:** ________________________________________

---

## Task 1: Normalization Audit & 3NF Decomposition

### Approach
<!-- Describe how you inspected the flat table and decided on the decomposition order -->
I inspected the event_booking_flat table and identified repeated organizer and venue information, partial dependencies, and the multi-valued speaker_list column. I used the composite primary key (booking_id, session_code) to identify the dependencies. I then separated the data into different tables to achieve 1NF, 2NF, and 3NF while preserving the relationships.


### 1. Data Anomalies in `event_booking_flat`
<!-- Identify and explain at least one real example of each anomaly in the provided flat table -->

- **Update Anomaly:**
  The venue V-METRO has the same venue name, city, and capacity in multiple records, such as booking 101 and booking 103. If its capacity changes, multiple rows must be updated. If only one row is updated, inconsistent data will occur.
- **Insertion Anomaly:**
  A new venue such as V-CAMPUS cannot be inserted into the flat table without creating a booking record because booking_id and session_code are required. This prevents EventHub from registering venues that do not yet have bookings.
- **Deletion Anomaly:**
  If booking 105 is deleted, the event Health Informatics 2025 and its associated venue details may be lost if no other booking references them. This is because event and venue information are stored together with booking data.

### 2. Functional Dependencies
<!-- List all functional dependencies identified in the flat dataset -->
- `... -> ...`
(booking_id, session_code) -> booking_date, organizer_id, event_title, venue_code, ticket_category, ticket_price, tickets_booked, speaker_list

booking_id -> booking_date, organizer_id, event_title, venue_code

organizer_id -> organizer_name, organizer_email

venue_code -> venue_name, venue_city, venue_capacity

(booking_id, session_code) -> ticket_category, ticket_price, tickets_booked

(booking_id, session_code) -> speaker_list (in the original flat table)

### 3. Normalization Progression
<!-- Detail each step from unnormalized flat table to 1NF, 2NF, and 3NF -->

- **First Normal Form (1NF)** (include how speakers become atomic rows):
  I removed the comma-separated speaker names from speaker_list and stored each speaker as an individual record in the Speakers table. I created the Session_Speakers junction table to connect sessions and speakers. Each field now contains only one atomic value.
- **Second Normal Form (2NF):**
  I removed partial dependencies from the composite primary key (booking_id, session_code). Booking-level details such as booking_date, event_title, organizer_id, and venue_code were moved into the Events table. Session-specific attributes such as ticket_category, ticket_price, and tickets_booked remained in the Bookings table.
- **Third Normal Form (3NF):**
  I removed transitive dependencies by separating organizer details into the Organizers table and venue details into the Venues table. Organizer name and email depend on organizer_id, while venue name, city, and capacity depend on venue_code. All non-key attributes now depend directly on their respective primary keys.

### 4. Final Relational Schema Notation
<!-- Provide the complete relational schema in standard notation: TableName(<u>pk</u>, attr1, attr2, fk_col [FK]) -->
Organizers(<u>organizer_id</u>, organizer_name, organizer_email)

Venues(<u>venue_code</u>, venue_name, venue_city, venue_capacity)

Events(<u>booking_id</u>, booking_date, event_title, organizer_id [FK], venue_code [FK])

Bookings(<u>booking_id [PK, FK]</u>, <u>session_code [PK]</u>, ticket_category, ticket_price, tickets_booked)

Speakers(<u>speaker_id</u>, speaker_name)

Session_Speakers(<u>booking_id [PK, FK]</u>, <u>session_code [PK, FK]</u>, <u>speaker_id [PK, FK]</u>)
```
```

### Evidence
<!-- Reference the rows of the seed data that demonstrate each anomaly -->
Update Anomaly: Rows 101 and 103 both contain V-METRO, Metro Tech Auditorium, Quezon City, and capacity 300.

Insertion Anomaly: The flat table requires booking_id and session_code, so V-CAMPUS cannot be registered without a booking.

Deletion Anomaly: Row 105 contains Health Informatics 2025 and V-PARK details. Deleting the row could remove the only booking reference to that event.

Multi-valued Attribute: Row 101, session SESS-A1, contains Dr. Perez, Engr. Cruz in speaker_list.

Partial Dependency: booking_id 101 is repeated for sessions SESS-A1 and SESS-A2, while booking date, event title, organizer, and venue remain the same.


### Reflection
Why does the many-to-many relationship between sessions and speakers require a junction table instead of another column?
The many-to-many relationship between sessions and speakers requires a junction table because one session can have multiple speakers and one speaker can participate in multiple sessions. A single speaker column would only store one speaker, while adding multiple speaker columns would create redundancy and limit the number of speakers. The Session_Speakers table allows each speaker-session relationship to be stored as a separate row and maintains data consistency using foreign keys.


---

## Task 2: DDL Implementation with Constraints

### Approach
<!-- Explain your data type choices and constraint definitions (PRIMARY KEY, FOREIGN KEY, NOT NULL, UNIQUE, DEFAULT, CHECK) -->

I used appropriate data types for each column, such as INT for IDs, VARCHAR for names and descriptions, DATE for booking dates, and DECIMAL for ticket prices. I used PRIMARY KEY to uniquely identify records and FOREIGN KEY to connect related tables. NOT NULL ensures required fields are not empty, UNIQUE prevents duplicate organizer emails and speaker names, DEFAULT provides automatic values for booking status and timestamp, and CHECK prevents invalid venue capacities and negative ticket prices.

### Code / Query Used
<!-- Paste or summarize your DDL (full script is in task2_schema_ddl.sql) -->

```USE eventhub_midterm;

CREATE TABLE Organizers (
    organizer_id INT PRIMARY KEY,
    organizer_name VARCHAR(100) NOT NULL,
    organizer_email VARCHAR(150) UNIQUE NOT NULL
);

CREATE TABLE Venues (
    venue_code VARCHAR(20) PRIMARY KEY,
    venue_name VARCHAR(150) NOT NULL,
    venue_city VARCHAR(100) NOT NULL,
    venue_capacity INT NOT NULL CHECK (venue_capacity > 0)
);

CREATE TABLE Events (
    booking_id INT PRIMARY KEY,
    booking_date DATE NOT NULL,
    event_title VARCHAR(150) NOT NULL,
    organizer_id INT NOT NULL,
    venue_code VARCHAR(20) NOT NULL,
    FOREIGN KEY (organizer_id) REFERENCES Organizers(organizer_id),
    FOREIGN KEY (venue_code) REFERENCES Venues(venue_code)
);

CREATE TABLE Bookings (
    booking_id INT,
    session_code VARCHAR(20),
    ticket_category VARCHAR(50) NOT NULL,
    ticket_price DECIMAL(10,2) NOT NULL CHECK (ticket_price >= 0),
    tickets_booked INT NOT NULL,
    booking_status VARCHAR(30) DEFAULT 'CONFIRMED',
    booking_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (booking_id, session_code),
    FOREIGN KEY (booking_id) REFERENCES Events(booking_id)
);

CREATE TABLE Speakers (
    speaker_id INT AUTO_INCREMENT PRIMARY KEY,
    speaker_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Session_Speakers (
    booking_id INT,
    session_code VARCHAR(20),
    speaker_id INT,
    PRIMARY KEY (booking_id, session_code, speaker_id),
    FOREIGN KEY (booking_id, session_code)
        REFERENCES Bookings(booking_id, session_code),
    FOREIGN KEY (speaker_id)
        REFERENCES Speakers(speaker_id)
);
```

### Evidence: Table Verification (SHOW TABLES / DESCRIBE)
<!-- Paste the verification output of your tables -->

```SHOW TABLES;

DESCRIBE Organizers;
DESCRIBE Venues;
DESCRIBE Events;
DESCRIBE Bookings;
DESCRIBE Speakers;
DESCRIBE Session_Speakers;
```

### Reflection
Which table in your schema needed a composite primary key, and why?
The Bookings table needed a composite primary key using booking_id and session_code because one event can have multiple sessions. Together, these two columns uniquely identify each booking session and prevent duplicate session records within the same event. The Session_Speakers table also uses a composite primary key because it connects booking sessions with speakers and prevents duplicate speaker assignments.


---

## Task 3: Data Migration & Safe DML Operations

### Approach
<!-- Explain how you moved data from event_booking_flat into your 3NF tables without data loss, including how speaker names were split -->
I transferred the data from event_booking_flat into the six normalized tables while maintaining the relationships between records. I inserted Organizers and Venues first, followed by Events and Bookings to satisfy the foreign key constraints.

For the speakers, I separated the speaker names from the original comma-separated speaker_list. I inserted each unique speaker into the Speakers table only once, then connected them to their corresponding booking sessions using the Session_Speakers table. This avoided duplicate speaker records and preserved the relationships.


### Code / Query Used
<!-- Paste or summarize your migration INSERT statements and the V-CAMPUS insert (full script is in task3_dml_operations.sql) -->

```Insert organizers
INSERT INTO Organizers VALUES
(1, 'Tech Forward PH', 'info@techforward.ph'),
(2, 'Green Earth Initiative', 'contact@greenearth.org'),
(3, 'Innovate Campus Lab', 'lead@innovatecampus.edu'),
(4, 'Digital Health Alliance', 'care@digitalhealth.ph');

-- Insert the additional V-CAMPUS venue
INSERT INTO Venues VALUES
('V-CAMPUS', 'University Amphitheater', 'Quezon City', 500);

-- Insert unique speakers
INSERT INTO Speakers (speaker_name) VALUES
('Dr. Perez'),
('Engr. Cruz'),
('Prof. Santos'),
('Ms. Lim'),
('Dr. Reyes'),
('Dr. Aquino'),
('Engr. Tan');

-- Link speakers to booking sessions
INSERT INTO Session_Speakers VALUES
(101, 'SESS-A1', 1),
(101, 'SESS-A1', 2),
(101, 'SESS-A2', 2),
(102, 'SESS-B1', 3),
(103, 'SESS-A1', 1),
(103, 'SESS-A1', 4),
(104, 'SESS-C1', 3),
(104, 'SESS-C1', 5),
(105, 'SESS-D1', 6),
(106, 'SESS-D2', 6),
(106, 'SESS-D2', 7);
```

### Safe Change Loop: 10% Ticket Price Increase
<!-- Document each of the 4 steps of the Safe Change Loop -->

- **Step 1 (Preview Rows):**
  ```SELECT *
FROM Bookings
WHERE ticket_price > 400.00;
  ```
- **Step 2 (Confirm Target Count):**
  SELECT COUNT(*) AS affected_rows
FROM Bookings
WHERE ticket_price > 400.00;
- **Step 3 (Execute UPDATE):**
  ```UPDATE Bookings
SET ticket_price = ticket_price * 1.10
WHERE ticket_price > 400.00;


  ```
- **Step 4 (Verify Changes):**
  ```SELECT *
FROM Bookings
ORDER BY booking_id, session_code;
  ```

### Safe Change Loop: DELETE of `V-TEMP`
- **Step 1 (Preview Rows):**
  ```SELECT *
FROM Venues
WHERE venue_code = 'V-TEMP';
  ```
- **Step 2 (Confirm Target Count):**
  SELECT COUNT(*) AS affected_rows
FROM Venues
WHERE venue_code = 'V-TEMP';
- **Step 3 (Execute DELETE):**
  ```DELETE FROM Venues
WHERE venue_code = 'V-TEMP';
  ```
- **Step 4 (Verify Changes):**
  ```SELECT *
FROM Venues
WHERE venue_code = 'V-TEMP';
  ```

### Evidence: Constraint Protection Verification
<!-- Show the query attempting to insert invalid data (negative ticket price) and the MySQL error response -->

- **Invalid SQL Statement:**
  ```INSERT INTO Bookings
(booking_id, session_code, ticket_category, ticket_price, tickets_booked)
VALUES
(101, 'TEST-NEG', 'Standard', -100.00, 1);
  ```
- **MySQL Error Message Received:**
  ```
  ERROR 3819 (HY000):
Check constraint 'bookings_chk_1' is violated.
  ```

### Reflection
Why is the `DELETE` targeted by primary key rather than by venue name?
The DELETE operation was targeted using the primary key venue_code instead of the venue name because the primary key uniquely identifies a specific venue. Venue names might be duplicated or changed, but the primary key provides a reliable way to target the correct record and avoid accidentally deleting other venues.


---

## Task 4: Filtering, Functions & Aggregate Analytics

### Approach
<!-- Explain how you chose filters, wildcards, and grouping columns -->
I used WHERE to filter records based on specific conditions, AND and OR to combine conditions, and parentheses to control logical precedence. I used CONCAT and DATEDIFF for string and date calculations. I used LIKE with wildcards to find matching city names. Finally, I used GROUP BY and aggregate functions to summarize ticket sales and revenue by ticket category.


### Query 1: Compound Logical Filtering with Precedence
**SQL Query:**
```SELECT
    b.booking_id,
    b.session_code,
    b.ticket_category,
    b.ticket_price,
    e.booking_date
FROM Bookings b
JOIN Events e ON b.booking_id = e.booking_id
WHERE e.booking_date BETWEEN '2025-04-10' AND '2025-04-20'
AND (b.ticket_category = 'VIP' OR b.ticket_price > 500);
```
**Output:**
```
+------------+--------------+-----------------+-------------+--------------+
| booking_id | session_code | ticket_category | ticket_price| booking_date |
+------------+--------------+-----------------+-------------+--------------+
|        101 | SESS-A1      | Standard        |      550.00| 2025-04-10   |
|        101 | SESS-A2      | VIP             |     1320.00| 2025-04-10   |
|        105 | SESS-D1      | VIP             |     1650.00| 2025-04-20   |
+------------+--------------+-----------------+-------------+--------------+
3 rows in set
```

### Query 2: Scalar String & Date Functions
**SQL Query:**
```SELECT
    e.booking_id,
    e.event_title,
    CONCAT(o.organizer_name, ' - ', o.organizer_email) AS organizer_contact,
    DATEDIFF('2025-05-01', e.booking_date) AS days_until_reference
FROM Events e
JOIN Organizers o ON e.organizer_id = o.organizer_id;
```
**Output:**
```
+------------+-----------------------------------+--------------------------------------------------+----------------------+
| booking_id | event_title                       | organizer_contact                                | days_until_reference |
+------------+-----------------------------------+--------------------------------------------------+----------------------+
|        101 | Modern Web & DB Summit             | Tech Forward PH - info@techforward.ph             |                   21 |
|        102 | Urban Ecology Seminar              | Green Earth Initiative - contact@greenearth.org  |                   19 |
|        103 | AI & Cloud Infrastructure          | Innovate Campus Lab - lead@innovatecampus.edu     |                   16 |
|        104 | Community Climate Action           | Green Earth Initiative - contact@greenearth.org  |                   13 |
|        105 | Health Informatics 2025            | Digital Health Alliance - care@digitalhealth.ph   |                   11 |
|        106 | Telemedicine Implementation        | Digital Health Alliance - care@digitalhealth.ph   |                    9 |
+------------+-----------------------------------+--------------------------------------------------+----------------------+
6 rows in set
```

### Query 3: Pattern Matching with LIKE Wildcards
**SQL Query:**
```SELECT *
FROM Venues
WHERE venue_city LIKE '%City'
OR venue_city LIKE 'M%';
```
**Output:**
```
+------------+--------------------------+-------------+----------------+
| venue_code | venue_name               | venue_city  | venue_capacity |
+------------+--------------------------+-------------+----------------+
| V-METRO    | Metro Tech Auditorium    | Quezon City |            300 |
| V-BAY      | Bayview Convention Hall  | Manila      |            150 |
| V-CAMPUS   | University Amphitheater  | Quezon City |            500 |
+------------+--------------------------+-------------+----------------+
3 rows in set
```

### Query 4: GROUP BY and HAVING Summary
**SQL Query:**
```SELECT
    ticket_category,
    SUM(tickets_booked) AS total_tickets,
    SUM(ticket_price * tickets_booked) AS total_revenue
FROM Bookings
GROUP BY ticket_category
HAVING SUM(tickets_booked) >= 5;
```
**Output:**
```
+-----------------+---------------+---------------+
| ticket_category | total_tickets | total_revenue |
+-----------------+---------------+---------------+
| Standard        |            18 |       8960.00 |
| Student         |            10 |       2500.00 |
+-----------------+---------------+---------------+
2 rows in set
```

### Reflection
Why does Query 4 filter with `HAVING` instead of `WHERE`?

Query 4 uses HAVING instead of WHERE because HAVING filters grouped results after GROUP BY. The condition uses SUM(tickets_booked), which is an aggregate function. WHERE filters individual records before grouping, while HAVING filters the calculated totals after grouping.

---

## Task 5: Multi-Table Joins & Outer Join Diagnostics

### Approach
<!-- Explain which tables you joined, in what order, and which keys you joined on -->
I joined the Bookings, Events, Organizers, and Venues tables using their related primary and foreign keys. I used booking_id to connect Bookings and Events, organizer_id to connect Events and Organizers, and venue_code to connect Events and Venues. I also used LEFT JOIN to identify venues without bookings and compared two queries to understand how WHERE and ON conditions affect outer joins.


### 1. Multi-Table INNER JOIN
**SQL Query:**
```SELECT
    b.booking_id,
    b.session_code,
    e.event_title,
    o.organizer_name,
    v.venue_name,
    b.ticket_category,
    b.ticket_price,
    b.tickets_booked
FROM Bookings b
INNER JOIN Events e ON b.booking_id = e.booking_id
INNER JOIN Organizers o ON e.organizer_id = o.organizer_id
INNER JOIN Venues v ON e.venue_code = v.venue_code;
```
**Output:**
```
7 rows in set (0.00 sec)
```

### 2. Finding Unbooked Venues (LEFT JOIN ... IS NULL)
**SQL Query:**
```SELECT
    v.venue_code,
    v.venue_name,
    e.event_title,
    b.session_code
FROM Venues v
LEFT JOIN Events e ON v.venue_code = e.venue_code
LEFT JOIN Bookings b ON e.booking_id = b.booking_id
WHERE b.booking_id IS NULL;
```
**Output:**
```
+------------+-------------------------+-------------+--------------+
| venue_code | venue_name              | event_title | session_code |
+------------+-------------------------+-------------+--------------+
| V-CAMPUS   | University Amphitheater | NULL        | NULL         |
+------------+-------------------------+-------------+--------------+
1 row in set
```

### 3. The "Silent Inner Join" Trap Comparison
- **Version A (Flawed WHERE filter):**
  ```SELECT
    v.venue_name,
    e.event_title,
    b.ticket_category
FROM Venues v
LEFT JOIN Events e ON v.venue_code = e.venue_code
LEFT JOIN Bookings b ON e.booking_id = b.booking_id
WHERE b.ticket_category = 'VIP';
  ```
  *Result / Behavior:*
  2 rows in set (0.00 sec)
- **Version B (Correct ON condition):**
  ```SELECT
    v.venue_name,
    e.event_title,
    b.ticket_category
FROM Venues v
LEFT JOIN Events e ON v.venue_code = e.venue_code
LEFT JOIN Bookings b
    ON e.booking_id = b.booking_id
    AND b.ticket_category = 'VIP';
  ```
  *Result / Behavior:*
  7 rows in set (0.00 sec)
- **Technical Explanation:**
  <!-- Why does moving the filter from ON to WHERE strip preserved NULL rows in an outer join? -->
  A LEFT JOIN preserves unmatched records from the left table by filling columns from the right table with NULL. When the VIP condition is placed in WHERE, rows with NULL ticket_category are removed because they do not satisfy the condition. Moving the VIP condition into ON allows the LEFT JOIN to preserve those unmatched records.

### Reflection
Why is `= NULL` the wrong way to find unbooked venues, and what is the correct test?

Using = NULL is incorrect because SQL uses three-valued logic when comparing NULL values. The correct way to find missing values is to use IS NULL. For example, WHERE b.booking_id IS NULL identifies venues without matching bookings.

---

## Task 6: Schema Evolution & Cross-Week Synthesis

### Approach
<!-- Explain how you added venue_status and why you chose the CHECK values -->

I used ALTER TABLE to add a new venue_status column to the Venues table. I selected ACTIVE, RENOVATION, and INACTIVE as the allowed values because they represent the possible operating conditions of a venue. I also used a CHECK constraint to prevent invalid status values and updated V-PARK using its primary key.

### 1. ALTER TABLE Statement & Status Constraint
```ALTER TABLE Venues
ADD COLUMN venue_status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE';

ALTER TABLE Venues
ADD CONSTRAINT chk_venue_status
CHECK (venue_status IN ('ACTIVE', 'RENOVATION', 'INACTIVE'));
```

### 2. Targeted Primary-Key UPDATE
```UPDATE Venues
SET venue_status = 'RENOVATION'
WHERE venue_code = 'V-PARK';

SELECT venue_code, venue_name, venue_status
FROM Venues;
```

### 3. Constraint Test (invalid status)
- **Invalid SQL Statement:**
  ```UPDATE Venues
SET venue_status = 'CLOSED'
WHERE venue_code = 'V-PARK';
  ```
- **MySQL Error Message Received:**
  ```
  ```

### 4. Integrated Synthesis Report Query
**SQL Query:**
```SELECT
    v.venue_name,
    v.venue_city,
    COUNT(b.booking_id) AS total_bookings,
    SUM(b.tickets_booked) AS total_attendees,
    ROUND(AVG(b.ticket_price), 2) AS average_ticket_price,
    SUM(b.ticket_price * b.tickets_booked) AS total_revenue
FROM Venues v
INNER JOIN Events e ON v.venue_code = e.venue_code
INNER JOIN Bookings b ON e.booking_id = b.booking_id
WHERE v.venue_status = 'ACTIVE'
GROUP BY v.venue_code, v.venue_name, v.venue_city
HAVING AVG(b.ticket_price) > 300
ORDER BY total_revenue DESC;
```
**Output:**
```
+-------------------------+-------------+----------------+-----------------+----------------------+---------------+
| venue_name              | venue_city  | total_bookings | total_attendees | average_ticket_price | total_revenue |
+-------------------------+-------------+----------------+-----------------+----------------------+---------------+
| Metro Tech Auditorium   | Quezon City |              3 |              16 |               706.67 |       7340.00 |
| Bayview Convention Hall | Manila      |              2 |               8 |               350.00 |       2800.00 |
+-------------------------+-------------+----------------+-----------------+----------------------+---------------+
2 rows in set
```

### Reflection
Why does adding `NOT NULL DEFAULT 'ACTIVE'` succeed on a table that already holds rows?

Adding NOT NULL DEFAULT 'ACTIVE' succeeds on a table that already contains rows because MySQL assigns the default value ACTIVE to existing records when the new column is added. This ensures that every row has a valid, non-NULL status.

---

## Task 7: Self-Review & Reflection

### Self-Audit Checklist
- [1] All three anomalies (update, insert, delete) clearly explained with examples
- [1 ] Schema systematically normalized from flat table $\rightarrow$ 1NF $\rightarrow$ 2NF $\rightarrow$ 3NF
- [1 ] Speakers modeled with a junction table
- [ 1] All primary keys underlined and foreign keys marked in schema notation
- [1 ] DDL created with `NOT NULL`, `UNIQUE`, `DEFAULT`, and `CHECK` constraints
- [1 ] 4-step Safe Change Loop followed for the `UPDATE` and the `DELETE`
- [1 ] Invalid insert correctly triggered and documented MySQL constraint error
- [ 1] Query 1 properly uses parentheses for `AND` / `OR` operator precedence
- [1 ] Query 4 properly uses `HAVING` instead of `WHERE` for aggregate filter
- [1 ] Outer join missing-record query uses `IS NULL` check
- [ 1] Silent inner join trap clearly explained with both query variations
- [ 1] `ALTER TABLE` successfully executed and invalid status rejected
- [1 ] Integrated synthesis report combines joins, aggregation, grouping, and ordering

### Concluding Reflection
1. What was the most significant challenge when decomposing the unnormalized flat table into 3NF, and how did separating entities improve data integrity?
   The most significant challenge was identifying the relationships and dependencies between organizers, venues, events, bookings, and speakers. Separating these entities into different tables reduced duplicate information and prevented update, insertion, and deletion anomalies. Using primary keys, foreign keys, and a junction table also helped maintain accurate relationships and data consistency.

2. What are the practical performance tradeoffs between keeping a single flat table versus querying multiple normalized tables using `JOIN`s in a high-traffic production environment?
A single flat table can make queries simpler and faster for some read operations because it requires fewer joins, but it creates duplicate data and makes updates more difficult. Normalized tables reduce redundancy and improve data integrity, but JOIN queries can require more processing. In a high-traffic system, proper indexing and query optimization help improve JOIN performance while keeping the database organized.
