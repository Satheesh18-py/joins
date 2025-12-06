 CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product VARCHAR(100),
    amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
 INSERT INTO customers (customer_id, name, email) VALUES
(1, 'Arun', 'arun@gmail.com'),
(2, 'Priya', 'priya@gmail.com'),
(3, 'Karthik', 'karthik@gmail.com'),
(4, 'Lakshmi', 'lakshmi@gmail.com'),
(5, 'Vijay', 'vijay@gmail.com');
 INSERT INTO orders (order_id, customer_id, product, amount) VALUES
(101, 1, 'Laptop', 55000),
(102, 2, 'Mobile', 15000),
(103, 1, 'Mouse', 700),
(104, 4, 'Keyboard', 1200),
(105, 3, 'Headphones', 2500);
 SELECT customers.name, orders.product, orders.amount
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id;
 SELECT customers.name, orders.product, orders.amount
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id;