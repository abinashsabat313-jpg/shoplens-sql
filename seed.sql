-- Insert 15 Customers
INSERT INTO customers (full_name, email, city, signup_date) VALUES
('Aarav Sharma', 'aarav.sharma@example.com', 'Delhi', '2026-08-10'),
('Diya Patel', 'diya.patel@example.com', 'Mumbai', '2026-08-15'),
('Rohan Verma', 'rohan.verma@example.com', 'Bengaluru', '2026-09-01'),
('Ananya Iyer', 'ananya.iyer@example.com', 'Chennai', '2026-09-12'),
('Vikram Singh', 'vikram.singh@example.com', 'Delhi', '2026-09-20'),
('Meera Nair', 'meera.nair@example.com', 'Bengaluru', '2026-09-28'),
('Kabir Gupta', 'kabir.gupta@example.com', 'Pune', '2026-10-05'),
('Sneha Reddy', 'sneha.reddy@example.com', 'Hyderabad', '2026-10-14'),
('Arjun Joshi', 'arjun.joshi@example.com', 'Mumbai', '2026-10-22'),
('Kavya Menon', 'kavya.menon@example.com', 'Bengaluru', '2026-11-02'),
('Siddharth Malhotra', 'sid.malhotra@example.com', 'Delhi', '2026-11-11'),
('Pooja Deshmukh', 'pooja.d@example.com', 'Pune', '2026-11-19'),
('Aditya Kulkarni', 'aditya.k@example.com', 'Mumbai', '2026-12-01'),
('Neha Kapoor', 'neha.kapoor@example.com', 'Delhi', '2026-12-10'),
('Rahul Bose', 'rahul.bose@example.com', 'Kolkata', '2026-12-18');

-- Insert 20 Products across 4 categories
INSERT INTO products (product_name, category, price) VALUES
('Wireless Headphones', 'Electronics', 7499.00),
('Mechanical Keyboard', 'Electronics', 4299.00),
('USB-C Fast Charger', 'Electronics', 1899.00),
('27-inch IPS Monitor', 'Electronics', 16500.00),
('Bluetooth Speaker', 'Electronics', 2499.00),
('French Press Coffee Maker', 'Home', 1599.00),
('Ceramic Coffee Dripper', 'Home', 899.00),
('Memory Foam Cushion', 'Home', 1299.00),
('LED Smart Desk Lamp', 'Home', 2199.00),
('Insulated Water Flask', 'Home', 999.00),
('Cotton Hoodie', 'Apparel', 1799.00),
('Chino Trousers', 'Apparel', 2299.00),
('Running Sneakers', 'Apparel', 3999.00),
('Linen Casual Shirt', 'Apparel', 1699.00),
('Canvas Backpack', 'Apparel', 2599.00),
('Designing Data-Intensive Apps', 'Books', 1450.00),
('Clean Code', 'Books', 850.00),
('Atomic Habits', 'Books', 499.00),
('The Pragmatic Programmer', 'Books', 1199.00),
('SQL Performance Explained', 'Books', 950.00);

-- Insert 40 Orders
INSERT INTO orders (customer_id, product_id, quantity, order_date) VALUES
(1, 1, 1, '2026-09-02'), (2, 11, 2, '2026-09-05'), (3, 16, 1, '2026-09-10'),
(4, 6, 1, '2026-09-15'), (5, 2, 1, '2026-09-22'), (1, 3, 2, '2026-09-25'),
(6, 17, 1, '2026-10-01'), (7, 13, 1, '2026-10-06'), (8, 9, 1, '2026-10-15'),
(2, 18, 3, '2026-10-18'), (9, 4, 1, '2026-10-24'), (3, 7, 2, '2026-10-27'),
(10, 14, 2, '2026-11-03'), (5, 10, 2, '2026-11-05'), (1, 19, 1, '2026-11-08'),
(11, 5, 1, '2026-11-12'), (6, 8, 1, '2026-11-14'), (12, 12, 2, '2026-11-20'),
(4, 20, 1, '2026-11-22'), (7, 3, 1, '2026-11-25'), (9, 15, 1, '2026-11-28'),
(13, 1, 1, '2026-12-02'), (2, 6, 1, '2026-12-04'), (8, 16, 1, '2026-12-05'),
(10, 11, 1, '2026-12-07'), (14, 18, 2, '2026-12-11'), (3, 2, 1, '2026-12-12'),
(11, 13, 1, '2026-12-14'), (5, 17, 1, '2026-12-15'), (15, 9, 1, '2026-12-19'),
(1, 10, 3, '2026-12-20'), (12, 14, 1, '2026-12-21'), (13, 3, 2, '2026-12-22'),
(6, 5, 1, '2026-12-22'), (14, 15, 1, '2026-12-23'), (9, 20, 1, '2026-12-24'),
(4, 12, 1, '2026-12-24'), (15, 19, 1, '2026-12-25'), (7, 8, 2, '2026-12-26'),
(10, 1, 1, '2026-12-27');
