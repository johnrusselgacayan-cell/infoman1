mysql> CREATE DATABASE IF NOT EXISTS infoman1_normalization;
Query OK, 1 row affected (0.00 sec)

mysql> USE infoman1_normalization;
Database changed
mysql> CREATE TABLE student_enrollment (
    ->     student_id INT,
    ->     student_name VARCHAR(100),
    ->     enrolled_courses VARCHAR(200),
    ->     course_id VARCHAR(10),
    ->     course_title VARCHAR(100),
    ->     dept_id VARCHAR(10),
    ->     department_name VARCHAR(100),
    ->     grade DECIMAL(4,2)
    -> );
Query OK, 0 rows affected (0.01 sec)

mysql> INSERT INTO student_enrollment VALUES
    -> (101, 'Ana Cruz', 'IT101, IT102', 'IT101', 'Database Systems', 'D01', 'Computing Studies', 1.50),
    -> (102, 'Ben Lim', 'IT101', 'IT101', 'Database Systems', 'D01', 'Computing Studies', 1.75),
    -> (101, 'Ana Cruz', 'IT101, IT102', 'IT102', 'Web Development', 'D01', 'Computing Studies', 1.25);
Query OK, 3 rows affected (0.00 sec)
Records: 3  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM student_enrollment;
+------------+--------------+------------------+-----------+------------------+---------+-------------------+-------+
| student_id | student_name | enrolled_courses | course_id | course_title     | dept_id | department_name   | grade |
+------------+--------------+------------------+-----------+------------------+---------+-------------------+-------+
|        101 | Ana Cruz     | IT101, IT102     | IT101     | Database Systems | D01     | Computing Studies |  1.50 |
|        102 | Ben Lim      | IT101            | IT101     | Database Systems | D01     | Computing Studies |  1.75 |
|        101 | Ana Cruz     | IT101, IT102     | IT102     | Web Development  | D01     | Computing Studies |  1.25 |
+------------+--------------+------------------+-----------+------------------+---------+-------------------+-------+
3 rows in set (0.00 sec)

mysql>