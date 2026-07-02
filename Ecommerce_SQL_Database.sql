-- Simple Ecommerce Database for MySQL

CREATE DATABASE IF NOT EXISTS ecommerce;
USE ecommerce;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_details (
    order_detail_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers VALUES
(1,'Aarav','Mumbai'),
(2,'Pushti','Ahmedabad'),
(3,'Riya','Delhi'),
(4,'Karan','Pune'),
(5,'Neha','Surat');

INSERT INTO products VALUES
(101,'Laptop','Electronics',55000),
(102,'Mouse','Electronics',800),
(103,'Chair','Furniture',3500),
(104,'Table','Furniture',6500),
(105,'Headphones','Electronics',2500);

INSERT INTO orders VALUES
(1001,1,'2026-06-01'),
(1002,2,'2026-06-02'),
(1003,3,'2026-06-03'),
(1004,2,'2026-06-05'),
(1005,5,'2026-06-07');

INSERT INTO order_details VALUES
(1,1001,101,1),
(2,1001,102,2),
(3,1002,105,1),
(4,1003,103,4),
(5,1004,104,1),
(6,1005,102,3);
