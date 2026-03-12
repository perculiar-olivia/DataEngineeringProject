-- ADVANCED QUESTIONS
SELECT * FROM tech_sales
-- 21. Calculate profit per Shop Name.
SELECT shop_name,(sale_price - cost_price) AS profit_per_shop_name
FROM tech_sales
-- 22. Calculate profit margin per sale ((Sale Price - Cost Price) / Sale Price).
SELECT *,((Sale_Price - Cost_Price) / Sale_Price) * 100 AS profit_margin
FROM tech_sales
-- 23. Determine which Continent has the highest total revenue.
SELECT TOP 1 continent AS total_amount
FROM tech_sales
ORDER BY total_amount DESC

SELECT TOP 1 continent,(sale_price - cost_price) AS total_revenue
FROM tech_sales
ORDER BY total_revenue DESC
-- 24. Calculate average Sale Price per RAM size.
SELECT ram, AVG(sale_price) AS avg_sale_price
FROM tech_sales
GROUP BY RAM
-- 25. Find the PC Model with the highest Sale Price.
SELECT TOP 1 pc_make, Sale_Price AS highest_price
FROM tech_sales
ORDER BY Sale_Price DESC
-- 26. Calculate the average number of days between Purchase Date and Ship Date.
SELECT AVG(DATEDIFF(DAY, 
TRY_CAST(purchase_date AS datetime), 
TRY_CAST(ship_date AS datetime))) AS DateDiffInDays
FROM tech_sales
WHERE Purchase_Date IS NOT NULL AND Ship_Date IS NOT NULL

SELECT AVG(DATEDIFF(DAY,
TRY_CONVERT(datetime,purchase_date), 
TRY_CONVERT(datetime, ship_date))) AS DateDiffInDays
FROM tech_sales
WHERE purchase_date IS NOT NULL AND ship_date IS NOT NULL

-- 27. Determine which Sales Person Department generates the highest revenue.
SELECT TOP 1 sales_person_department, (sale_price - cost_price) AS highest_revenue
FROM tech_sales
ORDER BY highest_revenue DESC
-- 28. Calculate total revenue per Storage Capacity.
SELECT storage_capacity,SUM(sale_price - cost_price) AS total_revenue
FROM tech_sales
GROUP BY Storage_Capacity
-- 29. Identify sales where Sale Price is lower than PC Market Price.
SELECT *
FROM tech_sales
WHERE Sale_Price < PC_Market_Price
-- 30. Rank Sales Person Name by Total Sales per Employee using a window function.
SELECT Sales_Person_Name,Total_Sales_per_Employee,
ROW_NUMBER () OVER(ORDER BY Total_Sales_per_Employee) AS sales_row_number,
RANK () OVER(ORDER BY Total_Sales_per_Employee) AS overall_rank
FROM tech_sales


SELECT Sales_Person_Name,Total_Sales_per_Employee,
SUM(Total_Sales_per_Employee) OVER(ORDER BY sales_person_name) AS running_total
FROM tech_sales