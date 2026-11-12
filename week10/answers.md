# INFOMAN1 — Week 9 Lab Answers

Name:John Russel Gacayan
Student ID:2510790
GitHub repo: https://github.com/<johnrusselgacayan-cell>/infoman1
Date submitted:

## Task 1 — INNER JOIN Basics

**Approach / explanation:**
_[Write 2–4 sentences describing how you solved this task.]_
I inserted the Scientific Calculator and Compass into the products table using explicit column names. I used SELECT queries to verify that both products were inserted successfully.
**Code / query used (if applicable):**
```sql
-- week10_lab.sql, Task 1.
```

**Evidence (screenshot filename, output, or file reference in this folder):**
_[e.g. `task1_output.png`, or paste console/query output here.]_
task1a.png
task1b.png
task1c.png
**Reflection question:**
_[Why does an INNER JOIN hide students who never ordered, and when is that exactly the behavior a sales report wants?]_
A duplicate SKU should be rejected after the UNIQUE constraint is added because each product must have a unique SKU.
## Task 2 — Finding Missing Relationships

**Approach / explanation:**
_[Write 2–4 sentences describing how you solved this task.]_
I previewed the Calculator and Eraser records using SELECT before making changes. I updated the Calculator price to 875.00 and deleted the Eraser using its product ID. I then used SELECT queries to verify the changes.
**Code / query used (if applicable):**
```sql
-- week10_lab.sql, Task 2.
```

**Evidence (screenshot filename, output, or file reference in this folder):**
_[e.g. `task2_output.png`, or paste console/query output here.]_
task2a.png
task2b.png
task2c.png
task2d.png
**Reflection question:**
_[What does NULL mean in the unmatched columns of a LEFT JOIN, and why must you test it with IS NULL instead of equals?]_
Without WHERE, UPDATE would change the price of every product, while DELETE would remove all records from the products table.
## Task 3 — Four-Table Canteen Report

**Approach / explanation:**
_[Write 2–4 sentences describing how you solved this task.]_
I used a SELF JOIN to display employees and their managers. I used LEFT JOIN so Lea Ramos would still appear even though she has no manager. I also used CROSS JOIN to generate all nine combinations of the three colors and three sizes.
**Code / query used (if applicable):**
```sql
-- week10_lab.sql, Task 3.
```

**Evidence (screenshot filename, output, or file reference in this folder):**
_[e.g. `task3_output.png`, or paste console/query output here.]_
task3a.png
task3b.png
task3c.png
**Reflection question:**
_[Why does each JOIN in a multi-table chain need its own ON condition, and what goes wrong when two joins share one?]_
A CROSS JOIN can generate product variants, such as products with different colors and sizes. It must be intentional because an accidental CROSS JOIN can multiply rows unexpectedly.
## Task 4 — Aliases, Filters, and the Silent Inner Join

**Approach / explanation:**
_[Write 2–4 sentences describing how you solved this task.]_
I added a contact_number column to products using ALTER TABLE. I applied NOT NULL to product_name, UNIQUE to sku, and CHECK (price > 0) to price. I tested valid and invalid INSERT statements to check whether the database enforced the constraints.
**Code / query used (if applicable):**
```sql
-- week10_lab.sql, Task 4.
```

**Evidence (screenshot filename, output, or file reference in this folder):**
_[e.g. `task4_output.png`, or paste console/query output here.]_
task4a.png
task4b.png
task4c.png
task4d.png
**Reflection question:**
_[Why does adding WHERE on the right-side table remove the NULL rows a LEFT JOIN just preserved, and where should that rule live instead?]_

## Task 5 — Reflection

**Approach / explanation:**
_[Write 2–4 sentences describing how you solved this task.]_
In a campus bookstore, application-level checks and database-level constraints are both important. Application checks can explain errors to staff before a form is submitted, while database constraints protect stored data even when changes come from other programs.

For example, the application can warn staff that a product price must be positive, while the database CHECK constraint rejects a price of zero or less. The UNIQUE constraint also prevents two products from using the same SKU.

One mistake to avoid is running UPDATE without a WHERE clause. This could change every product's price instead of only the Calculator's price. The symptom would be multiple products showing the same unintended price. To prevent this, I would preview the target row using SELECT, update it using its product_id, and verify the result afterward. Application checks improve usability, while database constraints provide consistent protection for the stored records.
**Code / query used (if applicable):**
```sql
-- paste your SQL (or Java/JDBC, for Week 13+) here
```

**Evidence (screenshot filename, output, or file reference in this folder):**
_[e.g. `task5_reflection.txt`, or paste your 150–200 word reflection here.]_

**Reflection question:**
_[Which join would you choose for an "all students including non-buyers" roster versus a "completed sales only" report, and what single symptom would tell you that you picked the wrong one?]_

## Self-Check

- [ ] All tasks committed with individual, meaningful commit messages
- [ ] All files placed inside `week9/`
- [ ] This file completed and renamed `answers.md`
- [ ] Repository link pasted into Moodle (no files uploaded)
