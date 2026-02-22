CREATE DATABASE fintech_project;
USE fintech_project;

CREATE TABLE bank_customers (
    age INT,
    job VARCHAR(50),
    marital VARCHAR(20),
    education VARCHAR(50),
    default_status VARCHAR(10),
    balance INT,
    housing VARCHAR(10),
    loan VARCHAR(10),
    contact VARCHAR(20),
    day INT,
    month VARCHAR(10),
    duration INT,
    campaign INT,
    pdays INT,
    previous INT,
    poutcome VARCHAR(20),
    deposit VARCHAR(10)
);

SELECT * from bank;

-- 1.Total Customers
SELECT COUNT(*) AS Total_Customers FROM bank;

-- 2.Subscription Rate
SELECT 
	deposit,
    COUNT(*) AS Total,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM bank),2) AS Percentage
FROM bank
GROUP BY deposit;

-- 3.Average Balance by Subscription
SELECT 
	deposit,
    ROUND(AVG(balance),2) AS Avg_Balance
FROM bank
GROUP BY deposit;

-- 4️.Loan Impact on Subscription
SELECT 
	loan,
    COUNT(*) AS Total,
    SUM(CASE WHEN deposit='yes' THEN 1 ELSE 0 END) AS Subscribers,
    ROUND( SUM(CASE WHEN deposit='yes' THEN 1 ELSE 0 END)*100.0 / COUNT(*),2) AS Convertion_Rate
FROM bank
GROUP BY loan;

-- 5.High Value Target Segment
SELECT 
	*
FROM bank
WHERE balance > 5000
AND loan = 'no'
AND housing = 'no'
AND deposit = 'no';