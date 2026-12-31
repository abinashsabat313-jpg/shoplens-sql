-- TEST 1: Verify CHECK (quantity > 0) rejects bad data (must fail with CHECK constraint error)
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 0, 7499.00);

-- QUERY 1: Join orders, order_items, products, and customers into one readable list
SELECT 
    o.order_id,
    o.order_date,
    c.full_name AS customer_name,
    c.city,
    p.product_name,
    p.category,
    oi.quantity,
    oi.unit_price,
    (oi.quantity * oi.unit_price) AS line_total
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
ORDER BY o.order_id ASC, oi.order_item_id ASC;

-- QUERY 2: Total revenue and units sold per category (GROUP BY)
SELECT 
    p.category,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.unit_price) AS category_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;

-- QUERY 3: Total revenue per month (GROUP BY using SQLite strftime)
SELECT 
    strftime('%Y-%m', o.order_date) AS order_month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * oi.unit_price) AS monthly_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY order_month
ORDER BY order_month ASC;

-- QUERY 4: Customers who spent more than ₹15,000 total (GROUP BY + HAVING)
SELECT 
    c.customer_id,
    c.full_name,
    c.city,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * oi.unit_price) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.full_name, c.city
HAVING SUM(oi.quantity * oi.unit_price) > 15000
ORDER BY total_spent DESC;

-- QUERY 5: Find products that have NEVER been ordered (LEFT JOIN)
SELECT 
    p.product_id,
    p.product_name,
    p.category,
    p.price
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
WHERE oi.order_item_id IS NULL;

-- QUERY 6 (Stretch Goal): Average Order Value (AOV) per customer city, sorted highest to lowest
WITH order_totals AS (
    SELECT 
        o.order_id,
        c.city,
        SUM(oi.quantity * oi.unit_price) AS order_total
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY o.order_id, c.city
)
SELECT 
    city,
    COUNT(order_id) AS total_orders,
    ROUND(AVG(order_total), 2) AS avg_order_value
FROM order_totals
GROUP BY city
ORDER BY avg_order_value DESC;
