CREATE DATABASE HMS;
USE HMS;

CREATE TABLE Patients(
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    dob DATE,
    gender VARCHAR(10),
    phone_number VARCHAR(20),
    email VARCHAR(50),
    address VARCHAR(100),
    registration_date DATE,
    admission_date DATE,
    discharge_date DATE
);

INSERT INTO Patients (patient_id, name, dob, gender, phone_number, email, address, registration_date, admission_date, discharge_date) VALUES
(1, 'Aarav Patel', '1995-05-10', 'Male', '9876543210', 'aarav@gmail.com', 'Ahmedabad', '2026-01-15', '2026-02-01', '2026-02-05'),
(2, 'Priya Shah', '1998-08-22', 'Female', '9852365114', 'priya@gmail.com', 'Surat', '2026-03-10', '2026-03-12', '2026-03-14'),
(3, 'Rohan Desai', '1985-11-30', 'Male', '9123456780', 'rohan@gmail.com', 'Vadodara', '2024-05-20', NULL, NULL),
(4, 'Neha Mehta', '2000-02-14', 'Female', '9988776655', 'neha@gmail.com', 'Rajkot', '2026-06-18', '2026-07-01', '2026-07-10'),
(5, 'Karan Joshi', '1992-04-12', 'Male', '8752415263', 'karan@gmail.com', 'Gandhinagar', '2026-08-25', '2026-09-02', '2026-09-06'),
(6, 'Ananya Trivedi', '1997-09-05', 'Female', '9012345678', 'ananya@gmail.com', 'Bhavnagar', '2026-10-01', NULL, NULL);

SELECT * FROM Patients;

-- TABLE-2 Doctors 
CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY,
    name VARCHAR(100),
    specialization VARCHAR(100),
    phone_number VARCHAR(20),
    email VARCHAR(100),
    available_days VARCHAR(50),
    consultation_fee DECIMAL(10, 2),
    experience INT
);

INSERT INTO Doctors (doctor_id, name, specialization, phone_number, email, available_days, consultation_fee, experience) VALUES
(1, 'Dr. Rajesh Sharma  ', 'Cardiology', '9898989898', 'rajesh@hospital.com', 'Mon-Fri', 1500.00, 18),
(2, 'Dr. Sneha Joshi', 'Neurology', '9797979797', 'sneha@hospital.com', 'Tue-Sat', 1200.00, 10),
(3, 'Dr. Amit Verma', 'Dermatology', '9696969696', 'amit@hospital.com', 'Mon-Wed', 800.00, 4),
(4, 'Dr. Pooja Nair  ', 'Orthopedics', '9595959595', 'pooja@hospital.com', 'Thu-Sat', 1100.00, 16),
(5, 'Dr. Vikram Mehta', 'Pediatrics', '9494949494', 'vikram@hospital.com', 'Mon-Sat', 700.00, 6),
(6, 'Dr. Kavita Shah', 'General Medicine', '9393939393', 'kavita@hospital.com', 'Mon-Fri', 600.00, 3);

SELECT * FROM Doctors;

-- TABLE-3 Appointments
CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,FOREIGN KEY (patient_id)REFERENCES Patients(patient_id),
    doctor_id INT, FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id),
    appointment_date DATE,
    status VARCHAR(20) -- 'Scheduled', 'Completed', 'Cancelled'
);

INSERT INTO Appointments (appointment_id, patient_id, doctor_id, appointment_date, status) VALUES
(1, 1, 1, '2026-02-01', 'Completed'),
(2, 2, 2, '2026-03-12', 'Completed'),
(3, 1, 3, '2026-11-10', 'Scheduled'),
(4, 3, 1, '2025-01-10', 'Cancelled'),
(5, 4, 4, '2026-07-01', 'Completed'),
(6, 5, 3, '2026-12-15', 'Scheduled');

SELECT * FROM Appointments;

-- Table-4

CREATE TABLE Medical_Records (
    record_id INT PRIMARY KEY,
    patient_id INT,FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    doctor_id INT,FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id),
    diagnosis VARCHAR(200),
    prescription VARCHAR(200),
    treatment_date DATE
);

INSERT INTO Medical_Records (record_id, patient_id, doctor_id, diagnosis, prescription, treatment_date) VALUES
(1, 1, 1, 'High Blood Pressure', 'Amlodipine 5mg', '2026-02-01'),
(2, 2, 2, 'Severe Migraine', 'Sumatriptan', '2026-03-12'),
(3, 1, 3, 'Skin Allergy', 'Cetirizine 10mg', '2026-11-10'),
(4, 4, 4, 'Knee Fracture', 'Calcium + Painkiller', '2026-07-01'),
(5, 1, 1, 'Routine Heart Checkup', 'Aspirin 75mg', '2026-08-15'),
(6, 5, 5, 'Viral Fever', 'Paracetamol 650mg', '2026-09-02');

SELECT * FROM Medical_Records;

-- TABLE-5 Billing
CREATE TABLE Billing (
    invoice_id INT PRIMARY KEY,
    patient_id INT,FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    appointment_id INT,FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id),
    amount DECIMAL(10, 2),
    payment_status VARCHAR(20), -- 'Paid', 'Pending', 'Cancelled'
    payment_date DATE
);

INSERT INTO Billing (invoice_id, patient_id, appointment_id, amount, payment_status, payment_date) VALUES
(1, 1, 1, 5000.00, 'Paid', '2026-02-05'),
(2, 2, 2, 3500.00, 'Paid', '2026-03-14'),
(3, 1, 3, 800.00, 'Pending', NULL),
(4, 4, 5, 7200.00, 'Paid', '2026-07-10'),
(5, 5, 6, 800.00, 'Pending', NULL),
(6, 3, 4, 1500.00, 'Cancelled', NULL);

SELECT * FROM Billing;

-- TABLE-6 Departments
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

INSERT INTO Departments (department_id, department_name) VALUES
(1, 'Cardiology Dept'),
(2, 'Neurology Dept'),
(3, 'Dermatology Dept'),
(4, 'Orthopedics Dept'),
(5, 'Pediatrics Dept'),
(6, 'General Medicine Dept');

SELECT * FROM Departments;

-- TABLE-7 Doctor_Department
CREATE TABLE Doctor_Department (
    doctor_id INT,FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id),
    department_id INT,FOREIGN KEY (department_id) REFERENCES Departments(department_id),
    PRIMARY KEY (doctor_id, department_id)
);
INSERT INTO Doctor_Department (doctor_id, department_id) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6);

SELECT * FROM Doctor_Department;

-- TASKS & FUNCTIONALITIES.

-- 1.Implement CRUD Operations.
-- 1_1.Insert new patients,doctors, and appointments into the database.
INSERT INTO Patients VALUES (7, 'Mihir Dave', '1994-07-19', 'Male', '9000011111', 'mihir@gmail.com', 'Surat', CURDATE());
SELECT * FROM Patients;

INSERT INTO Doctors VALUES (7,'Dr.Nidhi Patel', 'ENT', '9111122222', 'nidhi@hospital.com', 'Mon-Sat', 900.00, 7);
SELECT * FROM Doctors;

INSERT INTO Appointments VALUES (7, 7, 7, '2026-12-20', 'Scheduled');
SELECT * FROM Appointments;

-- 1_2.Update patient details when they change addresses.
UPDATE Patients SET address = 'Jamnagar' WHERE patient_id = 1; 
SELECT * FROM Patients;

-- 1_3. Delete cancelled appointments older than 6 months.

DELETE FROM Appointments WHERE status = 'Cancelled' AND appointment_date < DATE_SUB(CURDATE(), INTERVAL 6 MONTH);

-- 2.USE SQL clauses (where,having,limit)

-- 2.1 find all patients registered in the last year.
SELECT * FROM Patients WHERE registration_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR);
SELECT * FROM Patients;

-- 2.2 get the top 5 highest-paying patients.




-- 2.3 Retrieve doctors who charge more than 1000.
SELECT * FROM Doctors WHERE consultation_fee > 1000;


-- 3.apply sql oprators (and,or,not)

-- 3.1
SELECT * FROM Appointments WHERE status = 'Scheduled' AND doctor_id = 3;

-- 3.2
SELECT * FROM Doctors WHERE specialization = 'Cardiology' OR specialization = 'Neurology';

-- 3.3
SELECT * FROM Patients WHERE patient_id NOT IN (SELECT DISTINCT patient_id FROM Appointments 
    WHERE appointment_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
);

-- 4 sorting & grouping data.

-- 4.1
SELECT * FROM Doctors ORDER BY specialization ASC;

-- 4.2
SELECT doctor_id, COUNT(DISTINCT patient_id) AS total_patients FROM Appointments GROUP BY doctor_id;

-- 4.3 show total revenue genreted per department.


-- 5 use aggregate functions (sum,avg,max,min,count)
-- 5.1
SELECT SUM(amount) AS total_revenue FROM Billing 
WHERE payment_status = 'Paid';

-- 5.2


-- 5.3
SELECT AVG(consultation_fee) AS avg_fee, 
       MIN(consultation_fee) AS min_fee, 
       MAX(consultation_fee) AS max_fee 
FROM Doctors;

-- 6 Establish primary & foreign key relationship

-- 7 Implemnet joins

-- 7.1 inner join
SELECT doc.name AS doctor_name, dept.department_name FROM Doctors doc
INNER JOIN Doctor_Department dd ON doc.doctor_id = dd.doctor_id
INNER JOIN Departments dept ON dd.department_id = dept.department_id;

-- 7.2 left join
SELECT p.name AS patient_name, a.appointment_date, a.status FROM Patients p
LEFT JOIN Appointments a ON p.patient_id = a.patient_id
WHERE a.status = 'Completed';

-- 7.3 right join
SELECT a.appointment_id, a.appointment_date, b.invoice_id, b.payment_status FROM Billing b
RIGHT JOIN Appointments a ON b.appointment_id = a.appointment_id
WHERE b.invoice_id IS NULL OR b.payment_status != 'Paid';

-- 7.4 full outerjoin

-- 8 use subqueries
-- 8.1 
SELECT * FROM Doctors 
WHERE doctor_id IN (SELECT doctor_id FROM Appointments 
    GROUP BY doctor_id HAVING COUNT(patient_id) > 50
);

-- 8.2
SELECT * FROM Patients WHERE patient_id = (
    SELECT patient_id FROM Billing 
    WHERE payment_status = 'Paid'
    GROUP BY patient_id 
    ORDER BY SUM(amount) DESC 
    LIMIT 1
);

-- 8.3
SELECT * FROM Appointments WHERE doctor_id IN (
    SELECT doctor_id FROM Doctors 
    WHERE specialization = 'Dermatology'
);

-- 9 Implement date&time function.
-- 9.1

-- 9.2
SELECT name, admission_date, discharge_date, DATEDIFF(discharge_date, admission_date) AS stay_days
FROM Patients
WHERE admission_date IS NOT NULL AND discharge_date IS NOT NULL;

-- 9.3
SELECT record_id, diagnosis,DATE_FORMAT(treatment_date, '%d-%m-%Y') AS formatted_date FROM Medical_Records;

-- 10 use string manipulation fun.
-- 10.1
SELECT UPPER(name) AS uppercase_name FROM Patients;

-- 10.2
SELECT TRIM(name) AS clean_doctor_name FROM Doctors;

-- 10.3
SELECT name, IFNULL(phone_number, 'Not Available') AS contact_number FROM Patients;

-- 11 implement window fun
-- 11.1

-- 11.2

-- 11.3
SELECT appointment_id, appointment_date,COUNT(appointment_id) 
OVER (ORDER BY appointment_date, appointment_id) AS running_total_appointments
FROM Appointments;

-- 12 apply Sql case expression 

-- 12.1
SELECT 
    CASE

FROM Patient; 

-- 12.2
SELECT name, experience,
       CASE 
           WHEN experience > 15 THEN 'Senior'
           WHEN experience BETWEEN 5 AND 15 THEN 'Mid-Level'
           ELSE 'Junior'
       END AS Doctor_Category
FROM Doctors;
