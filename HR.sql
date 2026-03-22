CREATE DATABASE if not Exists HRMS;
USE HRMS;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(50) NOT NULL
);

INSERT INTO departments (dept_name)
VALUES
('HR'),
('IT'),
('Finance'),
('Sales'),
('Marketing');

CREATE TABLE managers (
    manager_id INT PRIMARY KEY,
    manager_name VARCHAR(100),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(dept_id)
);

INSERT INTO managers (manager_name, department_id) VALUES
('Ramesh Kumar', 1),
('Sanjay Mehta', 2),
('Anita Sharma', 3),
('Sontu Sharma', 4);


CREATE TABLE employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    salary DECIMAL(10,2),
    joining_date DATE,
    dept_id INT,
    manager_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
    FOREIGN KEY (manager_id) REFERENCES managers(manager_id)
);

INSERT INTO employees (name, salary, joining_date, dept_id, manager_id) VALUES
('Riya Verma', 72000, '2022-08-02', 2, 1),
('John Doe', 45000, '2023-06-15', 1, NULL),
('Meena Gupta', 95000, '2021-03-20', 3, NULL),
('Arjun Patel', 60000, '2024-01-04', 4, 1),
('Simran Kaur', 50000, '2022-11-19', 5, 4),
('Rahul Jain', 47000, '2023-02-22', 1, 3);


