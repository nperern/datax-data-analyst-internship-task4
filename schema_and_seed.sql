DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    full_name TEXT NOT NULL,
    country TEXT,
    signup_date DATE
);

CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY,
    category_name TEXT NOT NULL
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT NOT NULL,
    category_id INTEGER REFERENCES categories(category_id),
    unit_price NUMERIC(10,2) NOT NULL
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date DATE NOT NULL,
    status TEXT NOT NULL
);

CREATE TABLE order_items (
    order_item_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    discount_pct NUMERIC(5,2) DEFAULT 0
);

CREATE TABLE payments (
    payment_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    amount_paid NUMERIC(10,2),
    payment_method TEXT
);

INSERT INTO customers VALUES
(1, 'Aarav Nair', 'India', '2025-01-10'),
(2, 'Maya Lin', 'Singapore', '2025-02-14'),
(3, 'Liam Brooks', 'USA', '2025-03-01'),
(4, 'Sofia Rossi', NULL, '2025-03-20'),
(5, 'Noah Kim', 'South Korea', '2025-04-05');

INSERT INTO categories VALUES
(1, 'Electronics'),
(2, 'Home & Kitchen'),
(3, 'Accessories');

INSERT INTO products VALUES
(101, 'Wireless Mouse', 1, 25.00),
(102, 'Mechanical Keyboard', 1, 85.00),
(103, 'Air Fryer', 2, 120.00),
(104, 'Laptop Sleeve', 3, 30.00);

INSERT INTO orders VALUES
(1001, 1, '2025-05-01', 'Completed'),
(1002, 1, '2025-05-18', 'Completed'),
(1003, 2, '2025-06-02', 'Completed'),
(1004, 3, '2025-06-15', 'Cancelled'),
(1005, 4, '2025-07-01', 'Completed');

INSERT INTO order_items VALUES
(1, 1001, 101, 2, 0.00),
(2, 1001, 104, 1, 0.10),
(3, 1002, 102, 1, 0.05),
(4, 1003, 103, 1, 0.00),
(5, 1004, 102, 2, 0.00),
(6, 1005, 101, 3, 0.15);

INSERT INTO payments VALUES
(501, 1001, 77.00, 'Card'),
(502, 1002, 80.75, 'UPI'),
(503, 1003, 120.00, 'Card'),
(504, 1005, NULL, 'COD');