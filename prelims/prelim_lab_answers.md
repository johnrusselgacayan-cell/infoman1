# INFOMAN1 — Prelim Lab Exam Answers

## Task 1 — Conceptual ERD
The conceptual ERD contains the four core entities: Member, Tool, Certification, and Storage Location. The conceptual relationships are:
- Member borrows Tool (M:N)
- Member completes Certification (M:N), with completion_date
- Tool requires Certification (M:N)
- Tool is stored in Storage Location (many-to-one)

The M:N relationships are intentionally not resolved at the conceptual level.

## Task 2 — Logical ERD and Relational Schema

The M:N relationships are resolved using junction tables.

```text
Member(<u>member_id</u>, name, phone, membership_start_date)

StorageLocation(<u>location_code</u>, description)

Tool(<u>tool_id</u>, name, category, purchase_date, location_code [FK])

Certification(<u>certification_id</u>, name)

Borrowing(<u>member_id</u> [FK], <u>tool_id</u> [FK], <u>borrow_date</u>, return_date)

MemberCertification(<u>member_id</u> [FK], <u>certification_id</u> [FK], completion_date)

ToolCertification(<u>tool_id</u> [FK], <u>certification_id</u> [FK])
```

## Task 3 — DDL Implementation
The database is `toolshare_prelim`. The DDL creates all seven tables with primary keys, foreign keys, and required NOT NULL constraints.

Data type choices:
1. `DATE` is used for membership, purchase, borrowing, return, and certification completion dates because these values represent calendar dates.
2. `VARCHAR` is used for names, phone numbers, categories, location codes, and descriptions because these are variable-length text values. Phone numbers are stored as text because they are contact values, not quantities.
3. `INT` is used for member, tool, and certification IDs because they are numeric identifiers.

## Task 4 — Sample Data Queries
The Task 4 SQL file contains five SELECT statements with WHERE filters:
1. Power Tools category
2. Members who joined after January 1, 2025
3. Current loans where return_date IS NULL
4. Borrowing records for one member ID
5. Tools purchased before January 1, 2024

## Task 5 — Debug Mismatch

### Broken query

```sql
SELECT borrow_date, return_date
FROM Borrowing
WHERE member_name = 'Maria Santos';
```

The query is incorrect because `Borrowing` has no `member_name` column. The member's name is stored in `Member`, while `Borrowing` stores `member_id` as a foreign key.

### Correct query 1 — find Maria Santos' ID

```sql
SELECT member_id, name
FROM Member
WHERE name = 'Maria Santos';
```

### Correct query 2 — find Maria Santos' borrowing records

Use the `member_id` returned by the first query:

```sql
SELECT borrow_date, return_date
FROM Borrowing
WHERE member_id = <Maria_Santos_member_id>;
```

If the returned ID is `1`, for example:

```sql
SELECT borrow_date, return_date
FROM Borrowing
WHERE member_id = 1;
```

This demonstrates the Week 5 use of `SELECT` and `WHERE`, while also applying the relational design and foreign-key structure from Weeks 3 and 4.

## Task 6 — Video Walkthrough
Record the walkthrough separately. It should show Tasks 1–5, including the ERDs, relational schema, live MySQL database, SHOW TABLES, DESCRIBE output, the five Task 4 queries and results, and the Task 5 broken and corrected queries.
