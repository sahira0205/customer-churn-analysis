-- ============================================================
-- Customer Churn Analysis — SQL Queries
-- Database: MySQL 8.0+
-- Dataset : customer_churn (7,043 rows)
-- ============================================================

-- ── HOW TO IMPORT ────────────────────────────────────────────
-- 1. CREATE DATABASE churn_db;
-- 2. USE churn_db;
-- 3. Use MySQL Workbench Table Data Import Wizard, OR:
--    LOAD DATA INFILE '/path/to/customer_churn.csv'
--    INTO TABLE customer_churn
--    FIELDS TERMINATED BY ',' ENCLOSED BY '"'
--    LINES  TERMINATED BY '\n'
--    IGNORE 1 ROWS;


-- ── TABLE CREATION ───────────────────────────────────────────
CREATE TABLE IF NOT EXISTS customer_churn (
    customerID        VARCHAR(20) PRIMARY KEY,
    gender            VARCHAR(10),
    SeniorCitizen     TINYINT,
    Partner           VARCHAR(5),
    Dependents        VARCHAR(5),
    tenure            INT,
    PhoneService      VARCHAR(5),
    MultipleLines     VARCHAR(30),
    InternetService   VARCHAR(20),
    OnlineSecurity    VARCHAR(30),
    OnlineBackup      VARCHAR(30),
    DeviceProtection  VARCHAR(30),
    TechSupport       VARCHAR(30),
    StreamingTV       VARCHAR(30),
    StreamingMovies   VARCHAR(30),
    Contract          VARCHAR(30),
    PaperlessBilling  VARCHAR(5),
    PaymentMethod     VARCHAR(40),
    MonthlyCharges    DECIMAL(8,2),
    TotalCharges      DECIMAL(10,2),
    Churn             VARCHAR(5)
);


-- ════════════════════════════════════════════════════════════
--  SECTION 1 — OVERVIEW & BASIC STATS
-- ════════════════════════════════════════════════════════════

-- Q1: Overall churn rate
SELECT
    COUNT(*)                                    AS total_customers,
    SUM(Churn = 'Yes')                          AS churned,
    SUM(Churn = 'No')                           AS retained,
    ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn;


-- Q2: Average monthly charges and tenure overall
SELECT
    ROUND(AVG(MonthlyCharges), 2)  AS avg_monthly_charges,
    ROUND(AVG(TotalCharges),   2)  AS avg_total_charges,
    ROUND(AVG(tenure),         1)  AS avg_tenure_months,
    MAX(tenure)                    AS max_tenure_months,
    MIN(tenure)                    AS min_tenure_months
FROM customer_churn;


-- Q3: Gender distribution
SELECT
    gender,
    COUNT(*)                                             AS total,
    SUM(Churn = 'Yes')                                   AS churned,
    ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2)     AS churn_rate_pct
FROM customer_churn
GROUP BY gender
ORDER BY churn_rate_pct DESC;


-- Q4: Senior citizen breakdown
SELECT
    CASE WHEN SeniorCitizen = 1 THEN 'Senior' ELSE 'Non-Senior' END AS segment,
    COUNT(*)                                                          AS total_customers,
    SUM(Churn = 'Yes')                                                AS churned,
    ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2)                  AS churn_rate_pct
FROM customer_churn
GROUP BY SeniorCitizen
ORDER BY churn_rate_pct DESC;


-- ════════════════════════════════════════════════════════════
--  SECTION 2 — CONTRACT & SERVICE ANALYSIS
-- ════════════════════════════════════════════════════════════

-- Q5: Churn rate by contract type (key business driver)
SELECT
    Contract,
    COUNT(*)                                             AS total_customers,
    SUM(Churn = 'Yes')                                   AS churned,
    ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2)     AS churn_rate_pct,
    ROUND(AVG(MonthlyCharges), 2)                        AS avg_monthly_charges,
    ROUND(AVG(tenure), 1)                                AS avg_tenure_months
FROM customer_churn
GROUP BY Contract
ORDER BY churn_rate_pct DESC;


-- Q6: Churn rate by internet service type
SELECT
    InternetService,
    COUNT(*)                                             AS total_customers,
    SUM(Churn = 'Yes')                                   AS churned,
    ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2)     AS churn_rate_pct,
    ROUND(AVG(MonthlyCharges), 2)                        AS avg_monthly_charges
FROM customer_churn
GROUP BY InternetService
ORDER BY churn_rate_pct DESC;


-- Q7: Churn rate by payment method
SELECT
    PaymentMethod,
    COUNT(*)                                             AS total_customers,
    SUM(Churn = 'Yes')                                   AS churned,
    ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2)     AS churn_rate_pct
FROM customer_churn
GROUP BY PaymentMethod
ORDER BY churn_rate_pct DESC;


-- Q8: Do paperless billing customers churn more?
SELECT
    PaperlessBilling,
    COUNT(*)                                             AS total_customers,
    SUM(Churn = 'Yes')                                   AS churned,
    ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2)     AS churn_rate_pct
FROM customer_churn
GROUP BY PaperlessBilling;


-- Q9: Phone service & multiple lines vs churn
SELECT
    PhoneService,
    MultipleLines,
    COUNT(*)                                             AS total_customers,
    SUM(Churn = 'Yes')                                   AS churned,
    ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2)     AS churn_rate_pct
FROM customer_churn
GROUP BY PhoneService, MultipleLines
ORDER BY churn_rate_pct DESC;


-- ════════════════════════════════════════════════════════════
--  SECTION 3 — TENURE & CHARGES SEGMENTATION
-- ════════════════════════════════════════════════════════════

-- Q10: Churn rate by tenure group (bucket customers into bands)
SELECT
    CASE
        WHEN tenure BETWEEN 0  AND 12 THEN '0–12 months  (New)'
        WHEN tenure BETWEEN 13 AND 24 THEN '13–24 months (Growing)'
        WHEN tenure BETWEEN 25 AND 48 THEN '25–48 months (Established)'
        ELSE                                '49–72 months (Loyal)'
    END AS tenure_group,
    COUNT(*)                                             AS total_customers,
    SUM(Churn = 'Yes')                                   AS churned,
    ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2)     AS churn_rate_pct,
    ROUND(AVG(MonthlyCharges), 2)                        AS avg_monthly_charges
FROM customer_churn
GROUP BY tenure_group
ORDER BY MIN(tenure);


-- Q11: Average monthly charges for churned vs retained customers
SELECT
    Churn,
    ROUND(AVG(MonthlyCharges), 2)   AS avg_monthly_charges,
    ROUND(MIN(MonthlyCharges), 2)   AS min_monthly_charges,
    ROUND(MAX(MonthlyCharges), 2)   AS max_monthly_charges,
    ROUND(AVG(tenure), 1)           AS avg_tenure_months,
    COUNT(*)                        AS customer_count
FROM customer_churn
GROUP BY Churn;


-- Q12: Top 10 customers with highest monthly charges (churned)
SELECT
    customerID,
    gender,
    Contract,
    InternetService,
    MonthlyCharges,
    TotalCharges,
    tenure
FROM customer_churn
WHERE Churn = 'Yes'
ORDER BY MonthlyCharges DESC
LIMIT 10;


-- Q13: Top 10 customers with highest lifetime value (TotalCharges) who churned
SELECT
    customerID,
    Contract,
    tenure,
    MonthlyCharges,
    TotalCharges,
    PaymentMethod
FROM customer_churn
WHERE Churn = 'Yes'
ORDER BY TotalCharges DESC
LIMIT 10;


-- ════════════════════════════════════════════════════════════
--  SECTION 4 — ADD-ON SERVICES IMPACT
-- ════════════════════════════════════════════════════════════

-- Q14: Does having Online Security reduce churn?
SELECT
    OnlineSecurity,
    COUNT(*)                                             AS total_customers,
    SUM(Churn = 'Yes')                                   AS churned,
    ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2)     AS churn_rate_pct
FROM customer_churn
WHERE InternetService != 'No'
GROUP BY OnlineSecurity
ORDER BY churn_rate_pct DESC;


-- Q15: Streaming services vs churn (TV + Movies combined)
SELECT
    StreamingTV,
    StreamingMovies,
    COUNT(*)                                             AS total_customers,
    SUM(Churn = 'Yes')                                   AS churned,
    ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2)     AS churn_rate_pct
FROM customer_churn
WHERE InternetService != 'No'
GROUP BY StreamingTV, StreamingMovies
ORDER BY churn_rate_pct DESC;


-- ════════════════════════════════════════════════════════════
--  SECTION 5 — RISK SEGMENTATION & BUSINESS USE-CASES
-- ════════════════════════════════════════════════════════════

-- Q16: High-risk segment — Month-to-month + Fiber + Electronic check
SELECT
    COUNT(*)                                             AS high_risk_customers,
    SUM(Churn = 'Yes')                                   AS already_churned,
    ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2)     AS churn_rate_pct,
    ROUND(AVG(MonthlyCharges), 2)                        AS avg_monthly_charges
FROM customer_churn
WHERE Contract        = 'Month-to-month'
  AND InternetService = 'Fiber optic'
  AND PaymentMethod   = 'Electronic check';


-- Q17: Identify at-risk customers still active (for retention outreach)
SELECT
    customerID,
    gender,
    SeniorCitizen,
    tenure,
    Contract,
    InternetService,
    PaymentMethod,
    MonthlyCharges
FROM customer_churn
WHERE Churn          = 'No'
  AND Contract       = 'Month-to-month'
  AND tenure         < 12
  AND MonthlyCharges > 70
ORDER BY MonthlyCharges DESC
LIMIT 20;


-- Q18: Revenue at risk — total monthly charges of at-risk non-churned customers
SELECT
    ROUND(SUM(MonthlyCharges), 2)   AS monthly_revenue_at_risk,
    COUNT(*)                        AS at_risk_customers
FROM customer_churn
WHERE Churn          = 'No'
  AND Contract       = 'Month-to-month'
  AND tenure         < 12;


-- Q19: Churn by Partner & Dependents status
SELECT
    Partner,
    Dependents,
    COUNT(*)                                             AS total_customers,
    SUM(Churn = 'Yes')                                   AS churned,
    ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2)     AS churn_rate_pct
FROM customer_churn
GROUP BY Partner, Dependents
ORDER BY churn_rate_pct DESC;


-- Q20: Monthly churn cohort — churn count by tenure month (trend line data)
SELECT
    tenure          AS months_with_company,
    COUNT(*)        AS total_customers,
    SUM(Churn = 'Yes') AS churned_count,
    ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY tenure
ORDER BY tenure;


-- ════════════════════════════════════════════════════════════
--  SECTION 6 — SUMMARY VIEW (for Power BI / Reporting)
-- ════════════════════════════════════════════════════════════

-- Q21 (Bonus): Full KPI summary in one query
SELECT
    COUNT(*)                                               AS total_customers,
    SUM(Churn = 'Yes')                                     AS total_churned,
    ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2)       AS overall_churn_rate_pct,
    ROUND(AVG(MonthlyCharges), 2)                          AS avg_monthly_charges,
    ROUND(AVG(CASE WHEN Churn='Yes' THEN MonthlyCharges END), 2) AS avg_churned_monthly_charges,
    ROUND(AVG(tenure), 1)                                  AS avg_tenure_months,
    ROUND(AVG(CASE WHEN Churn='Yes' THEN tenure END), 1)   AS avg_churned_tenure_months,
    ROUND(SUM(MonthlyCharges) - SUM(CASE WHEN Churn='Yes' THEN MonthlyCharges ELSE 0 END), 2)
                                                           AS retained_monthly_revenue
FROM customer_churn;
