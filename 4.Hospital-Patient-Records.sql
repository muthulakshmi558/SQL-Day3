CREATE DATABASE hospital_db;
USE hospital_db;

-- Patients table
CREATE TABLE patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    birth_date DATE,
    gender VARCHAR(10)
);

-- Doctors table
CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    specialization VARCHAR(100)
);

-- Appointments table
CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    date DATE,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

-- Treatments table
CREATE TABLE treatments (
    treatment_id INT PRIMARY KEY AUTO_INCREMENT,
    appointment_id INT,
    description TEXT,
    cost DECIMAL(10, 2),
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);


-- Doctors
INSERT INTO doctors (name, specialization) VALUES
('Dr. Meena', 'Cardiology'),
('Dr. Ravi', 'Orthopedics'),
('Dr. Anjali', 'Dermatology'),
('Dr. Khan', 'Neurology');

-- Patients
INSERT INTO patients (name, birth_date, gender) VALUES
('Arjun', '1990-05-15', 'Male'),
('Sita', '1988-05-15', 'Female'),
('Rahul', '1992-09-23', 'Male'),
('Lakshmi', '1990-05-15', 'Female'),
('Karan', '1985-07-11', 'Male');

-- Appointments
INSERT INTO appointments (patient_id, doctor_id, date) VALUES
(1, 1, '2025-07-01'),
(2, 1, '2025-07-03'),
(3, 2, '2025-07-05'),
(4, 1, '2025-07-06'),
(5, 3, '2025-07-07');

-- Treatments
INSERT INTO treatments (appointment_id, description, cost) VALUES
(1, 'Heart check-up', 2500.00),
(2, 'ECG', 1800.00),
(3, 'Knee X-ray', 1200.00),
(4, 'Stress Test', 3000.00),
(5, 'Skin Allergy Test', 900.00);

-- 1. Total patients treated per doctor
SELECT 
    d.doctor_id,
    d.name AS doctor_name,
    COUNT(DISTINCT a.patient_id) AS total_patients
FROM 
    doctors d
INNER JOIN appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.name;

-- 2. Average treatment cost per doctor
SELECT 
    d.doctor_id,
    d.name AS doctor_name,
    AVG(t.cost) AS avg_treatment_cost
FROM 
    doctors d
INNER JOIN appointments a ON d.doctor_id = a.doctor_id
INNER JOIN treatments t ON a.appointment_id = t.appointment_id
GROUP BY d.doctor_id, d.name;

-- 3. Doctors who treated more than 10 patients
SELECT 
    d.doctor_id,
    d.name AS doctor_name,
    COUNT(DISTINCT a.patient_id) AS total_patients
FROM 
    doctors d
INNER JOIN appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.name
HAVING COUNT(DISTINCT a.patient_id) > 10;

-- 4. INNER JOIN between Appointments and Doctors
SELECT 
    a.appointment_id,
    a.patient_id,
    d.doctor_id,
    d.name AS doctor_name,
    a.date
FROM 
    appointments a
INNER JOIN doctors d ON a.doctor_id = d.doctor_id;

-- 5. RIGHT JOIN to get all doctors (even those with no appointments)
SELECT 
    d.doctor_id,
    d.name AS doctor_name,
    a.appointment_id,
    a.patient_id
FROM 
    appointments a
RIGHT JOIN doctors d ON a.doctor_id = d.doctor_id;

-- 6. SELF JOIN on patients to find those with same birth date
SELECT 
    p1.patient_id AS patient1_id,
    p1.name AS patient1_name,
    p2.patient_id AS patient2_id,
    p2.name AS patient2_name,
    p1.birth_date
FROM 
    patients p1
JOIN patients p2 
    ON p1.birth_date = p2.birth_date 
    AND p1.patient_id < p2.patient_id;
