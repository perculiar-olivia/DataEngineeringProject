-- INTERMEDIATE QUESTIONS
SELECT * FROM tech_sales 
-- 11. Calculate total revenue (SUM of Sale Price).
SELECT SUM(sale_price) AS total_revenue
FROM tech_sales
-- 12. Calculate total profit (SUM of Sale Price - Cost Price).
SELECT SUM(sale_price - Cost_Price) AS total_profit
FROM tech_sales
-- 13. Find the average Discount Amount.
SELECT AVG(discount_amount) AS avg_discount_amount
FROM tech_sales
-- 14. Calculate total Finance Amount issued.
SELECT SUM(CAST(finance_amount AS bigint)) AS total_finance_amount
FROM tech_sales

SELECT SUM(CONVERT(bigint,finance_amount)) AS total_finance_amount
FROM tech_sales
-- 15. Find total revenue per PC Make.
SELECT pc_make, SUM(sale_price) AS total_revenue
FROM tech_sales
GROUP BY PC_Make

SELECT pc_make, SUM(sale_price - Discount_Amount) AS total_revenue
FROM tech_sales
GROUP BY PC_Make
-- 16. Find average Sale Price per Storage Type.
SELECT storage_type, AVG(sale_price) AS avg_sale_price
FROM tech_sales
GROUP BY Storage_Type
-- 17. Calculate total revenue per Shop Name.
SELECT Shop_Name, SUM(sale_price) AS total_revenue
FROM tech_sales
GROUP BY Shop_Name
-- 18. Calculate total revenue per Sales Person Name.
SELECT Sales_Person_Name, SUM(sale_price) AS total_revenue
FROM tech_sales
GROUP BY Sales_Person_Name
-- 19. Find average Credit Score per Payment Method.
SELECT payment_method, AVG(Credit_Score) AS avg_credit_score
FROM tech_sales
GROUP BY payment_method
-- 20. Calculate total Cost of Repairs per Sales Person Department.
SELECT Sales_Person_Department, SUM(CAST(Cost_of_Repairs AS bigint)) AS total_cost_of_repairs
FROM tech_sales
GROUP BY Sales_Person_Department

SELECT Sales_Person_Department, SUM(CAST(Cost_of_Repairs AS int)) AS total_cost_of_repairs
FROM tech_sales
GROUP BY Sales_Person_Department