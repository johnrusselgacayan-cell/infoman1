# Week 13 Checkpoint – Connected Database Foundation and Views

## 1. Execution Order

Run the SQL files in this order:

1. `schema.sql` – Creates the database and tables.
2. `seed.sql` – Inserts sample records.
3. `views.sql` – Creates the order report view.

## 2. Database Information

- Database name: `webdev2_week13`
- Database server: MySQL
- MySQL version: `8.0.46`
- Storage engine: InnoDB

## 3. Application Information

- Application: WEBDEV2 Spring Boot project
- Repository location: `C:\Users\jgaca\Documents\webdev2`
- Branch: `week13`
- Database: `webdev2_week13`
- Application port: `8080`
- Product endpoint: `GET /api/products`

### Database Configuration Variables

The application uses these configuration properties:

- `spring.datasource.url`
- `spring.datasource.username`
- `spring.datasource.password`

Database credentials are not included in this document.

## 4. Requirements and Evidence

| Requirement | Evidence |
|---|---|
| Database tables and structure | `schema_inspection.png` |
| JOIN-based view before update | `view_before_update.png` |
| View reflects base table update | `view_after_update.png` |
| UNIQUE constraint rejects duplicate SKU | `unique_constraint_test.png` |
| FOREIGN KEY rejects invalid user ID | `foreign_key_test.png` |
| Spring Boot successfully reads products | `application_read.png` |

## 5. Known Issues

- The application has warnings about Thymeleaf templates and open-in-view configuration.
- These warnings did not prevent the application from starting or retrieving product records.
- The application successfully connected to MySQL and returned three products.

## 6. Change Log

- Created the `webdev2_week13` database.
- Created four related tables.
- Inserted sample users, products, orders, and order items.
- Created the `order_report` view.
- Tested UNIQUE and FOREIGN KEY constraints.
- Tested automatic view updates after changing an order item.
- Connected the Spring Boot application to the Week 13 database.
- Successfully tested `GET /api/products`.