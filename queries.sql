-- 1. Check total rows in each table
SELECT 
(SELECT COUNT(*) FROM customers) AS total_customers,
(SELECT COUNT(*) FROM products) AS total_products,
(SELECT COUNT(*) FROM orders) AS total_orders;

-- 2. Show unique product categories
SELECT DISTINCT category FROM products ORDER BY category;

-- 3. Top 5 most expensive products
SELECT product_name, category, price FROM products ORDER BY price DESC LIMIT 5;

-- 4. Affordable books under 1000
SELECT product_name, price FROM products WHERE category = 'Books' AND price < 1000;

-- 5. Customers from Delhi
SELECT customer_id, full_name, city, signup_date FROM customers WHERE city = 'Delhi';

-- 6. Calculate line_total (price * quantity) for top 10 orders
SELECT 
o.order_id,
c.full_name,
p.product_name,
p.price,
o.quantity,
(p.price * o.quantity) AS line_total
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
ORDER BY line_total DESC
LIMIT 10;

-- 7. Total revenue per category
SELECT 
p.category,
SUM(o.quantity) AS total_units,
SUM(p.price * o.quantity) AS total_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;

-- 8. Stretch Goal: Customers who joined in the last 90 days
SELECT customer_id, full_name, city, signup_date
FROM customers
WHERE signup_date >= date('2026-12-18', '-90 days')
ORDER BY signup_date DESC;
