-- Switch to the right database
USE healthcare_db;

-- 1. Total rows (patients loaded)
SELECT COUNT(*) AS total_patients
FROM patients;

-- 2. Preview first 10 rows
SELECT *
FROM patients
LIMIT 10;

-- 3. Admissions per hospital
SELECT hospital, COUNT(*) AS total_admissions
FROM patients
GROUP BY hospital
ORDER BY total_admissions DESC;

-- 4. Top 10 medical conditions
SELECT medical_condition, COUNT(*) AS cases
FROM patients
GROUP BY medical_condition
ORDER BY cases DESC
LIMIT 10;

-- 5. Average billing amount by disease
SELECT medical_condition, AVG(billing_amount) AS avg_bill
FROM patients
GROUP BY medical_condition
ORDER BY avg_bill DESC;

-- 6. Admissions trend by month
SELECT DATE_FORMAT(date_of_admission, '%Y-%m') AS month,
       COUNT(*) AS admissions
FROM patients
GROUP BY month
ORDER BY month;
