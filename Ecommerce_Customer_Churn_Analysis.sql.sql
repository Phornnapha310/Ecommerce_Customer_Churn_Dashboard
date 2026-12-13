ALTER TABLE staging_customer_churn
RENAME COLUMN `ï»¿Age` TO `Age`;
DESCRIBE staging_customer_churn;
CREATE TABLE customer_churn (
	Age INT ,
    Gender VARCHAR(10),
    Country VARCHAR(10),
    City VARCHAR(30),
    Membership_Years DECIMAL(10,2),
    Login_Frequency INT,
	Session_Duration_Avg DECIMAL(10,2),
    Pages_Per_Session DECIMAL(10,2),
    Wishlist_Items INT,
    Average_Order_Value DECIMAL(10,2),
	Days_Since_Last_Purchase INT,
	Returns_Rate DECIMAL(10,2),
    Email_Open_Rate DECIMAL(10,2),
    Customer_Service_Calls INT,
    Product_Reviews_Written INT,
    Social_Media_Engagement_Score DECIMAL(10,2),
    Mobile_App_Usage DECIMAL(10,2), 
    Payment_Method_Diversity INT,
    Lifetime_Value DECIMAL(10,2),
    Credit_Balance DECIMAL(10,2),
    Churned TINYINT,
    Signup_Quarter VARCHAR(10),
    Total_Purchases INT,
    Cart_Abandonment_Rate DECIMAL(10,2),
    Discount_Usage_Rate DECIMAL(10,2)
);
INSERT INTO customer_churn (
	Age,
	Gender,
	Country, 
	City,
	Membership_Years,
	Login_Frequency,
	Session_Duration_Avg,
	Pages_Per_Session,
	Wishlist_Items,
	Average_Order_Value,
	Days_Since_Last_Purchase,
	Returns_Rate,
	Email_Open_Rate,
	Customer_Service_Calls,
	Product_Reviews_Written,
	Social_Media_Engagement_Score,
	Mobile_App_Usage,
	Payment_Method_Diversity,
	Lifetime_Value, 
	Credit_Balance,
	Churned,
	Signup_Quarter,
	Total_Purchases,
	Cart_Abandonment_Rate,
	Discount_Usage_Rate
)
SELECT 
	CAST(NULLIF(TRIM(REPLACE(Age, CHAR(13), '')), '') AS SIGNED),
    NULLIF(TRIM(REPLACE(Gender, CHAR(13), '')), ''),
    NULLIF(TRIM(REPLACE(Country, CHAR(13), '')), ''),
    NULLIF(TRIM(REPLACE(City, CHAR(13), '')), ''),
    CAST(NULLIF(TRIM(REPLACE(Membership_Years, CHAR(13), '')), '') AS DECIMAL(10,2)),
    CAST(NULLIF(TRIM(REPLACE(Login_Frequency, CHAR(13), '')), '') AS SIGNED),
    CAST(NULLIF(TRIM(REPLACE(Session_Duration_Avg, CHAR(13), '')), '') AS DECIMAL(10,2)),
    CAST(NULLIF(TRIM(REPLACE(Pages_Per_Session, CHAR(13), '')), '') AS DECIMAL(10,2)),
    CAST(NULLIF(TRIM(REPLACE(Wishlist_Items, CHAR(13), '')), '') AS SIGNED),
    CAST(NULLIF(TRIM(REPLACE(Average_Order_Value, CHAR(13), '')), '') AS DECIMAL(10,2)),
    CAST(NULLIF(TRIM(REPLACE(Days_Since_Last_Purchase, CHAR(13), '')), '') AS SIGNED),
    CAST(NULLIF(TRIM(REPLACE(Returns_Rate, CHAR(13), '')), '') AS DECIMAL(10,2)),
    CAST(NULLIF(TRIM(REPLACE(Email_Open_Rate, CHAR(13), '')), '') AS DECIMAL(10,2)),
    CAST(NULLIF(TRIM(REPLACE(Customer_Service_Calls, CHAR(13), '')), '') AS SIGNED),
    CAST(NULLIF(TRIM(REPLACE(Product_Reviews_Written, CHAR(13), '')), '') AS SIGNED),
    CAST(NULLIF(TRIM(REPLACE(Social_Media_Engagement_Score, CHAR(13), '')), '') AS DECIMAL(10,2)),
    CAST(NULLIF(TRIM(REPLACE(Mobile_App_Usage, CHAR(13), '')), '') AS DECIMAL(10,2)),
    CAST(NULLIF(TRIM(REPLACE(Payment_Method_Diversity, CHAR(13), '')),'') AS SIGNED),
    CAST(NULLIF(TRIM(REPLACE(Lifetime_Value, CHAR(13), '')), '') AS DECIMAL(10,2)),
    CAST(NULLIF(TRIM(REPLACE(Credit_Balance, CHAR(13), '')), '') AS DECIMAL(10,2)),
    CAST(NULLIF(TRIM(REPLACE(Churned, CHAR(13), '')), '') AS SIGNED),
    NULLIF(TRIM(REPLACE(Signup_Quarter, CHAR(13), '')), ''),
    CAST(NULLIF(TRIM(REPLACE(Total_Purchases, CHAR(13), '')), '') AS SIGNED),
    CAST(NULLIF(TRIM(REPLACE(Cart_Abandonment_Rate, CHAR(13), '')), '') AS DECIMAL(10,2)),
    CAST(NULLIF(TRIM(REPLACE(Discount_Usage_Rate, CHAR(13), '')), '') AS DECIMAL(10,2))
FROM staging_customer_churn;

-- Analysis: Customer Churn Basic EDA
-- Analysis 1: Overall Customer Churn Rate
SELECT 
	COUNT(*) AS Total_Customer,
    SUM(Churned = 1) AS Churned_Customers,
    SUM(Churned = 0) AS Active_Customers,
    ROUND(
		SUM(Churned = 1) * 100.0 / COUNT(*), 2
	) AS Churn_Rate
    FROM customer_churn;

-- Analysis 2: Purchase Behavior by Churn Status
SELECT 
	Churned,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(Total_Purchases),2) AS Avg_Purchases,
    MIN(Total_Purchases) AS Min_Purchases,
    MAX(Total_Purchases) AS Max_Purchases
FROM customer_churn
GROUP BY Churned
ORDER BY Churned;

-- Analysis 3: Email Engagement by Churn Status
SELECT 
	Churned,
    COUNT(Email_Open_Rate) AS Customer_With_Email_Data,
    ROUND(AVG(Email_open_Rate),2) AS Avg_Email_Open_Rate
FROM customer_churn
GROUP BY Churned
ORDER BY Churned;

-- Analysis 4: Discount Usage by Churn Status
SELECT 
	Churned,
    COUNT(Discount_Usage_Rate) AS Customer_With_Data,
    ROUND(AVG(Discount_Usage_Rate), 2) AS Avg_Discount_Usage
FROM customer_churn
GROUP BY Churned
ORDER BY Churned;

-- Analysis 5: Cart Abandoment by Churn Status
SELECT
	Churned,
    COUNT(Cart_Abandonment_Rate) AS Customer_With_Data,
    ROUND(AVG(Cart_Abandonment_Rate), 2) AS Avg_Cart_Abandoment
FROM customer_churn
GROUP BY Churned
ORDER BY Churned;

-- Analysis 6: Returns Rate by Churn Status
SELECT
	Churned,
    COUNT(Returns_Rate) AS Customer_With_Data,
    ROUND(AVG(Returns_Rate), 2) AS Avg_Returns_Rate
FROM customer_churn
GROUP BY Churned
ORDER BY Churned;

-- Analysis 7: 	Login Frequency by Churn Status
SELECT
	Churned,
    COUNT(Login_Frequency) AS Customer_With_Data,
    ROUND(AVG(Login_Frequency), 2) AS Avg_Login_Frequency
FROM customer_churn
GROUP BY Churned
ORDER BY Churned;

-- Analysis 8: 	Session Duration by Churn Status
SELECT
    Churned,
    COUNT(Session_Duration_Avg) AS Customers_With_Data,
    ROUND(AVG(Session_Duration_Avg), 2) AS Avg_Session_Duration
FROM customer_churn
GROUP BY Churned
ORDER BY Churned;

-- Analysis 9: Purchase Recency Exploration
-- 9.1 Purchase Recency Summary
SELECT
	MIN(Days_Since_Last_Purchase) AS Min_Days,
    MAX(Days_Since_Last_Purchase) AS Max_Days,
    ROUND(AVG(Days_Since_Last_Purchase), 2) AS Avg_Days,
    COUNT(Days_Since_Last_Purchase) AS Total_Customers
FROM customer_churn;

-- 9.2 Customer Distribution by Exact Purchase Recency
SELECT
	Days_Since_Last_Purchase,
    COUNT(*) AS Customer_Count
FROM customer_churn
WHERE Days_Since_Last_Purchase IS NOT NULL
GROUP BY Days_Since_Last_Purchase
ORDER BY Days_Since_Last_Purchase;

-- 9.3 Customer Distribution by Purchase Recency
SELECT
	CASE
		WHEN Days_Since_Last_Purchase BETWEEN 0 AND 29 THEN '0-29 Days'
        WHEN Days_Since_Last_Purchase BETWEEN 30 AND 59 THEN '30-59 Days'
        WHEN Days_Since_Last_Purchase BETWEEN 60 AND 89 THEN '60-89 Days'
        WHEN Days_Since_Last_Purchase BETWEEN 90 AND 119 THEN '90-119 Days'
        WHEN Days_Since_Last_Purchase BETWEEN 120 AND 149 THEN '120-149 Days'
        WHEN Days_Since_Last_Purchase BETWEEN 150 AND 179 THEN '150-179 Days'
        WHEN Days_Since_Last_Purchase BETWEEN 180 AND 209 THEN '180-209 Days'
        WHEN Days_Since_Last_Purchase BETWEEN 210 AND 239 THEN '210-239 Days'
        WHEN Days_Since_Last_Purchase BETWEEN 240 AND 269 THEN '240-269 Days'
        WHEN Days_Since_Last_Purchase BETWEEN 270 AND 299 THEN '270-299 Days'
	END AS Purchase_Recency_Group,
    COUNT(*) AS Customer_Count
FROM customer_churn
WHERE Days_Since_Last_Purchase IS NOT NULL
GROUP BY Purchase_Recency_Group
ORDER BY MIN(Days_Since_Last_Purchase);

-- Analysis 10: Churn Rate by Purchase Recency
WITH Customer_Groups AS ( 
	SELECT 
		CASE 
			WHEN Days_Since_Last_Purchase BETWEEN 0 AND 29 THEN '0-29 Days'
			WHEN Days_Since_Last_Purchase BETWEEN 30 AND 59 THEN '30-59 Days'
			WHEN Days_Since_Last_Purchase BETWEEN 60 AND 89 THEN '60-89 Days'
			WHEN Days_Since_Last_Purchase BETWEEN 90 AND 119 THEN '90-119 Days'
			WHEN Days_Since_Last_Purchase BETWEEN 120 AND 149 THEN '120-149 Days'
			WHEN Days_Since_Last_Purchase BETWEEN 150 AND 179 THEN '150-179 Days'
			WHEN Days_Since_Last_Purchase BETWEEN 180 AND 209 THEN '180-209 Days'
			WHEN Days_Since_Last_Purchase BETWEEN 210 AND 239 THEN '210-239 Days'
			WHEN Days_Since_Last_Purchase BETWEEN 240 AND 269 THEN '240-269 Days'
			WHEN Days_Since_Last_Purchase BETWEEN 270 AND 299 THEN '270-299 Days'
		ELSE '299+ Days'
	END AS Purchase_Recency_Group, Days_Since_Last_Purchase, Churned
FROM customer_churn
WHERE Days_Since_Last_Purchase IS NOT NULL
)

SELECT 
	Purchase_Recency_Group,
    COUNT(*) AS Total_Customers,
    SUM(Churned = 1) AS Churned_Customers,
    ROUND(AVG(Churned) *100, 2) AS Churn_Rate
FROM Customer_Groups
GROUP BY Purchase_Recency_Group
ORDER BY MIN(Days_Since_Last_Purchase);

-- Analysis 11: Customer Engagement and Purchase Recency
-- 11.1 Explore Login Frequency
SELECT
	MIN(Login_Frequency) AS Min_Login,
    MAX(Login_Frequency) AS Max_Login,
    ROUND(AVG(Login_Frequency), 2) AS Avg_Login,
    COUNT(Login_Frequency) AS Customers_With_Data,
    COUNT(DISTINCT Login_Frequency) AS Unique_Values
FROM customer_churn;

-- 11.2 Login Frequency Distribution
SELECT 
	Login_Frequency,
    COUNT(*) AS Customer_Count
FROM customer_churn
GROUP BY Login_Frequency
ORDER BY Login_Frequency;

-- 11.3 Group Customers by Login Frequency
SELECT
	CASE 
		WHEN Login_Frequency BETWEEN 0 AND 9 THEN 'Low'
        WHEN Login_Frequency BETWEEN 10 AND 19 THEN 'Medium'
        WHEN Login_Frequency BETWEEN 20 AND 29 THEN 'High'
        ELSE 'Very High'
	END AS Login_Group,
    COUNT(*) AS Customer_Count
FROM customer_churn
GROUP BY Login_Group
ORDER BY MIN(Login_Frequency);

-- 11.4 Analyze Purchase Recency and Login Frequency vs Churn
CREATE OR REPLACE VIEW vw_churn_by_recency_login AS
WITH Customer_Groups AS (
	SELECT 
		CASE 
			WHEN Days_Since_Last_Purchase < 30 THEN '0-29 Days'
            WHEN Days_Since_Last_Purchase < 60 THEN '30-59 Days'
            WHEN Days_Since_Last_Purchase < 90 THEN '60-89 Days'
            ELSE '90+ Days'
		END AS Purchase_Group,
        
        CASE 
			WHEN Login_Frequency <= 6 THEN 'Low (0-6)'
            WHEN Login_Frequency <= 11 THEN 'Moderate (7-11)'
            WHEN Login_Frequency <= 17 THEN 'High (12-17)'
            ELSE 'Very High (18-46)'
		END AS Login_Frequency_Label, Churned
	FROM customer_churn
    WHERE Days_Since_Last_Purchase IS NOT NULL AND Login_Frequency IS NOT NULL
)

SELECT 
	Purchase_Group,
    Login_Frequency_Label,
    COUNT(*) AS Total_Customers,
    SUM(Churned) AS Churned_Customers,
    ROUND(AVG(Churned) * 100, 2) AS Churn_Rate
FROM Customer_Groups
GROUP BY Purchase_Group, Login_Frequency_Label
ORDER BY Purchase_Group, Login_Frequency_Label;

-- 12 Analysis: Average Order Value by Churn Status
SELECT
	Churned,
    COUNT(Average_Order_Value) AS Customers_With_Data,
    ROUND(AVG(Average_Order_Value), 2) AS Avg_Order_Value
FROM customer_churn
GROUP BY Churned
ORDER BY Churned;
        
        
