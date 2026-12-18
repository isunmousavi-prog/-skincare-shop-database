# Skincare Shop Relational Database (MySQL 8)

**Student:** Aysan Mousavi (GH1060758)  
**Module:** B103E – Databases & Big Data  
**Date:** December 2026  

## Overview
This project designs and implements a normalized (3NF) relational database for an online skincare shop using MySQL 8. It manages products, brands, categories, customers, orders, payments, reviews, and automated order logging.

## Files in This Repository
- `Aysan.schema.sql` – Creates the `skincare_shop` database, all 9 tables, primary keys, foreign keys, and constraints (`UNIQUE`, `CHECK (price > 0)`).
- `insert_data.sql` – Inserts sample data including 5 skincare brands (e.g., The Ordinary, CeraVe, COSRX), 10 products, 6 customers, orders, payments, and reviews.
- `queries.sql` – Contains CRUD operations, filtering (`CASE`), `IS NULL`, multi-table joins, aggregations (`AVG`, `COUNT`, `SUM`, `GROUP BY`, `HAVING`), a subquery, the `CheckStock` stored procedure, and the `log_order_insert` trigger.
- `B103E Databases Project.pdf` – Full project report including the ER diagram, query outputs, and constraint violation test.

## How to Run
1. Execute `Aysan.schema.sql` in MySQL 8 to create the schema.
2. Execute `insert_data.sql` to populate the tables.
3. Execute `queries.sql` to test the queries, stored procedure, and trigger.
