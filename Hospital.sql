CREATE DATABASE HOSPITAL;
USE HOSPITAL;

CREATE TABLE patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    age INT,
    gender VARCHAR(10)
);

INSERT INTO patients (name, age, gender) VALUES
('Ravi Kumar', 45, 'Male'),
('Neha Gupta', 30, 'Female'),
('Amit Verma', 60, 'Male'),
('Sonia Singh', 25, 'Female');

CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    specialty VARCHAR(50)
);

INSERT INTO doctors (name, specialty) VALUES
('Dr. Rakesh', 'Cardiology'),
('Dr. Meena', 'Dermatology'),
('Dr. Arun', 'Orthopedics'),
('Dr. Neelam', 'ENT');

CREATE TABLE appointments (
    appt_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    appt_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

INSERT INTO appointments (patient_id, doctor_id, appt_date, status) VALUES
(1, 1, '2024-02-10', 'Completed'),
(2, 2, '2024-03-02', 'Pending'),
(3, 3, '2024-01-15', 'Completed'),
(4, 4, '2024-03-05', 'Pending'),
(2, 1, '2024-03-08', 'Completed');

