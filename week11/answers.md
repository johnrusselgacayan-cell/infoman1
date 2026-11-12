# INFOMAN1 — Week 11 Lab Answers

Name: John Russel Gacayan
Student ID:2510790
GitHub repo: https://github.com/<johnrusselgacayan-cell>/infoman1
Date submitted:

## Task 1 — Diagnose the Anomalies

**Approach / explanation:**
_[Write 2–4 sentences describing how you solved this task.]_
I used SELECT queries to identify the update, insert, and delete anomalies in the original student_enrollment table. I checked how many times department D01 appeared, demonstrated how a new course could exist without a student, and identified the course information that would disappear when deleting Ana's IT102 enrollment.
**Code / query used (if applicable):**
```sql
SELECT dept_id, department_name, COUNT(*) AS affected_rows
FROM student_enrollment
WHERE dept_id = 'D01'
GROUP BY dept_id, department_name;

SELECT
'IT103' AS course_id,
'Intro to Networks' AS course_title,
'D01' AS dept_id,
'Computing Studies' AS department_name,
NULL AS student_id,
NULL AS student_name,
NULL AS grade;

SELECT *
FROM student_enrollment
WHERE student_id = 101 AND course_id = 'IT102';

Evidence:
```

**Evidence (screenshot filename, output, or file reference in this folder):**
_[e.g. `task1_output.png`, or paste console/query output here.]_
task1.png, task1b.png
**Reflection question:**
_[Which of the three anomalies surprised you most in the seed table, and what single structural fact causes all three?]_
The delete anomaly surprised me most because deleting one student's enrollment could also remove the only stored information about a course. All three anomalies are caused by storing student, course, and department information together in one table.
## Task 2 — Reach First Normal Form

**Approach / explanation:**
_[Write 2–4 sentences describing how you solved this task.]_
I created a new table named student_enrollment_1nf with one row for every student-course combination. I used student_id and course_id as a composite primary key to identify each enrollment. Each column now contains only one atomic value.
**Code / query used (if applicable):**
```sql
CREATE TABLE student_enrollment_1nf (
    student_id INT,
    course_id VARCHAR(10),
    student_name VARCHAR(100),
    course_title VARCHAR(100),
    dept_id VARCHAR(10),
    department_name VARCHAR(100),
    grade DECIMAL(4,2),
    PRIMARY KEY (student_id, course_id)
);

INSERT INTO student_enrollment_1nf
SELECT student_id, course_id, student_name,
       course_title, dept_id, department_name, grade
FROM student_enrollment;

SELECT * FROM student_enrollment_1nf;
```

**Evidence (screenshot filename, output, or file reference in this folder):**
_[e.g. `task2_output.png`, or paste console/query output here.]_
task2.png
**Reflection question:**
_[Why does splitting the multi-valued cell still leave student names repeating, and which normal form removes that next?]_
Student names still repeat because one student can enroll in multiple courses. The 2NF removes this partial dependency by separating student information into its own table.
## Task 3 — Reach Second Normal Form

**Approach / explanation:**
_[Write 2–4 sentences describing how you solved this task.]_
I identified student_id and course_id as the composite primary key. I separated the student information into students, course information into courses_2nf, and enrollment grades into enrollments. I used primary keys and foreign keys to maintain the relationships between the tables.
**Code / query used (if applicable):**
```sql
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100)
);

CREATE TABLE courses_2nf (
    course_id VARCHAR(10) PRIMARY KEY,
    course_title VARCHAR(100),
    dept_id VARCHAR(10),
    department_name VARCHAR(100)
);

CREATE TABLE enrollments (
    student_id INT,
    course_id VARCHAR(10),
    grade DECIMAL(4,2),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses_2nf(course_id)
);

INSERT INTO students
SELECT DISTINCT student_id, student_name
FROM student_enrollment_1nf;

INSERT INTO courses_2nf
SELECT DISTINCT course_id, course_title, dept_id, department_name
FROM student_enrollment_1nf;

INSERT INTO enrollments
SELECT student_id, course_id, grade
FROM student_enrollment_1nf;

SELECT s.student_id, s.student_name,
       c.course_id, c.course_title,
       c.dept_id, c.department_name,
       e.grade
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses_2nf c ON e.course_id = c.course_id;
```

**Evidence (screenshot filename, output, or file reference in this folder):**
_[e.g. `task3_output.png`, or paste console/query output here.]_
task3.png
**Reflection question:**
_[How do you tell that student name depends on part of the key while grade depends on the whole key?]_
Student name depends only on student_id, which is part of the composite key. Grade depends on both student_id and course_id because a grade belongs to a particular student taking a particular course.
## Task 4 — Reach Third Normal Form

**Approach / explanation:**
_[Write 2–4 sentences describing how you solved this task.]_
I identified the transitive dependency course_id → dept_id → department_name. I created a separate departments table and modified the courses table to reference it using dept_id as a foreign key. Finally, I used a four-table JOIN to reconstruct the complete enrollment report.
**Code / query used (if applicable):**
```sql
CREATE TABLE departments (
    dept_id VARCHAR(10) PRIMARY KEY,
    department_name VARCHAR(100)
);

CREATE TABLE courses (
    course_id VARCHAR(10) PRIMARY KEY,
    course_title VARCHAR(100),
    dept_id VARCHAR(10),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

INSERT INTO departments
SELECT DISTINCT dept_id, department_name
FROM courses_2nf;

INSERT INTO courses
SELECT DISTINCT course_id, course_title, dept_id
FROM courses_2nf;

SELECT
    s.student_id,
    s.student_name,
    c.course_id,
    c.course_title,
    d.department_name,
    e.grade
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id
JOIN departments d ON c.dept_id = d.dept_id
ORDER BY s.student_id, c.course_id;
```

**Evidence (screenshot filename, output, or file reference in this folder):**
_[e.g. `task4_output.png`, or paste console/query output here.]_
task4.png
**Reflection question:**
_[What makes the department name indirectly dependent, and how does the final four-table join prove nothing was lost?]_
The department name is indirectly dependent because it depends on dept_id, which is determined by course_id. The final four-table JOIN proves that the original student names, courses, departments, and grades can still be displayed together after separating the information.
## Task 5 — Reflection

**Approach / explanation:**
_[Write 2–4 sentences describing how you solved this task.]_
I compared the benefits of normalization and denormalization using the enrollment database. I also reviewed the table relationships and learned why primary keys and foreign keys must be preserved when splitting tables.
**Code / query used (if applicable):**
```sql
-- paste your SQL (or Java/JDBC, for Week 13+) here
```

**Evidence (screenshot filename, output, or file reference in this folder):**
_[e.g. `task5_reflection.txt`, or paste your 150–200 word reflection here.]_

**Reflection question:**
_[When would you keep some denormalized repetition on purpose, and what single symptom tells you a split dropped a key?]_
Normalization to 3NF is important when a campus enrollment system needs accurate and consistent information. It prevents update, insert, and delete anomalies by separating students, courses, departments, and enrollments into different tables. For example, in Task 1, changing the department name required updating three records because the department information was repeated. In Task 4, creating a separate departments table solved this problem.

However, deliberate denormalization can sometimes be useful when a campus system needs faster reports or dashboards. For example, a frequently accessed enrollment report could store some repeated information to reduce the number of JOIN operations. This should only be done when performance benefits are necessary and data consistency can still be maintained.

One mistake I observed while working on this lab was treating repeated foreign-key values as unnecessary redundancy. This caused confusion because the same department ID can appear in multiple course records. I learned that foreign keys are necessary to connect related tables. I fixed this by separating department details into their own table while keeping dept_id as a foreign key in the courses table. This helped me understand how normalization improves database organization without removing important relationships.
## Self-Check

- [ ] All tasks committed with individual, meaningful commit messages
- [ ] All files placed inside `week11/`
- [ ] This file completed and renamed `answers.md`
- [ ] Repository link pasted into Moodle (no files uploaded)
