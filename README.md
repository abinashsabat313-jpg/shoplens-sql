# ShopLens — Core SQL E-Commerce Analysis

A relational SQLite database project modeling an e-commerce store (`customers`, `products`, `orders`, and `order_items`) and answering core business analytics questions.

## Week 1 — Store Schema & Core Queries
- Designed a 3-table schema (`customers`, `products`, `orders`) with primary keys and seeded 75 sample rows.
- Wrote 8 analytical queries covering `WHERE`, `DISTINCT`, `ORDER BY`, `LIMIT`, calculated `line_total`, and a 90-day customer signup window.

![Week 1 Query Results](screenshot.png)

## Week 2 — Normalization, JOINs & Constraints
- Normalized `orders` by moving product line items into `order_items` (`order_id`, `product_id`, `quantity`, `unit_price`) so a single order can hold multiple products.
- Added `FOREIGN KEY`, `NOT NULL`, and `CHECK (quantity > 0)` constraints and verified that zero/negative quantities are rejected.
- Built multi-table `INNER JOIN`, `LEFT JOIN`, and `GROUP BY / HAVING` queries for category revenue, monthly sales, high-spending customers, and average order value by city.

![Week 2 Constraint Check](w2-constraint.png)
![Week 2 Multi-Item Order JOIN](w2-join.png)
