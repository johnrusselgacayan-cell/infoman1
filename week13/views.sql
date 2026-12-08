Enter password: ************
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 21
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
mysql> CREATE OR REPLACE VIEW order_report AS
    -> SELECT
    ->     co.id AS order_id,
    ->     co.order_date,
    ->     u.username AS customer_name,
    ->     co.status AS order_status,
    ->     p.name AS product_name,
    ->     p.sku AS product_sku,
    ->     oi.quantity,
    ->     oi.price AS item_price,
    ->     (oi.quantity * oi.price) AS total_amount
    -> FROM customer_orders co
    -> JOIN users u
    ->     ON co.user_id = u.id
    -> JOIN order_items oi
    ->     ON co.id = oi.order_id
    -> JOIN products p
    ->     ON oi.product_id = p.id;
Query OK, 0 rows affected (0.01 sec)

mysql>
