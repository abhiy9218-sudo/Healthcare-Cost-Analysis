-- creating table 
CREATE TABLE healthcare_costs (
    Id INT PRIMARY KEY,
    age INT,
    sex VARCHAR(20),
    bmi NUMERIC(5,2),
    children INT,
    smoker VARCHAR(10),
    region VARCHAR(20),
    charges NUMERIC(12,2)
);

-- loading the data into table 
copy healthcare_costs
FROM 'C:\Project_Dataset\MedicalHealthcare Industry\Healthcare Cost Analysis.csv'
DELIMITER ','
CSV HEADER;

-- Total Patients
SELECT COUNT(*) AS total_patients
FROM healthcare_costs;

-- Average Healthcare Cost
SELECT ROUND(AVG(charges),2) AS avg_healthcare_cost
FROM healthcare_costs;

-- Cost by Gender
SELECT sex,
       ROUND(AVG(charges),2) avg_charge
FROM healthcare_costs
GROUP BY sex;

-- Cost by Smoking Status
SELECT smoker,
       ROUND(AVG(charges),2) avg_charge
FROM healthcare_costs
GROUP BY smoker;

-- Cost by Region
SELECT region,
       ROUND(AVG(charges),2) avg_charge
FROM healthcare_costs
GROUP BY region
ORDER BY avg_charge DESC;

-- Cost by Age
SELECT age,
       ROUND(AVG(charges),2) avg_charge
FROM healthcare_costs
GROUP BY age
ORDER BY age;

-- Highest Cost Patients 
SELECT *
FROM healthcare_costs
ORDER BY charges DESC
LIMIT 10;

-- Cost by Number of Children 
SELECT children,
       ROUND(AVG(charges),2) avg_charge
FROM healthcare_costs
GROUP BY children
ORDER BY children;

-- Top Regions by Total Medical Cost
SELECT region,
       ROUND(SUM(charges),2) total_cost
FROM healthcare_costs
GROUP BY region
ORDER BY total_cost DESC;

-- Create Age Group 
SELECT *,
CASE
    WHEN age BETWEEN 18 AND 25 THEN '18-25'
    WHEN age BETWEEN 26 AND 35 THEN '26-35'
    WHEN age BETWEEN 36 AND 45 THEN '36-45'
    WHEN age BETWEEN 46 AND 55 THEN '46-55'
    ELSE '56+'
END AS age_group
FROM healthcare_costs;

