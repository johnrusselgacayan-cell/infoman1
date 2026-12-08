Enter password: ************
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 20
Server version: 8.0.46 MySQL Community Server - GPL

Copyright (c) 2000, 2026, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql>
mysql> USE webdev2_week13;
Database changed
mysql>
mysql> INSERT INTO users (id, username, phone_number) VALUES
    -> (1, 'alex_shop', '09171234567'),
    -> (2, 'maria_store', '09181234567'),
    -> (3, 'john_buyer', '09191234567');
Query OK, 3 rows affected (0.00 sec)
Records: 3  Duplicates: 0  Warnings: 0

mysql>
mysql> INSERT INTO products (id, name, sku, price, stock_quantity) VALUES
    -> (1, 'Laptop', 'LAPTOP-001', 35000.00, 10),
    -> (2, 'Wireless Mouse', 'MOUSE-001', 750.00, 25),
    -> (3, 'Keyboard', 'KEYBOARD-001', 1200.00, 15);
Query OK, 3 rows affected (0.00 sec)
Records: 3  Duplicates: 0  Warnings: 0

mysql>
mysql> INSERT INTO customer_orders (id, order_date, status, user_id) VALUES
    -> (1, '2026-11-20', 'CONFIRMED', 1),
    -> (2, '2026-11-21', 'PENDING', 2),
    -> (3, '2026-11-22', 'SHIPPED', 3);
Query OK, 3 rows affected (0.00 sec)
Records: 3  Duplicates: 0  Warnings: 0

mysql>
mysql> INSERT INTO order_items (id, order_id, product_id, quantity, price) VALUES
    -> (1, 1, 1, 1, 35000.00),
    -> (2, 1, 2, 2, 750.00),
    -> (3, 2, 3, 1, 1200.00),
    -> (4, 3, 2, 1, 750.00);
Query OK, 4 rows affected (0.00 sec)
Records: 4  Duplicates: 0  Warnings: 0

mysql>
