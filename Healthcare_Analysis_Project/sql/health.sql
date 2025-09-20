-- 1. Create new database for healthcare project
DROP DATABASE IF EXISTS healthcare_db;
CREATE DATABASE healthcare_db;

-- 2. Switch to this database
USE healthcare_db;

-- 3. Create patients table based on your CSV headers
CREATE TABLE patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Age INT,
    Gender ENUM('Male', 'Female', 'Other'),
    Blood_Type VARCHAR(5),
    Medical_Condition VARCHAR(255),
    Date_of_Admission DATE,
    Doctor VARCHAR(100),
    Hospital VARCHAR(150),
    Insurance_Provider VARCHAR(150),
    Billing_Amount DECIMAL(10,2),
    Room_Number VARCHAR(10),
    Admission_Type VARCHAR(50),
    Discharge_Date DATE,
    Medication VARCHAR(255),
    Test_Results VARCHAR(255)
);

-- 4. (Optional) Insert some sample rows manually
INSERT INTO patients 
(Name, Age, Gender, Blood_Type, Medical_Condition, Date_of_Admission, Doctor, Hospital, Insurance_Provider, Billing_Amount, Room_Number, Admission_Type, Discharge_Date, Medication, Test_Results)
VALUES
('John Doe', 45, 'Male', 'A+', 'Diabetes', '2023-01-10', 'Dr. Smith', 'City Hospital', 'BlueCross', 1200.50, '101', 'Emergency', '2023-01-15', 'Metformin', 'Stable'),
('Jane Roe', 60, 'Female', 'B-', 'Hypertension', '2023-01-11', 'Dr. Adams', 'General Hospital', 'MedLife', 3500.00, '202', 'Elective', '2023-01-18', 'Beta Blockers', 'Improved'),
('Mark Lee', 70, 'Male', 'O+', 'Pneumonia', '2023-02-05', 'Dr. Brown', 'Pulmo Center', 'HealthCare', 9000.00, '303', 'Emergency', '2023-02-17', 'Antibiotics', 'Deceased');

-- 5. Queries for analysis

-- a) Total admissions
SELECT COUNT(*) AS total_admissions
FROM patients;

-- b) Most common medical conditions
SELECT Medical_Condition, COUNT(*) AS cases
FROM patients
GROUP BY Medical_Condition
ORDER BY cases DESC
LIMIT 5;

-- c) Admissions per hospital
SELECT Hospital, COUNT(*) AS total_admissions
FROM patients
GROUP BY Hospital;

-- d) Average billing amount per medical condition
SELECT Medical_Condition, AVG(Billing_Amount) AS avg_cost
FROM patients
GROUP BY Medical_Condition;

-- e) Mortality rate per condition
SELECT Medical_Condition,
       SUM(CASE WHEN Test_Results='Deceased' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS mortality_rate
FROM patients
GROUP BY Medical_Condition;
