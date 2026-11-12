# INFOMAN1 — Week 8 Lab Answers

Name: John Russel Gacayan
Student ID: 2510790
GitHub repo: https://github.com/<STUDENT_GITHUB_USERNAME>/infoman1
Date submitted: 

**Dataset check:** `SELECT COUNT(*) FROM employee;` returned: _[must be 500]_

## Task 1 — Pattern Matching Basics

**Approach / explanation:**
_[Write 2–4 sentences describing how you solved this task.]_
I used the LIKE operator to search for employee names and codes that match specific patterns. The % wildcard matches zero or more characters, while _ matches exactly one character.
**Code / query used (if applicable):**
```sql
-- SELECT * FROM employee
WHERE last_name LIKE '%ez';

SELECT * FROM employee
WHERE first_name LIKE 'Ma%';

SELECT * FROM employee
WHERE emp_code LIKE 'E____';

SELECT * FROM employee
WHERE emp_code LIKE 'E_0__';
```

**Evidence (screenshot filename, output, or file reference in this folder):**
_[e.g. `task1_output.png`, or paste console/query output here.]_
task1.png
**Reflection question:**
_[Why do we use the `%` wildcard instead of the `_` wildcard when searching for fields containing a specific keyword?]_
We use % when searching for a keyword because it can match any number of characters before or after the keyword. The _ wildcard only matches one character.
## Task 2 — Basic Aggregation

**Approach / explanation:**
_[Write 2–4 sentences describing how you solved this task.]_
I used aggregate functions to summarize the employee data. COUNT counts records, SUM calculates totals, AVG calculates the average, and MIN and MAX find the earliest and latest hire dates. I used COALESCE to treat missing commissions as zero.
**Code / query used (if applicable):**
```sql
-- SELECT
    COUNT(*) AS total_employees,
    COUNT(commission) AS employees_with_commission,
    SUM(salary) AS total_salary,
    AVG(salary) AS average_salary,
    MIN(hire_date) AS earliest_hire_date,
    MAX(hire_date) AS latest_hire_date,
    SUM(salary + COALESCE(commission, 0))
        AS total_salary_plus_commission
FROM employee;
```

**Evidence (screenshot filename, output, or file reference in this folder):**
_[e.g. `task2_output.png`, or paste console/query output here.]_
task2.png
**Reflection question:**
_[What is the difference between `COUNT(*)` and `COUNT(column_name)`?]_
COUNT(*) counts all rows, while COUNT(column_name) counts only rows where that column is not NULL.
## Task 3 — Grouping Data

**Approach / explanation:**
_[Write 2–4 sentences describing how you solved this task.]_
I used GROUP BY to organize employees by department and by department with job title. I used COUNT, SUM, and AVG to calculate the employee count, total salary, and average salary for each group.
**Code / query used (if applicable):**
```sql
-- SELECT
    department,
    COUNT(*) AS employee_count,
    SUM(salary) AS total_salary,
    AVG(salary) AS average_salary
FROM employee
GROUP BY department
ORDER BY department;

SELECT
    department,
    job_title,
    COUNT(*) AS employee_count,
    SUM(salary) AS total_salary,
    AVG(salary) AS average_salary
FROM employee
GROUP BY department, job_title
ORDER BY department, job_title;
```

**Evidence (screenshot filename, output, or file reference in this folder):**
_[e.g. `task3_output.png`, or paste console/query output here.]_
task3.png
**Reflection question:**
_[Why is it generally invalid to include columns in the `SELECT` list that are not in the `GROUP BY` clause, unless they are inside an aggregate function?]_
Columns that are not grouped or aggregated may have different values within the same group. SQL cannot reliably choose one value to display for the whole group.
## Task 4 — Advanced Filtering with HAVING

**Approach / explanation:**
_[Write 2–4 sentences describing how you solved this task.]_
I used HAVING to filter grouped department results. The first query finds departments with an average salary above 70,000. The second query counts active employees and displays departments with more than 50 active employees.
**Code / query used (if applicable):**
```sql
--SELECT
    department,
    AVG(salary) AS average_salary
FROM employee
GROUP BY department
HAVING AVG(salary) > 70000
ORDER BY average_salary DESC;

SELECT
    department,
    COUNT(*) AS active_employees
FROM employee
WHERE status = 'Active'
GROUP BY department
HAVING COUNT(*) > 50
ORDER BY active_employees DESC;
```

**Evidence (screenshot filename, output, or file reference in this folder):**
_[e.g. `task4_output.png`, or paste console/query output here.]_
task4.png
**Reflection question:**
_[Why must we use the `HAVING` clause here instead of the `WHERE` clause to filter by the average value?]_
HAVING is used because it filters groups after aggregate values, such as AVG(salary), are calculated. WHERE filters individual rows before grouping.
## Self-Check

- [ ] All tasks committed with individual, meaningful commit messages
- [ ] All files placed inside `week08/`
- [ ] This file completed and renamed `answers.md`
- [ ] Repository link pasted into Moodle (no files uploaded)
