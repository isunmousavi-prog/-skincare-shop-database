# Skincare Shop Database

A relational MySQL database for an online skincare shop. It stores brands, categories, products, customers, orders, payments, and reviews. The SQL examples show how to filter and categorize products, view customer spending and product ratings using joins, test a stored procedure and trigger, and validate data constraints.

## Database design

| Table | What it stores |
| --- | --- |
| `Brands` | Brand name and country of origin |
| `Categories` | Product category name and description |
| `Products` | Product name, price, stock, target skin type, and key ingredient |
| `Customers` | Customer contact details, registration date, country, and skin type |
| `Orders` | Customer order date, total amount, and order status |
| `Order_Details` | Products, quantities, and unit prices for each order |
| `Transactions` | Payment date, payment method, and amount for each order |
| `Reviews` | Customer ratings (1–5) and comments for products |
| `Order_Log` | Automatic log of newly inserted orders created by a trigger |

Each product belongs to one brand and one category. Each order belongs to one customer, and `Order_Details` connects orders to specific products. A customer can place multiple orders and leave multiple reviews. The database enforces unique emails, brand names, and category names, along with a positive price constraint on products (`CHECK (price > 0)`).

## Files in this repository

- `Aysan.schema.sql` – Creates the `skincare_shop` database, all 9 tables, primary keys, foreign keys, and constraints.
- `insert_data.sql` – Adds realistic sample data (5 brands, 10 products, 6 customers, orders, payments, and reviews).
- `queries.sql` – Contains CRUD operations, filtering (`CASE`), `IS NULL`, multi-table joins, aggregations, a subquery, the `CheckStock` stored procedure, and the `log_order_insert` trigger.

## How to run

Open the SQL files in MySQL Workbench and connect to a MySQL 8 server.

1. Run `Aysan.schema.sql` to create the `skincare_shop` database and all 9 tables in order.
2. Run `insert_data.sql` to populate the tables with sample records.
3. Run `queries.sql` to execute the filtering, join, aggregation, and subquery examples, as well as the `CheckStock` stored procedure and `log_order_insert` trigger.

Run the negative-price test on its own. MySQL should reject it with error `3819` because it violates the `CHECK (price > 0)` constraint on the `Products` table.
