mysql> CREATE DATABASE IF NOT EXISTS infoman1_canteen;
Query OK, 1 row affected (0.02 sec)

mysql> USE infoman1_canteen;
Database changed
mysql> CREATE TABLE students (
    ->   student_id INT PRIMARY KEY,
    ->   student_name VARCHAR(100) NOT NULL,
    ->   program VARCHAR(20) NOT NULL
    -> );
Query OK, 0 rows affected (0.02 sec)

mysql>
mysql> CREATE TABLE orders (
    ->   order_id INT PRIMARY KEY,
    ->   student_id INT NOT NULL,
    ->   order_date DATE NOT NULL,
    ->   FOREIGN KEY (student_id) REFERENCES students(student_id)
    -> );
Query OK, 0 rows affected (0.02 sec)

mysql>
mysql> CREATE TABLE menu_items (
    ->   menu_id INT PRIMARY KEY,
    ->   item_name VARCHAR(100) NOT NULL,
    ->   price DECIMAL(8,2) NOT NULL
    -> );
Query OK, 0 rows affected (0.01 sec)

mysql>
mysql> CREATE TABLE order_items (
    ->   order_id INT NOT NULL,
    ->   menu_id INT NOT NULL,
    ->   quantity INT NOT NULL,
    ->   PRIMARY KEY (order_id, menu_id),
    ->   FOREIGN KEY (order_id) REFERENCES orders(order_id),
    ->   FOREIGN KEY (menu_id) REFERENCES menu_items(menu_id)
    -> );
Query OK, 0 rows affected (0.02 sec)

mysql> INSERT INTO students VALUES
    ->   (1, 'Ana Cruz', 'BSIT'),
    ->   (2, 'Ben Lim', 'BSCS'),
    ->   (3, 'Cara Yu', 'BSIS'),
    ->   (4, 'Dan Reyes', 'BSIT');
Query OK, 4 rows affected (0.01 sec)
Records: 4  Duplicates: 0  Warnings: 0

mysql>
mysql> INSERT INTO orders VALUES
    ->   (101, 1, '2026-08-10'),
    ->   (102, 1, '2026-08-15'),
    ->   (103, 4, '2026-08-16');
Query OK, 3 rows affected (0.00 sec)
Records: 3  Duplicates: 0  Warnings: 0

mysql>
mysql> INSERT INTO menu_items VALUES
    ->   (1, 'Siomai Rice', 65.00),
    ->   (2, 'Burger Steak', 89.00),
    ->   (3, 'Iced Tea', 30.00);
Query OK, 3 rows affected (0.00 sec)
Records: 3  Duplicates: 0  Warnings: 0

mysql>
mysql> INSERT INTO order_items VALUES
    ->   (101, 1, 2),
    ->   (101, 3, 1),
    ->   (102, 2, 1),
    ->   (103, 1, 1);
Query OK, 4 rows affected (0.00 sec)
Records: 4  Duplicates: 0  Warnings: 0

mysql> USE infoman1_canteen;
Database changed
mysql> SHOW TABLES;
+----------------------------+
| Tables_in_infoman1_canteen |
+----------------------------+
| menu_items                 |
| order_items                |
| orders                     |
| students                   |
+----------------------------+
4 rows in set (0.01 sec)

mysql> SELECT * FROM students;
+------------+--------------+---------+
| student_id | student_name | program |
+------------+--------------+---------+
|          1 | Ana Cruz     | BSIT    |
|          2 | Ben Lim      | BSCS    |
|          3 | Cara Yu      | BSIS    |
|          4 | Dan Reyes    | BSIT    |
+------------+--------------+---------+
4 rows in set (0.00 sec)

mysql> SELECT * FROM orders;
+----------+------------+------------+
| order_id | student_id | order_date |
+----------+------------+------------+
|      101 |          1 | 2026-08-10 |
|      102 |          1 | 2026-08-15 |
|      103 |          4 | 2026-08-16 |
+----------+------------+------------+
3 rows in set (0.00 sec)

mysql>
mysql> SELECT
    ->     s.student_name,
    ->     s.program,
    ->     o.order_id,
    ->     o.order_date
    -> FROM students AS s
    -> INNER JOIN orders AS o
    ->     ON s.student_id = o.student_id
    -> ORDER BY o.order_id;
+--------------+---------+----------+------------+
| student_name | program | order_id | order_date |
+--------------+---------+----------+------------+
| Ana Cruz     | BSIT    |      101 | 2026-08-10 |
| Ana Cruz     | BSIT    |      102 | 2026-08-15 |
| Dan Reyes    | BSIT    |      103 | 2026-08-16 |
+--------------+---------+----------+------------+
3 rows in set (0.00 sec)

mysql>
mysql> SELECT
    ->     s.student_name,
    ->     s.program,
    ->     o.order_id,
    ->     o.order_date
    -> FROM students AS s
    -> LEFT JOIN orders AS o
    ->     ON s.student_id = o.student_id
    -> ORDER BY s.student_id;
+--------------+---------+----------+------------+
| student_name | program | order_id | order_date |
+--------------+---------+----------+------------+
| Ana Cruz     | BSIT    |      101 | 2026-08-10 |
| Ana Cruz     | BSIT    |      102 | 2026-08-15 |
| Ben Lim      | BSCS    |     NULL | NULL       |
| Cara Yu      | BSIS    |     NULL | NULL       |
| Dan Reyes    | BSIT    |      103 | 2026-08-16 |
+--------------+---------+----------+------------+
5 rows in set (0.00 sec)

mysql>
mysql> SELECT
    ->     s.student_name,
    ->     s.program,
    ->     o.order_id,
    ->     o.order_date
    -> FROM students AS s
    -> LEFT JOIN orders AS o
    ->     ON s.student_id = o.student_id
    -> WHERE o.order_id IS NULL
    -> ORDER BY s.student_id;
+--------------+---------+----------+------------+
| student_name | program | order_id | order_date |
+--------------+---------+----------+------------+
| Ben Lim      | BSCS    |     NULL | NULL       |
| Cara Yu      | BSIS    |     NULL | NULL       |
+--------------+---------+----------+------------+
2 rows in set (0.00 sec)

mysql>
mysql> SELECT
    ->     s.student_name,
    ->     s.program,
    ->     o.order_id,
    ->     m.item_name,
    ->     oi.quantity,
    ->     m.price,
    ->     oi.quantity * m.price AS line_total
    -> FROM students AS s
    -> INNER JOIN orders AS o
    ->     ON s.student_id = o.student_id
    -> INNER JOIN order_items AS oi
    ->     ON o.order_id = oi.order_id
    -> INNER JOIN menu_items AS m
    ->     ON oi.menu_id = m.menu_id
    -> ORDER BY o.order_id, m.item_name;
+--------------+---------+----------+--------------+----------+-------+------------+
| student_name | program | order_id | item_name    | quantity | price | line_total |
+--------------+---------+----------+--------------+----------+-------+------------+
| Ana Cruz     | BSIT    |      101 | Iced Tea     |        1 | 30.00 |      30.00 |
| Ana Cruz     | BSIT    |      101 | Siomai Rice  |        2 | 65.00 |     130.00 |
| Ana Cruz     | BSIT    |      102 | Burger Steak |        1 | 89.00 |      89.00 |
| Dan Reyes    | BSIT    |      103 | Siomai Rice  |        1 | 65.00 |      65.00 |
+--------------+---------+----------+--------------+----------+-------+------------+
4 rows in set (0.00 sec)

mysql>
mysql> SELECT
    ->     s.student_name,
    ->     m.item_name,
    ->     o.order_date,
    ->     oi.quantity * m.price AS line_total
    -> FROM students AS s
    -> INNER JOIN orders AS o
    ->     ON s.student_id = o.student_id
    -> INNER JOIN order_items AS oi
    ->     ON o.order_id = oi.order_id
    -> INNER JOIN menu_items AS m
    ->     ON oi.menu_id = m.menu_id
    -> WHERE o.order_date >= '2026-08-01'
    ->   AND o.order_date < '2026-09-01'
    -> ORDER BY o.order_date DESC;
+--------------+--------------+------------+------------+
| student_name | item_name    | order_date | line_total |
+--------------+--------------+------------+------------+
| Dan Reyes    | Siomai Rice  | 2026-08-16 |      65.00 |
| Ana Cruz     | Burger Steak | 2026-08-15 |      89.00 |
| Ana Cruz     | Siomai Rice  | 2026-08-10 |     130.00 |
| Ana Cruz     | Iced Tea     | 2026-08-10 |      30.00 |
+--------------+--------------+------------+------------+
4 rows in set (0.00 sec)

mysql>
mysql> SELECT
    ->     s.student_name,
    ->     o.order_id,
    ->     o.order_date
    -> FROM students AS s
    -> LEFT JOIN orders AS o
    ->     ON s.student_id = o.student_id
    -> WHERE o.order_date >= '2026-08-01'
    -> ORDER BY o.order_date DESC;
+--------------+----------+------------+
| student_name | order_id | order_date |
+--------------+----------+------------+
| Dan Reyes    |      103 | 2026-08-16 |
| Ana Cruz     |      102 | 2026-08-15 |
| Ana Cruz     |      101 | 2026-08-10 |
+--------------+----------+------------+
3 rows in set (0.00 sec)

mysql> SELECT
    ->     s.student_name,
    ->     o.order_id,
    ->     o.order_date
    -> FROM students AS s
    -> LEFT JOIN orders AS o
    ->     ON s.student_id = o.student_id
    ->    AND o.order_date >= '2026-08-01'
    ->    AND o.order_date < '2026-09-01'
    -> ORDER BY o.order_date DESC;
+--------------+----------+------------+
| student_name | order_id | order_date |
+--------------+----------+------------+
| Dan Reyes    |      103 | 2026-08-16 |
| Ana Cruz     |      102 | 2026-08-15 |
| Ana Cruz     |      101 | 2026-08-10 |
| Ben Lim      |     NULL | NULL       |
| Cara Yu      |     NULL | NULL       |
+--------------+----------+------------+
5 rows in set (0.00 sec)