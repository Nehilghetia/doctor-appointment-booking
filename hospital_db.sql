-- ================================================================
-- hospital_db.sql
-- Doctor Appointment Booking System - MySQL Database Schema
-- Run this file in MySQL Workbench or CLI before deploying the app
-- ================================================================

-- Create and use the database
CREATE DATABASE IF NOT EXISTS hospital_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE hospital_db;

-- ── Disable foreign key checks during table creation ────────────
SET FOREIGN_KEY_CHECKS = 0;

-- ================================================================
-- TABLE: users
-- Stores patients, doctors, and admins with a 'role' discriminator
-- ================================================================
DROP TABLE IF EXISTS users;
CREATE TABLE users (
    id       INT          NOT NULL AUTO_INCREMENT,
    name     VARCHAR(100) NOT NULL,
    email    VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role     ENUM('patient','doctor','admin') NOT NULL DEFAULT 'patient',
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ================================================================
-- TABLE: doctors
-- Stores doctor profile information (separate from user accounts)
-- ================================================================
DROP TABLE IF EXISTS doctors;
CREATE TABLE doctors (
    id             INT           NOT NULL AUTO_INCREMENT,
    name           VARCHAR(100)  NOT NULL,
    email          VARCHAR(150)  NOT NULL UNIQUE,
    specialization VARCHAR(100)  NOT NULL,
    fees           DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ================================================================
-- TABLE: appointments
-- Stores patient-doctor appointment records with a status flag
-- ================================================================
DROP TABLE IF EXISTS appointments;
CREATE TABLE appointments (
    id               INT  NOT NULL AUTO_INCREMENT,
    user_id          INT  NOT NULL,
    doctor_id        INT  NOT NULL,
    appointment_date DATE NOT NULL,
    status           ENUM('Pending','Approved','Rejected') NOT NULL DEFAULT 'Pending',
    PRIMARY KEY (id),
    CONSTRAINT fk_appointment_user   FOREIGN KEY (user_id)   REFERENCES users(id)   ON DELETE CASCADE,
    CONSTRAINT fk_appointment_doctor FOREIGN KEY (doctor_id) REFERENCES doctors(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Re-enable foreign key checks
SET FOREIGN_KEY_CHECKS = 1;


-- ================================================================
-- SAMPLE DATA
-- ================================================================

-- ── Admin account ────────────────────────────────────────────────
INSERT INTO users (name, email, password, role) VALUES
('Admin User',    'admin@medicare.com',      'admin123',   'admin');

-- ── Doctor user accounts (name must match doctors.name for linking)
INSERT INTO users (name, email, password, role) VALUES
('John Smith',    'dr.smith@medicare.com',   'doctor123',  'doctor'),
('Priya Sharma',  'dr.priya@medicare.com',   'doctor123',  'doctor'),
('Michael Chen',  'dr.chen@medicare.com',    'doctor123',  'doctor'),
('Sarah Johnson', 'dr.sarah@medicare.com',   'doctor123',  'doctor'),
('Rajesh Patel',  'dr.rajesh@medicare.com',  'doctor123',  'doctor');

-- ── Sample patient accounts ───────────────────────────────────────
INSERT INTO users (name, email, password, role) VALUES
('Alice Thompson', 'patient@test.com',       'patient123', 'patient'),
('Bob Williams',   'bob@test.com',           'bob123',     'patient'),
('Carol Davis',    'carol@test.com',         'carol123',   'patient'),
('David Lee',      'david@test.com',         'david123',   'patient');

-- ── Doctor profiles ────────────────────────────────────────────────
INSERT INTO doctors (name, email, specialization, fees) VALUES
('John Smith',    'dr.smith@medicare.com',   'Cardiologist',    800.00),
('Priya Sharma',  'dr.priya@medicare.com',   'Dermatologist',   500.00),
('Michael Chen',  'dr.chen@medicare.com',    'Neurologist',     900.00),
('Sarah Johnson', 'dr.sarah@medicare.com',   'Pediatrician',    400.00),
('Rajesh Patel',  'dr.rajesh@medicare.com',  'Orthopedic',      700.00),
('Anita Gupta',   'dr.anita@medicare.com',   'Gynecologist',    600.00),
('Kevin Brown',   'dr.kevin@medicare.com',   'Ophthalmologist', 450.00),
('Maya Reddy',    'dr.maya@medicare.com',    'ENT Specialist',  350.00),
('Arjun Mehta',   'dr.mehta@medicare.com',   'General Physician', 300.00),
('Nina Cooper',   'dr.cooper@medicare.com',  'Psychiatrist',    750.00);

-- ── Sample appointments ────────────────────────────────────────────
INSERT INTO appointments (user_id, doctor_id, appointment_date, status) VALUES
-- user_id 7 = Alice Thompson, doctor_id 1 = John Smith (Cardiologist)
(7, 1, DATE_ADD(CURDATE(), INTERVAL 3  DAY), 'Pending'),
(7, 2, DATE_ADD(CURDATE(), INTERVAL 7  DAY), 'Approved'),
(7, 4, DATE_ADD(CURDATE(), INTERVAL 1  DAY), 'Rejected'),
-- user_id 8 = Bob Williams
(8, 3, DATE_ADD(CURDATE(), INTERVAL 5  DAY), 'Pending'),
(8, 1, DATE_ADD(CURDATE(), INTERVAL 10 DAY), 'Approved'),
-- user_id 9 = Carol Davis
(9, 5, DATE_ADD(CURDATE(), INTERVAL 2  DAY), 'Approved'),
-- user_id 10 = David Lee
(10, 6, DATE_ADD(CURDATE(), INTERVAL 4 DAY), 'Pending');


-- ================================================================
-- Verification Queries (run after import to confirm)
-- ================================================================
-- SELECT * FROM users;
-- SELECT * FROM doctors;
-- SELECT a.id, u.name AS patient, d.name AS doctor, a.appointment_date, a.status
-- FROM appointments a
-- JOIN users u   ON a.user_id   = u.id
-- JOIN doctors d ON a.doctor_id = d.id;
