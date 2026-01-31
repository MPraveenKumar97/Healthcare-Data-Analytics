CREATE DATABASE healthcare_db;
USE healthcare_db;

CREATE TABLE hospital_data (
    Patient_ID INT PRIMARY KEY,
    Age INT,
    Gender VARCHAR(10),
    `Condition` VARCHAR(50),
    `Procedure` VARCHAR(100),
    Cost INT,
    Length_of_Stay INT,
    Readmission VARCHAR(5),
    Outcome VARCHAR(20),
    Satisfaction INT
);

SELECT COUNT(*) FROM hospital_data;

SELECT * FROM hospital_data LIMIT 5;

DESCRIBE hospital_data;

-- Find the number of patients for each medical condition
SELECT `Condition`, COUNT(*) AS patient_count
FROM hospital_data
GROUP BY `Condition`
ORDER BY patient_count DESC;

-- Calculate average treatment cost for each medical condition
SELECT `Condition`, ROUND(AVG(cost),2) AS avg_cost
FROM hospital_data
GROUP BY `Condition`
ORDER BY avg_cost DESC;

-- Compare average cost between readmitted and non-readmitted patients
SELECT 
    Readmission, 
    ROUND(AVG(Cost), 2) AS avg_cost
FROM hospital_data
GROUP BY Readmission;

-- Categorize patients into age groups and calculate average hospital stay
SELECT 
    CASE
        WHEN Age BETWEEN 0 AND 20 THEN '0-20'
        WHEN Age BETWEEN 21 AND 40 THEN '21-40'
        WHEN Age BETWEEN 41 AND 60 THEN '41-60'
        WHEN Age BETWEEN 61 AND 80 THEN '61-80'
        ELSE '80+'
    END AS age_group,
    ROUND(AVG(Length_of_Stay), 2) AS avg_stay
FROM hospital_data
GROUP BY age_group
ORDER BY avg_stay DESC; 

-- Analyze average treatment cost based on patient outcome
SELECT 
    Outcome, 
    ROUND(AVG(Cost), 2) AS avg_cost
FROM hospital_data
GROUP BY Outcome;

-- Identify procedures with the highest average treatment cost
SELECT 
    `Procedure`, 
    ROUND(AVG(Cost), 2) AS avg_cost
FROM hospital_data
GROUP BY `Procedure`
ORDER BY avg_cost DESC
LIMIT 3;

-- Analyze average patient satisfaction for each outcome
SELECT 
    Outcome, 
    ROUND(AVG(Satisfaction), 2) AS avg_satisfaction
FROM hospital_data
GROUP BY Outcome;

-- Count number of patients by gender
SELECT 
    Gender, 
    COUNT(*) AS patient_count
FROM hospital_data
GROUP BY Gender;



