# INFOMAN1 — Week 9 Lab Answers

Name:John Russel Gacayan
Student ID:2510790
GitHub repo: https://github.com/<johnrusselgacayan-cell>/infoman1
Date submitted:

## Task 1 — INNER JOIN Basics

**Approach / explanation:**
_[Write 2–4 sentences describing how you solved this task.]_
I used INNER JOIN to connect the students table with the orders table using student_id. The query displays only students who have matching orders and sorts the results by order_id.
**Code / query used (if applicable):**
```sql
-- SELECT s.student_name, s.program, o.order_id, o.order_date
FROM students AS s
INNER JOIN orders AS o
    ON s.student_id = o.student_id
ORDER BY o.order_id;
```

**Evidence (screenshot filename, output, or file reference in this folder):**
_[e.g. `task1_output.png`, or paste console/query output here.]_
task1.png
**Reflection question:**
_[Why does an INNER JOIN hide students who never ordered, and when is that exactly the behavior a sales report wants?]_
INNER JOIN hides students who never ordered because they have no matching record in the orders table. This is useful for a sales report that only needs to show actual orders.
## Task 2 — Finding Missing Relationships

**Approach / explanation:**
_[Write 2–4 sentences describing how you solved this task.]_
I used LEFT JOIN to display all students, including those without orders. Then I added WHERE o.order_id IS NULL to find only students who never ordered.
**Code / query used (if applicable):**
```sql
-- -- Task 2(a)
SELECT s.student_name, s.program, o.order_id, o.order_date
FROM students AS s
LEFT JOIN orders AS o
    ON s.student_id = o.student_id
ORDER BY s.student_id;

-- Task 2(b)
SELECT s.student_name, s.program, o.order_id, o.order_date
FROM students AS s
LEFT JOIN orders AS o
    ON s.student_id = o.student_id
WHERE o.order_id IS NULL
ORDER BY s.student_id;
```

**Evidence (screenshot filename, output, or file reference in this folder):**
_[e.g. `task2_output.png`, or paste console/query output here.]_
task2.png, task2b.png
**Reflection question:**
_[What does NULL mean in the unmatched columns of a LEFT JOIN, and why must you test it with IS NULL instead of equals?]_
NULL means there is no matching order for that student. We use IS NULL because NULL represents a missing or unknown value and cannot be checked correctly using = NULL.
## Task 3 — Four-Table Canteen Report

**Approach / explanation:**
_[Write 2–4 sentences describing how you solved this task.]_
I joined students, orders, order_items, and menu_items using their related IDs. I calculated the line total by multiplying quantity by price and sorted the results by order ID and item name.
**Code / query used (if applicable):**
```sql
-- SELECT
    s.student_name,
    s.program,
    o.order_id,
    m.item_name,
    oi.quantity,
    m.price,
    oi.quantity * m.price AS line_total
FROM students AS s
INNER JOIN orders AS o
    ON s.student_id = o.student_id
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
INNER JOIN menu_items AS m
    ON oi.menu_id = m.menu_id
ORDER BY o.order_id, m.item_name;
```

**Evidence (screenshot filename, output, or file reference in this folder):**
_[e.g. `task3_output.png`, or paste console/query output here.]_
task3.png
**Reflection question:**
_[Why does each JOIN in a multi-table chain need its own ON condition, and what goes wrong when two joins share one?]_
Each JOIN needs its own ON condition to specify how the tables are related. Without the correct ON condition, the query may produce incorrect matches, errors, or too many rows.
## Task 4 — Aliases, Filters, and the Silent Inner Join

**Approach / explanation:**
_[Write 2–4 sentences describing how you solved this task.]_
I filtered orders to include only August 2026. I compared an INNER JOIN report with a LEFT JOIN that had a date condition in WHERE. The WHERE condition removed students with NULL order dates, so I moved the date condition into ON to preserve students without orders.
**Code / query used (if applicable):**
```sql
-- -- 
SELECT
    s.student_name,
    m.item_name,
    o.order_date,
    oi.quantity * m.price AS line_total
FROM students AS s
INNER JOIN orders AS o
    ON s.student_id = o.student_id
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
INNER JOIN menu_items AS m
    ON oi.menu_id = m.menu_id
WHERE o.order_date >= '2026-08-01'
  AND o.order_date < '2026-09-01'
ORDER BY o.order_date DESC;

SELECT s.student_name, o.order_id, o.order_date
FROM students AS s
LEFT JOIN orders AS o
    ON s.student_id = o.student_id
WHERE o.order_date >= '2026-08-01'
ORDER BY o.order_date DESC;

SELECT s.student_name, o.order_id, o.order_date
FROM students AS s
LEFT JOIN orders AS o
    ON s.student_id = o.student_id
   AND o.order_date >= '2026-08-01'
   AND o.order_date < '2026-09-01'
ORDER BY o.order_date DESC;
```

**Evidence (screenshot filename, output, or file reference in this folder):**
_[e.g. `task4_output.png`, or paste console/query output here.]_
task4a.png, task4b.png, task4c.png
**Reflection question:**
_[Why does adding WHERE on the right-side table remove the NULL rows a LEFT JOIN just preserved, and where should that rule live instead?]_
The WHERE condition removes NULL rows because NULL order dates do not satisfy the date comparison. Moving the date condition into ON preserves all students while matching only orders within August 2026.
## Task 5 — Reflection

**Approach / explanation:**
_[Write 2–4 sentences describing how you solved this task.]_
I reviewed the results of INNER JOIN and LEFT JOIN and compared how each handles students without orders. I used the canteen database examples to explain when each join is appropriate.
**Code / query used (if applicable):**
```sql
-- paste your SQL (or Java/JDBC, for Week 13+) here
```

**Evidence (screenshot filename, output, or file reference in this folder):**
_[e.g. `task5_reflection.txt`, or paste your 150–200 word reflection here.]_

**Reflection question:**
_[Which join would you choose for an "all students including non-buyers" roster versus a "completed sales only" report, and what single symptom would tell you that you picked the wrong one?]_
I would use INNER JOIN when I only need records that have matching information in two or more tables. For example, in Task 1, I used INNER JOIN to display students who placed canteen orders. Ana Cruz and Dan Reyes appeared because they had matching records in the orders table.

I would use LEFT JOIN when I need to show all records from the main table, even if some have no matching records. In Task 2, LEFT JOIN displayed all four students, including Ben Lim and Cara Yu, who had no orders. Their order details appeared as NULL.

One mistake I observed was using a WHERE condition on the right table after a LEFT JOIN. In Task 4, adding a date condition on the orders table removed students without orders because their order dates were NULL. The result only showed students with matching orders. I fixed this by moving the date condition into the ON clause so that all students remained in the report. This lab helped me understand how joins connect related tables and how the placement of conditions affects query results.
## Self-Check

- [ ] All tasks committed with individual, meaningful commit messages
- [ ] All files placed inside `week9/`
- [ ] This file completed and renamed `answers.md`
- [ ] Repository link pasted into Moodle (no files uploaded)
