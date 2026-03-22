CREATE DATABASE BANKING;
USE BANKING;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100) unique,
    phone VARCHAR(20)
);

INSERT INTO customers (name, email, phone) VALUES
('Aman Singh', 'aman@gmail.com', '9876543210'),
('Priya Sharma', 'priya@gmail.com', '9988776655'),
('Rahul Jain', 'rahul@yahoo.com', '9123456780'),
('Karan Patel', 'karan@mail.com', '9012345678');


CREATE TABLE accounts (
    account_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    account_type VARCHAR(20),
    balance DECIMAL(15,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO accounts (customer_id, account_type, balance) VALUES
(1, 'Savings', 50000),
(1, 'Current', 120000),
(2, 'Savings', 150000),
(3, 'Savings', 45000),


CREATE TABLE transactions (
    tx_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT,
    tx_date DATETIME,
    amount DECIMAL(12,2),
    tx_type VARCHAR(10),
    status VARCHAR(20),
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);

INSERT INTO transactions (account_id, tx_date, amount, tx_type, status) VALUES
(1, NOW(), 10000, 'Debit', 'Success'),
(1, NOW(), 2500, 'Credit', 'Success'),
(2, NOW(), 50000, 'Debit', 'Failed'),
(3, NOW(), 20000, 'Debit', 'Success'),
(4, NOW(), 15000, 'Credit', 'Success');


