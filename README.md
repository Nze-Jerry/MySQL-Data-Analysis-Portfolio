# MySQL Retail Sales Analysis — SQL Case Study

**MySQL 8 | Relational modelling | Joins | CTEs | Window functions**

A reproducible practice project using a fictional retail database to answer business questions about revenue, order value, category performance and repeat purchasing.

## Dataset
40 fictional customers, 15 products, 150 orders and 300 order lines across January–March 2026. The four CSV tables use synthetic identifiers and contain no personal information.

## Reference results
| Metric | Synthetic result |
| --- | ---: |
| Completed orders | 137 |
| Completed-order revenue | 47,350.50 |
| Average order value | 345.62 |

Amounts are fictional currency units. Revenue excludes cancelled orders and ignores tax, discounts and returns, which are not modelled.

## Files and workflow
- [Data tables](data/): customers, products, orders, order_items.
- [Schema](sql/schema.sql): keys and relationships.
- [Six analytical queries](sql/analysis.sql): KPIs, category and monthly trends, repeat customers, product ranking and regional performance.
- [Reference query results](analysis/reference-results.md): independently computed from the synthetic rows using the included SELECT statements.
- [Setup and metric definitions](docs/setup.md).

## Skills demonstrated by this starter
Table design, primary and foreign keys, multi-table joins, aggregations, distinct order counts, conditional aggregation, common table expressions and window ranking. MySQL 8 execution has not been tested; the analytical queries were executed with SQLite-compatible syntax for verification.

## Next step
Run the project in MySQL Workbench, capture your own query results and add your interpretation. This generated starter is not evidence that the portfolio owner personally authored or executed these queries.

**Jerry Patrick | Data Analyst**
[GitHub portfolio](https://github.com/Nze-Jerry)
