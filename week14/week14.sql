Enter password: ************
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 42
Server version: 8.0.46 MySQL Community Server - GPL

Copyright (c) 2000, 2026, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> USE webdev2_week13;
Database changed
mysql> DESCRIBE users;
+--------------+--------------+------+-----+---------+----------------+
| Field        | Type         | Null | Key | Default | Extra          |
+--------------+--------------+------+-----+---------+----------------+
| id           | bigint       | NO   | PRI | NULL    | auto_increment |
| username     | varchar(100) | NO   | UNI | NULL    |                |
| phone_number | varchar(20)  | YES  |     | NULL    |                |
+--------------+--------------+------+-----+---------+----------------+
3 rows in set (0.03 sec)

mysql> DESCRIBE customer_orders;
+------------+-------------+------+-----+---------+----------------+
| Field      | Type        | Null | Key | Default | Extra          |
+------------+-------------+------+-----+---------+----------------+
| id         | bigint      | NO   | PRI | NULL    | auto_increment |
| order_date | date        | NO   |     | NULL    |                |
| status     | varchar(30) | NO   |     | NULL    |                |
| user_id    | bigint      | NO   | MUL | NULL    |                |
+------------+-------------+------+-----+---------+----------------+
4 rows in set (0.00 sec)

mysql> DESCRIBE order_items;
+------------+---------------+------+-----+---------+----------------+
| Field      | Type          | Null | Key | Default | Extra          |
+------------+---------------+------+-----+---------+----------------+
| id         | bigint        | NO   | PRI | NULL    | auto_increment |
| order_id   | bigint        | NO   | MUL | NULL    |                |
| product_id | bigint        | NO   | MUL | NULL    |                |
| quantity   | int           | NO   |     | NULL    |                |
| price      | decimal(10,2) | NO   |     | NULL    |                |
+------------+---------------+------+-----+---------+----------------+
5 rows in set (0.00 sec)

mysql> SELECT * FROM products;
+----+----------------+--------------+----------+----------------+
| id | name           | sku          | price    | stock_quantity |
+----+----------------+--------------+----------+----------------+
|  1 | Laptop         | LAPTOP-001   | 35000.00 |             10 |
|  2 | Wireless Mouse | MOUSE-001    |   750.00 |             25 |
|  3 | Keyboard       | KEYBOARD-001 |  1200.00 |             15 |
+----+----------------+--------------+----------+----------------+
3 rows in set (0.01 sec)

mysql> SELECT * FROM users;
+----+-------------+--------------+
| id | username    | phone_number |
+----+-------------+--------------+
|  1 | alex_shop   | 09171234567  |
|  2 | maria_store | 09181234567  |
|  3 | john_buyer  | 09191234567  |
+----+-------------+--------------+
3 rows in set (0.00 sec)

mysql> SELECT * FROM customer_orders;
+----+------------+-----------+---------+
| id | order_date | status    | user_id |
+----+------------+-----------+---------+
|  1 | 2026-11-20 | CONFIRMED |       1 |
|  2 | 2026-11-21 | PENDING   |       2 |
|  3 | 2026-11-22 | SHIPPED   |       3 |
+----+------------+-----------+---------+
3 rows in set (0.00 sec)

mysql> USE webdev2_week13;
Database changed
mysql>
mysql> SELECT * FROM customer_orders ORDER BY id;
+----+------------+-----------+---------+
| id | order_date | status    | user_id |
+----+------------+-----------+---------+
|  1 | 2026-11-20 | CONFIRMED |       1 |
|  2 | 2026-11-21 | PENDING   |       2 |
|  3 | 2026-11-22 | SHIPPED   |       3 |
+----+------------+-----------+---------+
3 rows in set (0.00 sec)

mysql>
mysql> SELECT * FROM order_items ORDER BY id;
+----+----------+------------+----------+----------+
| id | order_id | product_id | quantity | price    |
+----+----------+------------+----------+----------+
|  1 |        1 |          1 |        1 | 35000.00 |
|  2 |        1 |          2 |        3 |   750.00 |
|  3 |        2 |          3 |        1 |  1200.00 |
|  4 |        3 |          2 |        1 |   750.00 |
+----+----------+------------+----------+----------+
4 rows in set (0.00 sec)

mysql> SELECT id, name, stock_quantity
    -> FROM products
    -> WHERE id = 1;
+----+--------+----------------+
| id | name   | stock_quantity |
+----+--------+----------------+
|  1 | Laptop |              9 |
+----+--------+----------------+
1 row in set (0.00 sec)

mysql> USE webdev2_week13;
Database changed
mysql>
mysql> SELECT id, name, stock_quantity
    -> FROM products
    -> WHERE id = 1;
+----+--------+----------------+
| id | name   | stock_quantity |
+----+--------+----------------+
|  1 | Laptop |              9 |
+----+--------+----------------+
1 row in set (0.00 sec)

mysql>
mysql> SELECT COUNT(*) AS order_count
    -> FROM customer_orders;
+-------------+
| order_count |
+-------------+
|           3 |
+-------------+
1 row in set (0.00 sec)

mysql>
mysql> SELECT COUNT(*) AS item_count
    -> FROM order_items;
+------------+
| item_count |
+------------+
|          4 |
+------------+
1 row in set (0.00 sec)

mysql> SELECT id, name, stock_quantity
    -> FROM products
    -> WHERE id = 1;
+----+--------+----------------+
| id | name   | stock_quantity |
+----+--------+----------------+
|  1 | Laptop |              9 |
+----+--------+----------------+
1 row in set (0.00 sec)

mysql>
mysql> SELECT COUNT(*) AS order_count
    -> FROM customer_orders;
+-------------+
| order_count |
+-------------+
|           3 |
+-------------+
1 row in set (0.00 sec)

mysql>
mysql> SELECT COUNT(*) AS item_count
    -> FROM order_items;
+------------+
| item_count |
+------------+
|          4 |
+------------+
1 row in set (0.00 sec)

mysql>
