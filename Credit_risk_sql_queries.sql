USE CreditRisk_DB
GO

SELECT * FROM dbo.credit_risk_dataset

/* List out total number of rows before removing the duplicates */
Select 
    COUNT(*) AS total_number_of_rows 
From
    dbo.credit_risk_dataset 
-- 32581

/* Number of rows after eliminating the nulls and irrelevent values */
-- For Null values 
Delete FROM dbo.credit_risk_dataset
WHERE 
    person_emp_length IS NULL
    OR
    loan_int_rate IS NULL
-- Rows now 
SELECT 
    COUNT(*) FROM dbo.credit_risk_dataset

--28638 ROWS 

SELECT 
    MIN(person_age) AS MIN_AGE,
    MAX(person_age) AS MAX_AGE
FROM
    dbo.credit_risk_dataset
-- Remove Age less than 18 and greater than 75
DELETE FROM dbo.credit_risk_dataset
WHERE 
    person_age > 75
    OR 
    person_age < 18
    
-- Rows count now 
SELECT 
    COUNT(*) FROM dbo.credit_risk_dataset 

--28630 ROWS 

/* Check income range */
SELECT 
    MIN(person_income) AS MIN_INCOME,
    MAX(person_income) AS MAX_INCOME
FROM
    dbo.credit_risk_dataset

-- The range of income is MIN 4000 TO MAX 2039784
-- No need to eliminate anything cause INCOME <= 0 IS not found 

-- Validate the intrest rate 
SELECT 
    MIN(loan_int_rate) AS MIN_INT,
    MAX(loan_int_rate) AS MAX_INT
FROM
    dbo.credit_risk_dataset

--intrest range is MIN 5.420% To MAX 23.2199 %
-- So need to eliminate anything 
/* =========================================================
CREDIT RISK PORTFOLIO ANALYSIS
Dataset: credit_risk_dataset
Author: Siddhesh Salve
Purpose: End-to-End Risk & Segmentation Analysis
========================================================= */


/* =========================================================
Q1. Overall Portfolio Risk Metrics
Business Question:
What is the overall portfolio size, number of defaults,
and baseline default rate?
========================================================= */
SELECT
    COUNT(*) AS total_applications,
    SUM(CASE WHEN loan_status = 1 THEN 1 ELSE 0 END) AS total_defaults,
    CAST(AVG(CAST(loan_status AS DECIMAL(10,2))) * 100 AS DECIMAL(10,2)) 
        AS overall_default_rate_pct
FROM credit_risk_dataset;


/* =========================================================
Q2. Default Rate by Loan Grade
Business Question:
Does loan grading (A–G) correctly reflect increasing risk?
========================================================= */
SELECT
    loan_grade,
    COUNT(*) AS total_loans,
    SUM(CASE WHEN loan_status = 1 THEN 1 ELSE 0 END) AS defaults,
    CAST(AVG(CAST(loan_status AS DECIMAL(10,2))) * 100 AS DECIMAL(10,2)) 
        AS default_rate_pct
FROM credit_risk_dataset
GROUP BY loan_grade
ORDER BY loan_grade;


/* =========================================================
Q3. Default Rate by Loan Purpose
Business Question:
Which loan purposes carry the highest default risk?
========================================================= */
SELECT
    loan_intent,
    COUNT(*) AS total_loans,
    CAST(AVG(CAST(loan_status AS DECIMAL(10,2))) * 100 AS DECIMAL(10,2)) 
        AS default_rate_pct
FROM credit_risk_dataset
GROUP BY loan_intent
ORDER BY default_rate_pct DESC;


/* =========================================================
Q4. Impact of Home Ownership on Default Risk
Business Question:
Does home ownership status influence default likelihood?
========================================================= */
SELECT
    person_home_ownership,
    COUNT(*) AS total_loans,
    CAST(AVG(CAST(loan_status AS DECIMAL(10,2))) * 100 AS DECIMAL(10,2)) 
        AS default_rate_pct
FROM credit_risk_dataset
GROUP BY person_home_ownership
ORDER BY default_rate_pct DESC;


/* =========================================================
Q5. Average Interest Rate by Loan Status
Business Question:
Are defaulters charged higher interest rates?
========================================================= */
SELECT
    loan_status,
    CAST(AVG(loan_int_rate) AS DECIMAL(10,2)) AS avg_interest_rate
FROM credit_risk_dataset
GROUP BY loan_status;


/* =========================================================
Q6. Income Comparison: Defaulters vs Non-Defaulters
Business Question:
Is lower income a primary driver of default?
========================================================= */
SELECT
    loan_status,
    CAST(AVG(person_income) AS DECIMAL(10,2)) AS avg_annual_income
FROM credit_risk_dataset
GROUP BY loan_status;


/* =========================================================
Q7. Loan Burden (Loan-to-Income Ratio) Analysis
Business Question:
At what loan burden level does default risk spike?
========================================================= */
SELECT
    CASE
        WHEN loan_percent_income < 0.20 THEN 'Low Burden (<20%)'
        WHEN loan_percent_income BETWEEN 0.20 AND 0.40 THEN 'Medium Burden (20–40%)'
        ELSE 'High Burden (>40%)'
    END AS burden_category,
    COUNT(*) AS total_loans,
    CAST(AVG(CAST(loan_status AS DECIMAL(10,2))) * 100 AS DECIMAL(10,2)) 
        AS default_rate_pct
FROM credit_risk_dataset
GROUP BY
    CASE
        WHEN loan_percent_income < 0.20 THEN 'Low Burden (<20%)'
        WHEN loan_percent_income BETWEEN 0.20 AND 0.40 THEN 'Medium Burden (20–40%)'
        ELSE 'High Burden (>40%)'
    END
ORDER BY default_rate_pct DESC;


/* =========================================================
Q8. Historical Default Impact
Business Question:
How does prior default history affect current risk?
========================================================= */
SELECT
    cb_person_default_on_file,
    COUNT(*) AS total_loans,
    CAST(AVG(CAST(loan_status AS DECIMAL(10,2))) * 100 AS DECIMAL(10,2)) 
        AS default_rate_pct
FROM credit_risk_dataset
GROUP BY cb_person_default_on_file;


/* =========================================================
Q9. Credit History Length vs Default Risk
Business Question:
Are borrowers with longer credit histories safer?
========================================================= */
SELECT
    CASE
        WHEN cb_person_cred_hist_length <= 5 THEN 'New Credit (0–5 Years)'
        WHEN cb_person_cred_hist_length BETWEEN 6 AND 10 THEN 'Established (6–10 Years)'
        ELSE 'Veteran (>10 Years)'
    END AS credit_history_group,
    COUNT(*) AS total_loans,
    CAST(AVG(CAST(loan_status AS DECIMAL(10,2))) * 100 AS DECIMAL(10,2)) 
        AS default_rate_pct
FROM credit_risk_dataset
GROUP BY
    CASE
        WHEN cb_person_cred_hist_length <= 5 THEN 'New Credit (0–5 Years)'
        WHEN cb_person_cred_hist_length BETWEEN 6 AND 10 THEN 'Established (6–10 Years)'
        ELSE 'Veteran (>10 Years)'
    END
ORDER BY default_rate_pct DESC;


/* =========================================================
Q10. Age Group Risk Segmentation
Business Question:
Which borrower age group shows the highest risk?
========================================================= */
SELECT
    CASE
        WHEN person_age < 25 THEN 'Young (<25)'
        WHEN person_age BETWEEN 25 AND 35 THEN 'Young Adult (25–35)'
        WHEN person_age BETWEEN 36 AND 50 THEN 'Adult (36–50)'
        ELSE 'Senior (>50)'
    END AS age_group,
    COUNT(*) AS total_loans,
    CAST(AVG(CAST(loan_status AS DECIMAL(10,2))) * 100 AS DECIMAL(10,2)) 
        AS default_rate_pct
FROM credit_risk_dataset
GROUP BY
    CASE
        WHEN person_age < 25 THEN 'Young (<25)'
        WHEN person_age BETWEEN 25 AND 35 THEN 'Young Adult (25–35)'
        WHEN person_age BETWEEN 36 AND 50 THEN 'Adult (36–50)'
        ELSE 'Senior (>50)'
    END
ORDER BY default_rate_pct DESC;


/* =========================================================
Q11. Total Capital at Risk (Exposure)
Business Question:
What is the total loan amount currently in default?
========================================================= */
SELECT
    SUM(loan_amnt) AS total_exposure_in_default
FROM credit_risk_dataset
WHERE loan_status = 1;


/* =========================================================
Q12. High-Value Low-Risk Customers ("Gold Segment")
Business Question:
How many ideal customers exist and what is their avg loan size?
========================================================= */
SELECT
    COUNT(*) AS ideal_customers,
    CAST(AVG(loan_amnt) AS DECIMAL(10,2)) AS avg_loan_size
FROM credit_risk_dataset
WHERE person_income > 80000
  AND cb_person_default_on_file = 'N'
  AND loan_status = 0;


/* =========================================================
Q13. Cross-Analysis: Income vs Home Ownership
Business Question:
Are high-income renters riskier than low-income homeowners?
========================================================= */
SELECT
    person_home_ownership,
    CASE
        WHEN person_income < 40000 THEN 'Low Income'
        WHEN person_income BETWEEN 40000 AND 80000 THEN 'Mid Income'
        ELSE 'High Income'
    END AS income_bracket,
    CAST(AVG(CAST(loan_status AS DECIMAL(10,2))) * 100 AS DECIMAL(10,2)) 
        AS default_rate_pct
FROM credit_risk_dataset
GROUP BY
    person_home_ownership,
    CASE
        WHEN person_income < 40000 THEN 'Low Income'
        WHEN person_income BETWEEN 40000 AND 80000 THEN 'Mid Income'
        ELSE 'High Income'
    END
ORDER BY person_home_ownership, income_bracket;


/* =========================================================
Q14. Maximum Loan Amount by Grade (Policy Validation)
Business Question:
Are higher-risk grades receiving lower loan limits?
========================================================= */
SELECT
    loan_grade,
    MAX(loan_amnt) AS max_loan_given,
    CAST(AVG(loan_amnt) AS DECIMAL(10,2)) AS avg_loan_given
FROM credit_risk_dataset
GROUP BY loan_grade
ORDER BY loan_grade;


/* =========================================================
Q15. "Red Flag" High-Risk Cohort
Business Question:
How risky are renters with high burden and past defaults?
========================================================= */
SELECT
    COUNT(*) AS risky_applicants,
    CAST(AVG(CAST(loan_status AS DECIMAL(10,2))) * 100 AS DECIMAL(10,2)) 
        AS default_rate_pct
FROM credit_risk_dataset
WHERE person_home_ownership = 'RENT'
  AND loan_percent_income > 0.40
  AND cb_person_default_on_file = 'Y';

