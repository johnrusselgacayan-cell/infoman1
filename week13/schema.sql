Enter password: ************
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 19
Server version: 8.0.46 MySQL Community Server - GPL

Copyright (c) 2000, 2026, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql>
mysql> CREATE DATABASE IF NOT EXISTS webdev2_week13;
Query OK, 1 row affected (0.01 sec)

mysql>
mysql> USE webdev2_week13;
Database changed
mysql>
mysql> CREATE TABLE users (
    ->     id BIGINT AUTO_INCREMENT PRIMARY KEY,
    ->     username VARCHAR(100) NOT NULL UNIQUE,
    ->     phone_number VARCHAR(20)
    -> ) ENGINE=InnoDB;
Query OK, 0 rows affected (0.04 sec)

mysql>
mysql> CREATE TABLE products (
    ->     id BIGINT AUTO_INCREMENT PRIMARY KEY,
    ->     name VARCHAR(150) NOT NULL,
    ->     sku VARCHAR(50) NOT NULL UNIQUE,
    ->     price DECIMAL(10,2) NOT NULL,
    ->     stock_quantity INT NOT NULL,
    ->     CONSTRAINT chk_product_price CHECK (price > 0),
    ->     CONSTRAINT chk_product_stock CHECK (stock_quantity >= 0)
    -> ) ENGINE=InnoDB;
Query OK, 0 rows affected (0.02 sec)

mysql>
mysql> CREATE TABLE customer_orders (
    ->     id BIGINT AUTO_INCREMENT PRIMARY KEY,
    ->     order_date DATE NOT NULL,
    ->     status VARCHAR(30) NOT NULL,
    ->     user_id BIGINT NOT NULL,
    ->     CONSTRAINT fk_order_user
    ->         FOREIGN KEY (user_id) REFERENCES users(id),
    ->     CONSTRAINT chk_order_status
    ->         CHECK (status IN ('PENDING', 'CONFIRMED', 'SHIPPED', 'CANCELLED'))
    -> ) ENGINE=InnoDB;
Query OK, 0 rows affected (0.03 sec)

mysql>
mysql> CREATE TABLE order_items (
    ->     id BIGINT AUTO_INCREMENT PRIMARY KEY,
    ->     order_id BIGINT NOT NULL,
    ->     product_id BIGINT NOT NULL,
    ->     quantity INT NOT NULL,
    ->     price DECIMAL(10,2) NOT NULL,
    ->     CONSTRAINT fk_item_order
    ->         FOREIGN KEY (order_id) REFERENCES customer_orders(id),
    ->     CONSTRAINT fk_item_product
    ->         FOREIGN KEY (product_id) REFERENCES products(id),
    ->     CONSTRAINT chk_item_quantity CHECK (quantity > 0),
    ->     CONSTRAINT chk_item_price CHECK (price > 0)
    -> ) ENGINE=InnoDB;
Query OK, 0 rows affected (0.02 sec)

mysql>
