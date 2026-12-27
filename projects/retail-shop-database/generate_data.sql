-- Generates made-up retail data for practice.
-- Warning: this empties all six tables first.
TRUNCATE order_items, orders, employees, customers, products, categories RESTART IDENTITY;
SELECT setseed(0.42);

INSERT INTO categories (category_name) VALUES
('Stationery'), ('Food'), ('Clothing'), ('Home'), ('Electronics');

INSERT INTO products (product_name, category_id, price, stock_quantity) VALUES
('Pens 10 Pack', 1, 39.99, 500), ('A4 Paper Ream', 1, 79.99, 300),
('Rooibos Tea', 2, 89.99, 200), ('Coffee 500g', 2, 129.99, 150),
('T-Shirt', 3, 299.99, 100), ('Jeans', 3, 549.99, 80),
('Desk Lamp', 4, 449.99, 60), ('Office Chair', 4, 2499.99, 20),
('Earbuds', 5, 899.99, 50), ('Running Shoes', 3, 1299.99, 40),
('Smartphone', 5, 4999.99, 30), ('Laptop', 5, 12999.99, 15);

INSERT INTO employees (first_name, last_name, position, salary) VALUES
('Thandeka', 'Moyo', 'Store Manager', 35000), ('David', 'Smith', 'Cashier', 12000),
('Priya', 'Naidoo', 'Sales Associate', 15000), ('Johan', 'Pretorius', 'Assistant Manager', 28000),
('Lerato', 'Khumalo', 'Sales Associate', 15000);

INSERT INTO customers (first_name, last_name, email, city, join_date)
SELECT 'Customer', n::text, 'customer' || n || '@example.com',
    (ARRAY['Johannesburg','Pretoria','Cape Town','Durban'])[1 + floor(random() * 4)::int],
    DATE '2025-01-01' + floor(random() * 365)::int
FROM generate_series(1, 100) AS n;

INSERT INTO orders (customer_id, employee_id, order_date, status)
SELECT 1 + floor(random() * 100)::int,
    1 + floor(random() * 5)::int,
    DATE '2026-01-01' + floor(random() * 360)::int,
    CASE WHEN r < 0.85 THEN 'Completed' WHEN r < 0.93 THEN 'Pending' ELSE 'Cancelled' END
FROM (SELECT random() AS r FROM generate_series(1, 600)) AS x;

INSERT INTO order_items (order_id, product_id, quantity, unit_price)
SELECT x.order_id, p.product_id, 1 + floor(random() * 3)::int, p.price
FROM (
    SELECT o.order_id, 1 + floor(power(random(), 2) * 12)::int AS product_id
    FROM orders o
    CROSS JOIN generate_series(1, 1 + o.order_id % 3)
) AS x
INNER JOIN products p ON p.product_id = x.product_id;

SELECT (SELECT COUNT(*) FROM customers) AS customers,
       (SELECT COUNT(*) FROM orders) AS orders,
       (SELECT COUNT(*) FROM order_items) AS order_items;