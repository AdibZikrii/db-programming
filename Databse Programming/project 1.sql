/* ============================================================
   TASK A: DATABASE CREATION (DDL)
   ============================================================ */

CREATE DATABASE project1;

USE project1;

CREATE TABLE patients (
  patient_id INT AUTO_INCREMENT PRIMARY KEY,   
  fname VARCHAR(100) NOT NULL,                 
  lname VARCHAR(100) NOT NULL,                 
  gender ENUM('M','F'),                        
  phone VARCHAR(20) NOT NULL,                  
  email VARCHAR(150) UNIQUE NULL               
);


CREATE TABLE doctors (
  doctor_id INT AUTO_INCREMENT PRIMARY KEY,    
  fname VARCHAR(100) NOT NULL,                
  lname VARCHAR(100) NOT NULL,                 
  phone VARCHAR(20) NOT NULL,                  
  email VARCHAR(150) UNIQUE NULL              
);


CREATE TABLE appointment_status (
  status_id INT AUTO_INCREMENT PRIMARY KEY,    
  status ENUM('CANCELED','CONFIRMED','COMPLETED') NOT NULL UNIQUE
);

CREATE TABLE appointments (
  appointment_id INT AUTO_INCREMENT PRIMARY KEY,  
  patient_id INT NOT NULL,                         
  doctor_id INT NOT NULL,                          
  appointment_date DATE NOT NULL,                  
  appointment_time TIME NOT NULL,                  
  status_id INT NOT NULL,                          


  FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,

  FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,

  FOREIGN KEY (status_id) REFERENCES appointment_status(status_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,

  CONSTRAINT uq_doctor_datetime UNIQUE (doctor_id, appointment_date, appointment_time)
);



/* ============================================================
   TASK B: DATA MANIPULATION (DML)
   ============================================================ */

INSERT INTO patients (fname, lname, gender, phone, email) VALUES
('Naim', 'Daniel', 'M', '0123456781', 'NaimDaniel@gmail.com'),
('Adib', 'Ganu', 'M', '0123456782', 'AdibGanu@gmail.com'),
('Mukhritz', 'Iman', 'M', '0123456783', 'MukhritzIman@gmail.com'),
('Nurul', 'Huda', 'F', '0123456784', 'NurulHuda@gmail.com'),
('Alif', 'Fathi', 'M', '0123456785', 'AlifFathi@gmail.com'),
('Sarah', 'Yusof', 'F', '0123456786', 'SarahYusof@gmail.com'),
('Daniel', 'Adnan', 'M', '0123456787', 'DanielAdnan@gmail.com'),
('Puteri', 'Sofia', 'F', '0123456788', 'PuteriSofia@gmail.com'),
('Hakim', 'Azman', 'M', '0123456789', 'HakimAzman@gmail.com'),
('Alia', 'Nabila', 'F', '0123456790', 'AliaNabila@gmail.com');

INSERT INTO doctors (fname, lname, phone, email) VALUES
('Amir', 'Salleh', '0131111001', 'amir.salleh@HSA.gov.my'),
('Farah', 'Latif', '0131111002', 'farah.latif@HSA.gov.my'),
('Hussein', 'Kamal', '0131111003', 'hussein.kamal@HSA.gov.my'),
('Rina', 'Mahmud', '0131111004', 'rina.mahmud@HSA.gov.my'),
('Zaki', 'Rahim', '0131111005', 'zaki.rahim@HSA.gov.my');

INSERT INTO appointment_status (status) VALUES
('CANCELED'),
('CONFIRMED'),
('COMPLETED');

INSERT INTO appointments (patient_id, doctor_id, appointment_date, appointment_time, status_id) VALUES
(1, 1, '2025-01-10', '09:00:00', 2),
(2, 1, '2025-01-10', '10:00:00', 2),
(3, 2, '2025-01-11', '09:30:00', 3),
(4, 2, '2025-01-11', '11:00:00', 2),
(5, 3, '2025-01-12', '14:00:00', 1),
(6, 3, '2025-01-12', '15:00:00', 2),
(7, 4, '2025-01-13', '08:30:00', 2),
(8, 4, '2025-01-13', '09:30:00', 3),
(9, 5, '2025-01-14', '13:00:00', 1),
(10, 5, '2025-01-14', '14:30:00', 2);



/* ============================================================
   TASK C: DATA RETRIEVAL (DQL / SELECT)
   Demonstrating filtering, sorting, grouping, joins, subqueries etc.
   ============================================================ */

SELECT appointment_id, appointment_date
FROM appointments
WHERE appointment_date BETWEEN '2025-01-10' AND '2025-01-12';

SELECT fname, lname 
FROM patients
WHERE fname LIKE 'A%';

SELECT fname, lname, gender
FROM patients
WHERE NOT gender = 'M';

SELECT patient_id, fname, email
FROM patients
WHERE email IS NULL;

SELECT patient_id, fname, lname
FROM patients
ORDER BY fname DESC
LIMIT 5;

SELECT COUNT(*) AS total_appointments
FROM appointments;

SELECT 
SUM(CASE WHEN status_id = 2 THEN 1 ELSE 0 END) AS total_confirmed,
SUM(CASE WHEN status_id = 1 THEN 1 ELSE 0 END) AS total_canceled,
SUM(CASE WHEN status_id = 3 THEN 1 ELSE 0 END) AS total_completed
FROM appointments;

SELECT ROUND(AVG(appt_count),2) AS avg_appts
FROM (
  SELECT doctor_id, COUNT(*) AS appt_count
  FROM appointments
  GROUP BY doctor_id
) AS t;

SELECT 
  MIN(appointment_date) AS earliest_date,
  MAX(appointment_date) AS latest_date
FROM appointments;


SELECT appointment_date, COUNT(*) AS total_appointments
FROM appointments
GROUP BY appointment_date
HAVING COUNT(*) > 1;

# 5. Numeric and string functions (ROUND, TRUNCATE, UPPER, LENGTH, CONCAT, SUBSTR)
SELECT UPPER(fname) AS upper_fname, UPPER(lname) AS upper_lname
FROM patients;

SELECT email, LENGTH(email) AS email_length
FROM patients;

SELECT CONCAT(fname, ' ', lname) AS full_name
FROM patients;

SELECT email, SUBSTR(email, 1, 5) AS email_start
FROM patients;

# 6. Conditional logic (CASE WHEN).
SELECT appointment_id, appointment_date, appointment_time,
  CASE
    WHEN appointment_date < CURDATE() THEN 'Past'
    WHEN appointment_date = CURDATE() THEN 'Today'
    ELSE 'Upcoming'
  END AS appt_period
FROM appointments;

# 7. Subqueries (single-row, multiple-row, correlated).
SELECT *
FROM patients
WHERE patient_id = (
    SELECT patient_id
    FROM appointments
    ORDER BY appointment_date ASC
    LIMIT 1
);

SELECT doctor_id, fname, lname
FROM doctors
WHERE doctor_id IN (
    SELECT doctor_id
    FROM appointments
    WHERE appointment_date IN (
        SELECT appointment_date
        FROM appointments
        WHERE patient_id = 1
    )
);

SELECT p.patient_id, p.fname, p.lname
FROM patients p
WHERE (
    SELECT COUNT(*)
    FROM appointments a
    WHERE a.patient_id = p.patient_id
) > 1;

# 8. Set operations (UNION, NOT EXISTs).
SELECT email COLLATE utf8mb4_general_ci
FROM patients
UNION
SELECT email COLLATE utf8mb4_general_ci
FROM doctors;

SELECT d.doctor_id, d.fname, d.lname
FROM doctors d
WHERE NOT EXISTS (
    SELECT 1
    FROM appointments a
    WHERE a.doctor_id = d.doctor_id
);

# 9. Joins (NATURAL, INNER, LEFT OUTER, SELF).
SELECT 
    a.appointment_id,
    p.fname AS patient_fname,
    p.lname AS patient_lname,
    d.fname AS doctor_fname,
    d.lname AS doctor_lname,
    a.appointment_date,
    a.appointment_time
FROM appointments a
INNER JOIN patients p ON a.patient_id = p.patient_id
INNER JOIN doctors d ON a.doctor_id = d.doctor_id;

SELECT 
    p.patient_id,
    p.fname,
    p.lname,
    a.appointment_id,
    a.appointment_date,
    a.appointment_time
FROM patients p
LEFT JOIN appointments a
ON p.patient_id = a.patient_id;

SELECT *
FROM appointments
NATURAL JOIN patients;

SELECT 
    p1.fname AS patient1,
    p2.fname AS patient2,
    p1.gender
FROM patients p1
JOIN patients p2
ON p1.gender = p2.gender
AND p1.patient_id < p2.patient_id;




/* ============================================================
   TASK D: INDEXING AND QUERY OPTIMIZATION
   ============================================================ */

/*---------------------------------------------------------------
-- 1. EXPLAIN query BEFORE index (doctor_id filtering)
---------------------------------------------------------------*/
EXPLAIN SELECT *
FROM appointments
WHERE doctor_id = 1;

/*---------------------------------------------------------------
-- 2. BTREE INDEX on appointments.doctor_id
-- Improves speed for queries filtering by doctor
---------------------------------------------------------------*/
CREATE INDEX idx_appointments_doctorid
ON appointments (doctor_id);

/*---------------------------------------------------------------
-- 3. EXPLAIN query AFTER BTREE index
---------------------------------------------------------------*/
EXPLAIN SELECT *
FROM appointments
WHERE doctor_id = 1;

/*---------------------------------------------------------------
-- 4. FULLTEXT TEXT INDEX on patients(fname,lname)
-- Allows fast text search (e.g., searching names)
---------------------------------------------------------------*/
ALTER TABLE patients
  CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

CREATE FULLTEXT INDEX idx_patients_name
ON patients (fname, lname);

/*---------------------------------------------------------------
-- 5. EXPLAIN before using FULLTEXT (slow LIKE search)
---------------------------------------------------------------*/
EXPLAIN SELECT *
FROM patients
WHERE fname LIKE '%an%';

/*---------------------------------------------------------------
-- 6. EXPLAIN after using FULLTEXT search (fast)
---------------------------------------------------------------*/
EXPLAIN SELECT *
FROM patients
WHERE MATCH(fname, lname) AGAINST('an');




