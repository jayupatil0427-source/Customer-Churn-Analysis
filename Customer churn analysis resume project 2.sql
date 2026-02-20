CREATE DATABASE churn_analysis;
USE churn_analysis;

CREATE TABLE customers (
    CustomerID VARCHAR(20),
    Gender VARCHAR(10),
    SeniorCitizen INT,
    TenureMonths INT,
    ContractType VARCHAR(20),
    InternetService VARCHAR(20),
    MonthlyCharges DECIMAL(10,2),
    Churn VARCHAR(5)
);
--- Q1: Total Customers
SELECT COUNT(*) AS total_customers
FROM customers;

--- Q2: Churn Count
SELECT Churn, COUNT(*) AS total
FROM customers
GROUP BY Churn;

--- Q3 Churn by Contract Type
  SELECT 
    ContractType,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers
FROM customers
GROUP BY ContractType;

--- Q4 Average Monthly Charges
SELECT AVG(MonthlyCharges) 
FROM customers;

--- Q5 High Risk Customers
SELECT *
FROM customers
WHERE ContractType = 'Month-to-month'
AND MonthlyCharges > 70
AND Churn = 'Yes';

--- Q6 

