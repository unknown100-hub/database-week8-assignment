-- create a well relational database that contains well designed schemas and tables of a cliinic booking system
-- including tables for patients, doctors, appointments, and treatments.
-- The database should be able to store information about patients, doctors, appointments, and treatments.
-- The database should also be able to store information about the relationships between patients, doctors, appointments
-- and treatments.
CREATE DATABASE clinic_booking_system;
USE clinic_booking_system;
-- Create table for patients
CREATE TABLE patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE
);
-- Create table for doctors
CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    specialty VARCHAR(100)
);
-- Create table for appointments
CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    appointment_date DATETIME NOT NULL,
    reason VARCHAR(255),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);
-- Create table for treatments
CREATE TABLE treatments (
    treatment_id INT PRIMARY KEY AUTO_INCREMENT,
    appointment_id INT,
    treatment_description TEXT,
    treatment_date DATETIME NOT NULL,
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);
-- Insert sample data into patients table
INSERT INTO patients (first_name, last_name, date_of_birth) VALUES
('John', 'Kamau', '1980-05-15'),
('Jane', '  Wanjiku', '1990-07-22'),
('Grace', 'wanjiru', '1975-03-30');
-- Insert sample data into doctors table
INSERT INTO doctors (first_name, last_name, specialty) VALUES
('Dr. Alice', 'Njoki', 'Cardiology'),
('Dr. Bob', 'Otieno', 'Dermatology'),
('Dr. Charlie', 'Mwangi', 'Pediatrics');
-- Insert sample data into appointments table
INSERT INTO appointments (patient_id, doctor_id, appointment_date, reason) VALUES
(1, 1, '2024-07-01 10:00:00', 'Regular check-up'),
(2, 2, '2024-07-02 11:30:00', 'Skin rash consultation'),
(3, 3, '2024-07-03 09:00:00', 'Child vaccination');
-- Insert sample data into treatments table
INSERT INTO treatments (appointment_id, treatment_description, treatment_date) VALUES
(1, 'Blood pressure check and advice on diet', '2024-07-01 10:30:00'),
(2, 'Prescribed topical cream for skin rash', '2024-07-02 12:00:00'),
(3, 'Administered MMR vaccine', '2024-07-03 09:30:00');
-- Query to view all patients
SELECT * FROM patients;
-- Query to view all doctors
SELECT * FROM doctors;
-- Query to view all appointments
SELECT * FROM appointments;
-- Query to view all treatments
SELECT * FROM treatments;
-- Query to view appointments with patient and doctor details
SELECT a.appointment_id, p.first_name AS patient_first_name, p.last_name AS patient_last_name,
       d.first_name AS doctor_first_name, d.last_name AS doctor_last_name,
       a.appointment_date, a.reason
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id;
-- Query to view treatments with appointment details
-- use relationship constraints
SELECT t.treatment_id, a.appointment_date, p.first_name AS patient_first_name, p.last_name AS patient_last_name,
       d.first_name AS doctor_first_name, d.last_name AS doctor_last_name,
       t.treatment_description, t.treatment_date
FROM treatments t
JOIN appointments a ON t.appointment_id = a.appointment_id
JOIN patients p ON a.patient_id = p.patient_id  
JOIN doctors d ON a.doctor_id = d.doctor_id;
-- End of clinic booking system database
