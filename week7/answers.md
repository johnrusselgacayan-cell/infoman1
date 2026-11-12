# INFOMAN1 — Week 7 Lab Answers


## Task 1 — Complex Student Roster

**Approach / explanation:**
_[Write 2–4 sentences describing how you solved this task.]_
I used IN to filter students majoring in Computer Science or Information Technology. I used LIKE 'S%' to find last names starting with S and NOT to exclude students enrolled in the Online section.
**Code / query used (if applicable):**
```sql
-- mysql> SELECT first_name, last_name, major
    -> FROM students
    -> WHERE major IN ('Computer Science', 'Information Technology')
    ->   AND last_name LIKE 'S%'
    ->   AND NOT (section = 'Online');
```

**Evidence (screenshot filename, output, or file reference in this folder):**
_[e.g. `task1_output.png`, or paste console/query output here.]_
task1.png
**Reflection question:**
Why is it often better to use the `IN` operator rather than chaining multiple `OR` conditions when filtering by a specific list of values?
_[Your answer here]_
The IN operator is easier to read and shorter than using multiple OR conditions. It is also easier to maintain when filtering several values.
---

## Task 2 — Formatting Employee Data

**Approach / explanation:**
_[Write 2–4 sentences describing how you solved this task.]_
I used LEFT to get the instructor's first initial and CONCAT to combine the initial, last name, and salary. I used ROUND to round the salary to the nearest whole number and LIMIT 5 to display only five instructors.
**Code / query used (if applicable):**
```sql
-- mysql> SELECT CONCAT(
    ->     LEFT(first_name, 1),
    ->     '. ',
    ->     last_name,
    ->     ' ($',
    ->     ROUND(salary, 0),
    ->     ')'
    -> ) AS `Instructor Details`
    -> FROM instructors
    -> LIMIT 5;
```

**Evidence (screenshot filename, output, or file reference in this folder):**
_[e.g. `task2_output.png`, or paste console/query output here.]_
task2.png
**Reflection question:**
How do string functions like `CONCAT` affect the performance of a query compared to retrieving raw columns and formatting them in the application layer (e.g., in Java or Python)?
_[Your answer here]_
String functions like CONCAT make it convenient to format data directly in SQL. However, complex formatting can add processing work to the database. Formatting in an application can be more flexible, especially when the same data needs different formats.
---

## Task 3 — Project Deadline Analysis

**Approach / explanation:**
_[Write 2–4 sentences describing how you solved this task.]_
I used DATEDIFF to calculate the number of days between the assigned date and due date. I used the alias Days_To_Complete to make the result easier to understand. I filtered assignments with durations greater than 14 days and sorted them from longest to shortest.
**Code / query used (if applicable):**
```sql
-- mysql> SELECT assignment_name,
    ->        assigned_date,
    ->        due_date,
    ->        DATEDIFF(due_date, assigned_date) AS Days_To_Complete
    -> FROM assignments
    -> WHERE DATEDIFF(due_date, assigned_date) > 14
    -> ORDER BY Days_To_Complete DESC;
```

**Evidence (screenshot filename, output, or file reference in this folder):**
_[e.g. `task3_output.png`, or paste console/query output here.]_
task3.png
**Reflection question:**
Why is column aliasing particularly important when using mathematical or date functions in the `SELECT` clause?
_[Your answer here]_
Column aliases give calculated values clear and meaningful names. They make query results easier to read and help users understand what a mathematical or date function represents.
---

## Task 4 — Comprehensive Data Audit

**Approach / explanation:**
_[Write 2–4 sentences describing how you solved this task.]_
I used IS NULL to find courses with missing descriptions. I used BETWEEN 4 AND 6 to check the credit range and LIKE '%ADV%' to find course codes containing ADV. I added parentheses to group the AND conditions and sorted the results alphabetically by course name.
**Code / query used (if applicable):**
```sql
-- mysql> SELECT course_code, course_name, credits
    -> FROM courses
    -> WHERE course_description IS NULL
    ->    OR (
    ->        credits BETWEEN 4 AND 6
    ->        AND course_code LIKE '%ADV%'
    ->    )
    -> ORDER BY course_name ASC;
```

**Evidence (screenshot filename, output, or file reference in this folder):**
_[e.g. `task4_output.png`, or paste console/query output here.]_
task4.png
**Reflection question:**
Explain how MySQL evaluates the expression `A OR B AND C`. How did you use parentheses (if you did) to ensure your query filtered the exact data requested in the instructions?
_[Your answer here]_
MySQL evaluates AND before OR in the expression A OR B AND C. Therefore, it evaluates the expression as A OR (B AND C). I used parentheses to make it clear that a course qualifies if its description is missing or if both the credit range and course code conditions are satisfied.
---

## Self-Check

- [ ] All tasks committed with individual, meaningful commit messages
- [ ] All files placed inside `week07/`
- [ ] This file completed and renamed `answers.md`
- [ ] Repository link pasted into Moodle (no files uploaded)
