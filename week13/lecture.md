# Week 13 – Connected Database Foundation and Views

## 1. Baseline Database Audit

The existing databases were checked before making changes. A separate database named `webdev2_week13` was created for this project to avoid modifying existing databases.

The database contains four related tables: `users`, `products`, `customer_orders`, and `order_items`. All tables use InnoDB and have appropriate primary keys, foreign keys, and constraints.

## 2. Entity Relationship and Normalization

The database has the following relationships:

- One user can have many customer orders.
- One customer order can have many order items.
- One product can appear in many order items.
- The `order_items` table connects orders and products.

The primary key of `order_items` is `id`. It determines the other attributes in that row, including `order_id`, `product_id`, `quantity`, and `price`.

Separating the data into related tables helps prevent duplicate information and insertion, update, and deletion anomalies.

## 3. Views and Tables

A table stores actual records in the database. A view is a saved SQL query that displays data from one or more tables.

The project uses a view named `order_report`. It joins users, customer orders, order items, and products to display an order report. When the base table records are updated, the view reflects those changes without needing to recreate it.

## 4. Application-to-Database Read Flow

The Spring Boot application retrieves product records through the following process:

1. The client sends a GET request to `/api/products`.
2. The Product Controller receives the request.
3. The Product Service handles the request.
4. The Product Repository retrieves product records from MySQL.
5. The database returns the product records.
6. Spring Boot returns the records as JSON.

The application was tested successfully using the `webdev2_week13` database. It returned three products: Laptop, Wireless Mouse, and Keyboard.

## 5. Database Security

Database passwords and other sensitive credentials should not be committed to GitHub or included in source code. They should be stored using environment variables or external configuration.

This helps prevent unauthorized access to the database and protects sensitive project information.

## 6. Week 13 Requirements Summary

- [x] Checked the existing database environment.
- [x] Created related database tables with constraints.
- [x] Inserted sample records.
- [x] Created a JOIN-based order report view.
- [x] Tested view updates and database constraints.
- [x] Connected the Spring Boot application to MySQL and tested a database read.
- [x] Prepared evidence screenshots.