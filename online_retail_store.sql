CREATE TABLE suppliers
(
supplier_id SERIAL PRIMARY KEY,
supplier_name VARCHAR(100) NOT NULL,
contact_info VARCHAR(150)
);

CREATE TABLE products
(
product_id SERIAL PRIMARY KEY,
product_name VARCHAR(100) NOT NULL,
price NUMERIC(10,2) NOT NULL,
supplier_id INT NOT NULL,

CONSTRAINT fk_supplier
FOREIGN KEY (supplier_id)
REFERENCES suppliers(supplier_id)
);

CREATE TABLE customers
(
customer_id SERIAL PRIMARY KEY,
customer_name VARCHAR(100) NOT NULL,
contact_info VARCHAR(15)
);

CREATE TABLE orders
(
order_id SERIAL PRIMARY KEY,
customer_id INT NOT NULL,
order_date DATE NOT NULL,
total_amount NUMERIC(10,2) NOT NULL,

CONSTRAINT fk_customer
FOREIGN KEY (customer_id)
REFERENCES customers(customer_id)
);

CREATE TABLE order_details
(
order_detail_id SERIAL PRIMARY KEY,
order_id INT NOT NULL,
product_id INT NOT NULL,
quantity INT NOT NULL CHECK(quantity > 0),

CONSTRAINT fk_order
FOREIGN KEY(order_id)
REFERENCES orders(order_id),

CONSTRAINT fk_product
FOREIGN KEY(product_id)
REFERENCES products(product_id)
);

INSERT INTO suppliers (supplier_name, contact_info)
VALUES
('Smart Electronics Co.LLC', 'smart@email.com'),
('Global Electronics', 'global@email.com'),
('Smart Gadgets', 'smartgadgets@email.com'),
('Suntron Electronics', 'suntron@email.com'),
('United Electronics Co.LLC', 'united@email.com')
;

SELECT * FROM suppliers;

INSERT INTO products (product_name, price, supplier_id)
VALUES
('Laptop', 55000, 1),
('Wireless Mouse', 1200, 1),
('Keyboard', 1800, 2),
('Monitor', 15000, 2),
('Headphones', 3500, 5),
('USB Drive', 900, 5),
('Bluetooth Headphone', 1500, 4),
('meta Smart Glass', 25000, 3),
('Muse One Ring', 30000, 3),
('Smart Plug', 1000, 4),
('Ring Video DoorBell', 22000, 3);

SELECT * FROM products;

INSERT INTO customers (customer_name, contact_info)
VALUES
('Ali Ahmed', '9846553210'),
('Sara Khan', '9846553211'),
('John Mathew', '9846553212'),
('Aisha Noor', '9846553213'),
('Rahul S', '9846553214'),
('Jacob Jose', '9846553215');

SELECT * FROM customers;

INSERT INTO orders (customer_id, order_date, total_amount)
VALUES
(1, '2026-08-01', 56200),
(2, '2026-08-02', 16800),
(1, '2026-08-02', 4400),
(3, '2026-08-03', 55000),
(4, '2026-08-03', 1500),
(5, '2026-08-04', 60000),
(6, '2026-08-05', 25000),
(6, '2026-08-06', 1500);

SELECT * FROM orders;

INSERT INTO order_details (order_id, product_id, quantity)
VALUES
(1, 1, 1),   -- Laptop
(1, 2, 1),   -- Wireless Mouse
(2, 4, 1),   -- Monitor
(2, 3, 1),   -- Keyboard
(3, 5, 1),   -- Headphones
(3, 6, 1),   -- USB Drive
(4, 1, 1),   -- Laptop
(5, 7, 1),   -- Bluetooth Headphone
(6, 9, 2),	 -- Muse One Ring qty:2
(7, 8, 1),   -- meta Smart Glass 
(8, 7, 1);   -- Bluetooth Headphone

SELECT * FROM order_details;

--Activity 2
--1.To show all products ordered by a specific customer named 'Jacob Jose',
--including the order date and quantity.
SELECT
c.customer_name,
o.order_id,
o.order_date,
p.product_name,
od.quantity
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN order_details od
ON o.order_id = od.order_id
INNER JOIN products p
ON od.product_id = p.product_id
WHERE c.customer_name = 'Jacob Jose'
ORDER BY o.order_date;

--2.To calculate the total sales for each product.
SELECT
p.product_name,
SUM(od.quantity * p.price) AS total_sales,
SUM(od.quantity) AS total_quantity
FROM products p
INNER JOIN order_details od
ON p.product_id = od.product_id
GROUP BY p.product_name
ORDER BY total_sales;


--3.To Display products that have not been ordered by any customer.
SELECT
p.product_id,
p.product_name,
p.price
FROM products p
LEFT JOIN order_details od
ON p.product_id = od.product_id
WHERE od.product_id IS NULL;