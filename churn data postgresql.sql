select * from customer_churn;


-- =======================================================
-- Q1. What is the total number of customers?
-- =======================================================
SELECT COUNT(*) AS total_customers
FROM "customer_churn";



-- =======================================================
-- Q2. What is the total number of churned customers where Churn is Yes?
-- =======================================================
SELECT COUNT(*) AS total_churned_customers
FROM customer_churn
WHERE "Churn" = 'Yes';



-- =======================================================
-- Q3. What is the overall churn rate in percentage?
-- =======================================================
SELECT 
    ROUND(100.0 * SUM(CASE WHEN "Churn" = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS overall_churn_rate_percent
FROM customer_churn;



-- =======================================================
-- Q4. Average Monthly Charges
-- =======================================================
SELECT ROUND(AVG("Monthly_Charges")::numeric, 2) AS average_monthly_charges
FROM customer_churn;


-- =======================================================
-- Q5. AVG() se (Sabse common)
-- =======================================================
SELECT AVG("Monthly_Charges") AS average_monthly_charges
FROM customer_churn;

-- =======================================================
-- Q6. Churn by Contract Type
-- =======================================================
SELECT
    "Contract_Type",
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE "Churn" = 'Yes') AS churned_customers
FROM customer_churn
GROUP BY "Contract_Type";


-- =======================================================
-- Q8. Churn by State
-- =======================================================
SELECT 
    "State",
    COUNT(*) FILTER (WHERE "Churn" = 'Yes') AS churned_customers
FROM customer_churn
GROUP BY "State"
ORDER BY churned_customers DESC;


-- =======================================================
-- Q9. Payment Method wise Customer
-- =======================================================
SELECT 
    "Payment_Method",
    COUNT(*) AS customers
FROM customer_churn
GROUP BY "Payment_Method"
ORDER BY customers DESC;


-- =======================================================
-- Q10. Subscription Type wise Customer
-- =======================================================
SELECT 
    "Subscription_Type",
    COUNT(*) AS total_customers
FROM customer_churn
GROUP BY "Subscription_Type"
ORDER BY total_customers DESC;


-- =======================================================
-- Q11. Highest Revenue States
-- =======================================================
SELECT 
    "State",
    SUM("Total_Charges") AS "State_charges"
FROM "customer_churn"
WHERE "State" IS NOT NULL
GROUP BY "State"
ORDER BY 2 DESC;


-- =============================================================
-- Q12. What is the average monthly charges by contract type?
-- =============================================================
SELECT "Contract_Type",
       AVG("Monthly_Charges")
FROM "customer_churn"
GROUP BY "Contract_Type";


-- =======================================================
-- Q13. Senior Citizens Churn
-- =======================================================
SELECT 
    "Senior_Citizen",
    COUNT(*)
FROM "customer_churn"
WHERE "Churn" = 'Yes'
GROUP BY "Senior_Citizen";

-- =======================================================
-- Q14. Top 10 High Value Customers
-- =======================================================
SELECT 
    "Customer_Name",
    "Customer_Value"
FROM "customer_churn"
ORDER BY "Customer_Value" DESC
LIMIT 10;