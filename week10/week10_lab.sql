mysql> USE infoman1_bookstore;
Database changed
mysql>
mysql> CREATE TABLE products (
    ->   product_id INT PRIMARY KEY AUTO_INCREMENT,
    ->   product_name VARCHAR(100),
    ->   sku VARCHAR(30),
    ->   price DECIMAL(10,2),
    ->   stock_quantity INT,
    ->   status VARCHAR(20)
    -> );
ERROR 1050 (42S01): Table 'products' already exists
mysql>
mysql> CREATE TABLE sales (
    ->   sale_id INT PRIMARY KEY AUTO_INCREMENT,
    ->   product_id INT,
    ->   sale_date DATE,
    ->   quantity INT,
    ->   FOREIGN KEY (product_id) REFERENCES products(product_id)
    -> );
ERROR 1050 (42S01): Table 'sales' already exists
mysql>
mysql> CREATE TABLE employees (
    ->   employee_id INT PRIMARY KEY,
    ->   employee_name VARCHAR(100) NOT NULL,
    ->   manager_id INT
    -> );
ERROR 1050 (42S01): Table 'employees' already exists
mysql>
mysql> CREATE TABLE colors (
    ->   color_name VARCHAR(30) PRIMARY KEY
    -> );
ERROR 1050 (42S01): Table 'colors' already exists
mysql>
mysql> CREATE TABLE sizes (
    ->   size_name VARCHAR(10) PRIMARY KEY
    -> );
Query OK, 0 rows affected (0.01 sec)

mysql> INSERT INTO products
    -> (product_name, sku, price, stock_quantity, status)
    -> VALUES
    -> ('Notebook', 'NB-001', 45.00, 100, 'Active'),
    -> ('Ballpen', 'BP-001', 15.00, 250, 'Active'),
    -> ('USB Drive', 'USB-001', 350.00, 30, 'Active'),
    -> ('Ruler', 'RL-001', 25.00, 80, 'Active'),
    -> ('Eraser', 'ER-001', 10.00, 200, 'Active');
Query OK, 5 rows affected (0.00 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql>
mysql> INSERT INTO sales (product_id, sale_date, quantity)
    -> VALUES
    -> (1, '2026-08-10', 5),
    -> (2, '2026-08-11', 10);
Query OK, 2 rows affected (0.00 sec)
Records: 2  Duplicates: 0  Warnings: 0

mysql>
mysql> INSERT INTO employees
    -> VALUES
    -> (1, 'Lea Ramos', NULL),
    -> (2, 'Carlo Reyes', 1),
    -> (3, 'Dana Cruz', 1);
Query OK, 3 rows affected (0.00 sec)
Records: 3  Duplicates: 0  Warnings: 0

mysql>
mysql> INSERT INTO colors VALUES
    -> ('Red'), ('Blue'), ('Green');
Query OK, 3 rows affected (0.00 sec)
Records: 3  Duplicates: 0  Warnings: 0

mysql>
mysql> INSERT INTO sizes VALUES
    -> ('S'), ('M'), ('L');
Query OK, 3 rows affected (0.00 sec)
Records: 3  Duplicates: 0  Warnings: 0

mysql> SHOW TABLES;
+------------------------------+
| Tables_in_infoman1_bookstore |
+------------------------------+
| colors                       |
| employees                    |
| products                     |
| sales                        |
| sizes                        |
+------------------------------+
5 rows in set (0.00 sec)

mysql>
mysql> SELECT * FROM products;
+------------+--------------+---------+--------+----------------+--------+
| product_id | product_name | sku     | price  | stock_quantity | status |
+------------+--------------+---------+--------+----------------+--------+
|          1 | Notebook     | NB-001  |  45.00 |            100 | Active |
|          2 | Ballpen      | BP-001  |  15.00 |            250 | Active |
|          3 | USB Drive    | USB-001 | 350.00 |             30 | Active |
|          4 | Ruler        | RL-001  |  25.00 |             80 | Active |
|          5 | Eraser       | ER-001  |  10.00 |            200 | Active |
+------------+--------------+---------+--------+----------------+--------+
5 rows in set (0.00 sec)

mysql> SELECT * FROM sales;
+---------+------------+------------+----------+
| sale_id | product_id | sale_date  | quantity |
+---------+------------+------------+----------+
|       1 |          1 | 2026-08-10 |        5 |
|       2 |          2 | 2026-08-11 |       10 |
+---------+------------+------------+----------+
2 rows in set (0.00 sec)

mysql> SELECT * FROM employees;
+-------------+---------------+------------+
| employee_id | employee_name | manager_id |
+-------------+---------------+------------+
|           1 | Lea Ramos     |       NULL |
|           2 | Carlo Reyes   |          1 |
|           3 | Dana Cruz     |          1 |
+-------------+---------------+------------+
3 rows in set (0.00 sec)

mysql> SELECT * FROM colors;
+------------+
| color_name |
+------------+
| Blue       |
| Green      |
| Red        |
+------------+
3 rows in set (0.00 sec)

mysql> SELECT * FROM sizes;
+-----------+
| size_name |
+-----------+
| L         |
| M         |
| S         |
+-----------+
3 rows in set (0.00 sec)

mysql> INSERT INTO products
    -> (product_name, sku, price, stock_quantity, status)
    -> VALUES
    -> ('Scientific Calculator', 'CALC-SCI-001', 850.00, 20, 'Active');
Query OK, 1 row affected (0.00 sec)

mysql> SELECT *
    -> FROM products
    -> WHERE sku = 'CALC-SCI-001';
+------------+-----------------------+--------------+--------+----------------+--------+
| product_id | product_name          | sku          | price  | stock_quantity | status |
+------------+-----------------------+--------------+--------+----------------+--------+
|          6 | Scientific Calculator | CALC-SCI-001 | 850.00 |             20 | Active |
+------------+-----------------------+--------------+--------+----------------+--------+
1 row in set (0.00 sec)

mysql> INSERT INTO products
    -> (product_name, sku, price, stock_quantity, status)
    -> VALUES
    -> ('Compass', 'CMP-001', 120.00, 50, 'Active');
Query OK, 1 row affected (0.00 sec)

mysql> SELECT *
    -> FROM products
    -> WHERE sku = 'CMP-001';
+------------+--------------+---------+--------+----------------+--------+
| product_id | product_name | sku     | price  | stock_quantity | status |
+------------+--------------+---------+--------+----------------+--------+
|          7 | Compass      | CMP-001 | 120.00 |             50 | Active |
+------------+--------------+---------+--------+----------------+--------+
1 row in set (0.00 sec)

mysql> SELECT *
    -> FROM products
    -> WHERE sku IN ('CALC-SCI-001', 'CMP-001');
+------------+-----------------------+--------------+--------+----------------+--------+
| product_id | product_name          | sku          | price  | stock_quantity | status |
+------------+-----------------------+--------------+--------+----------------+--------+
|          6 | Scientific Calculator | CALC-SCI-001 | 850.00 |             20 | Active |
|          7 | Compass               | CMP-001      | 120.00 |             50 | Active |
+------------+-----------------------+--------------+--------+----------------+--------+
2 rows in set (0.00 sec)

mysql> SELECT *
    -> FROM products
    -> WHERE product_id = 6;
+------------+-----------------------+--------------+--------+----------------+--------+
| product_id | product_name          | sku          | price  | stock_quantity | status |
+------------+-----------------------+--------------+--------+----------------+--------+
|          6 | Scientific Calculator | CALC-SCI-001 | 850.00 |             20 | Active |
+------------+-----------------------+--------------+--------+----------------+--------+
1 row in set (0.00 sec)

mysql> UPDATE products
    -> SET price = 875.00
    -> WHERE product_id = 6;
Query OK, 1 row affected (0.00 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> SELECT *
    -> FROM products
    -> WHERE product_id = 6;
+------------+-----------------------+--------------+--------+----------------+--------+
| product_id | product_name          | sku          | price  | stock_quantity | status |
+------------+-----------------------+--------------+--------+----------------+--------+
|          6 | Scientific Calculator | CALC-SCI-001 | 875.00 |             20 | Active |
+------------+-----------------------+--------------+--------+----------------+--------+
1 row in set (0.00 sec)

mysql> SELECT *
    -> FROM products
    -> WHERE product_id = 5;
+------------+--------------+--------+-------+----------------+--------+
| product_id | product_name | sku    | price | stock_quantity | status |
+------------+--------------+--------+-------+----------------+--------+
|          5 | Eraser       | ER-001 | 10.00 |            200 | Active |
+------------+--------------+--------+-------+----------------+--------+
1 row in set (0.00 sec)

mysql> DELETE FROM products
    -> WHERE product_id = 5;
Query OK, 1 row affected (0.00 sec)

mysql> SELECT *
    -> FROM products
    -> WHERE product_id = 5;
Empty set (0.00 sec)

mysql> SELECT
    ->     e.employee_name AS employee,
    ->     m.employee_name AS manager
    -> FROM employees AS e
    -> LEFT JOIN employees AS m
    ->     ON e.manager_id = m.employee_id;
+-------------+-----------+
| employee    | manager   |
+-------------+-----------+
| Lea Ramos   | NULL      |
| Carlo Reyes | Lea Ramos |
| Dana Cruz   | Lea Ramos |
+-------------+-----------+
3 rows in set (0.00 sec)

mysql> SELECT
    ->     c.color_name,
    ->     s.size_name
    -> FROM colors AS c
    -> CROSS JOIN sizes AS s;
+------------+-----------+
| color_name | size_name |
+------------+-----------+
| Red        | L         |
| Green      | L         |
| Blue       | L         |
| Red        | M         |
| Green      | M         |
| Blue       | M         |
| Red        | S         |
| Green      | S         |
| Blue       | S         |
+------------+-----------+
9 rows in set (0.00 sec)

mysql> SELECT COUNT(*) AS total_combinations
    -> FROM colors AS c
    -> CROSS JOIN sizes AS s;
+--------------------+
| total_combinations |
+--------------------+
|                  9 |
+--------------------+
1 row in set (0.01 sec)

mysql> ALTER TABLE products
    -> ADD COLUMN contact_number VARCHAR(20);
Query OK, 0 rows affected (0.02 sec)
Records: 0  Duplicates: 0  Warnings: 0

mysql> DESCRIBE products;
+----------------+---------------+------+-----+---------+----------------+
| Field          | Type          | Null | Key | Default | Extra          |
+----------------+---------------+------+-----+---------+----------------+
| product_id     | int           | NO   | PRI | NULL    | auto_increment |
| product_name   | varchar(100)  | YES  |     | NULL    |                |
| sku            | varchar(30)   | YES  |     | NULL    |                |
| price          | decimal(10,2) | YES  |     | NULL    |                |
| stock_quantity | int           | YES  |     | NULL    |                |
| status         | varchar(20)   | YES  |     | NULL    |                |
| contact_number | varchar(20)   | YES  |     | NULL    |                |
+----------------+---------------+------+-----+---------+----------------+
7 rows in set (0.01 sec)

mysql> ALTER TABLE products
    -> MODIFY product_name VARCHAR(100) NOT NULL;
Query OK, 0 rows affected (0.07 sec)
Records: 0  Duplicates: 0  Warnings: 0

mysql> ALTER TABLE products
    -> ADD CONSTRAINT uq_products_sku UNIQUE (sku);
Query OK, 0 rows affected (0.03 sec)
Records: 0  Duplicates: 0  Warnings: 0

mysql> ALTER TABLE products
    -> ADD CONSTRAINT chk_products_price CHECK (price > 0);
Query OK, 6 rows affected (0.04 sec)
Records: 6  Duplicates: 0  Warnings: 0

mysql> SHOW CREATE TABLE products;
+----------+--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| Table    | Create Table                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
+----------+--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| products | CREATE TABLE `products` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `product_name` varchar(100) NOT NULL,
  `sku` varchar(30) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `stock_quantity` int DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`product_id`),
  UNIQUE KEY `uq_products_sku` (`sku`),
  CONSTRAINT `chk_products_price` CHECK ((`price` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci |
+----------+--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
1 row in set (0.00 sec)

mysql> INSERT INTO products
    -> (product_name, sku, price, stock_quantity, status)
    -> VALUES
    -> ('Graph Paper', 'GP-001', 35.00, 40, 'Active');
Query OK, 1 row affected (0.00 sec)

mysql> INSERT INTO products
    -> (product_name, sku, price, stock_quantity, status)
    -> VALUES
    -> ('Highlighter', 'HL-001', 25.00, 60, 'Active');
Query OK, 1 row affected (0.00 sec)

mysql> INSERT INTO products
    -> (product_name, sku, price, stock_quantity, status)
    -> VALUES
    -> ('Folder', 'FD-001', 12.00, 100, 'Active');
Query OK, 1 row affected (0.00 sec)

mysql> SELECT *
    -> FROM products
    -> WHERE sku IN ('GP-001', 'HL-001', 'FD-001');
+------------+--------------+--------+-------+----------------+--------+----------------+
| product_id | product_name | sku    | price | stock_quantity | status | contact_number |
+------------+--------------+--------+-------+----------------+--------+----------------+
|         10 | Folder       | FD-001 | 12.00 |            100 | Active | NULL           |
|          8 | Graph Paper  | GP-001 | 35.00 |             40 | Active | NULL           |
|          9 | Highlighter  | HL-001 | 25.00 |             60 | Active | NULL           |
+------------+--------------+--------+-------+----------------+--------+----------------+
3 rows in set (0.00 sec)

mysql> INSERT INTO products
    -> (product_name, sku, price, stock_quantity, status)
    -> VALUES
    -> (NULL, 'BAD-001', 10.00, 5, 'Active');
ERROR 1048 (23000): Column 'product_name' cannot be null
mysql> INSERT INTO products
    -> (product_name, sku, price, stock_quantity, status)
    -> VALUES
    -> ('Duplicate Test', 'NB-001', 20.00, 5, 'Active');
ERROR 1062 (23000): Duplicate entry 'NB-001' for key 'products.uq_products_sku'
mysql> INSERT INTO products
    -> (product_name, sku, price, stock_quantity, status)
    -> VALUES
    -> ('Invalid Price Test', 'BAD-003', 0.00, 5, 'Active');
ERROR 3819 (HY000): Check constraint 'chk_products_price' is violated.
mysql> SELECT VERSION();
+-----------+
| VERSION() |
+-----------+
| 8.0.46    |
+-----------+
1 row in set (0.00 sec)