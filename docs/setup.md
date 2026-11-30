# Setup

Create a new empty test database in MySQL 8, select it, and run `sql/schema.sql`. Use the MySQL Workbench Table Data Import Wizard to load the corresponding CSV files into the existing tables in this order: customers, products, orders, order_items. Exclude the header row and verify field mapping. Then execute `sql/analysis.sql`. Compare output to `analysis/reference-results.md`.

Relationships: customers 1-to-many orders; orders 1-to-many order_items; products 1-to-many order_items. The order item key is (order_id, line_no).

Revenue = sum quantity × line unit price for completed orders. Average order value = revenue / distinct completed orders. Repeat customer = customer with at least two completed orders. DENSE_RANK includes ties. No tax, refunds, profit, or discounts are modelled.

Use a test database; do not execute on production data. No destructive statements are included.
