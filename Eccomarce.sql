CREATE DATABASE If not exists ECOMMERCE;
USE ECOMMERCE;


CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50)
);

INSERT INTO customers (name, email, city) VALUES
('Rohit Kumar', 'rohit@gmail.com', 'Delhi'),
('Simran Kaur', 'simran@gmail.com', 'Chandigarh'),
('Manish Gupta', 'manish@yahoo.com', 'Delhi'),
('Anjali Singh', 'anjali@mail.com', 'Mumbai'),
('Priya Jain', 'priya@mail.com', 'Pune'),
('Aman Verma', 'aman@mail.com', 'Chennai');


CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);

INSERT INTO products (product_name, category, price, stock) VALUES
('iPhone 15', 'Mobiles', 79999, 20),
('Laptop HP', 'Computers', 55000, 15),
('Samsung TV', 'Electronics', 35000, 10),
('Nike Shoes', 'Fashion', 4500, 50),
('School Bag', 'Accessories', 900, 80),
('Boat Headphones', 'Audio', 1500, 40);


CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2024-03-01', 79999),
(2, '2024-03-02', 55000),
(3, '2024-03-05', 35000),
(1, '2024-03-06', 1500),
(4, '2024-03-07', 4500);

CREATE TABLE order_items (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO order_items (order_id, product_id, quantity, price) VALUES
(1, 1, 1, 79999),
(2, 2, 1, 55000),
(3, 3, 1, 35000),
(4, 6, 1, 1500),
(5, 4, 1, 4500);
