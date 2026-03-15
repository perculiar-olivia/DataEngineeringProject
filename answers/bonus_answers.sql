SELECT * FROM tech_sales
--Which brand generates the most revenue?
SELECT TOP 1 pc_make, SUM(sale_price) AS total_revenue
FROM tech_sales
GROUP BY PC_Make
ORDER BY total_revenue DESC
--Which processor type sells the most?
SELECT TOP 1 ram, COUNT(sale_price) AS sales
FROM tech_sales
GROUP BY ram, Sale_Price
ORDER BY sale_price DESC
--What is the average PC price?
SELECT AVG(sale_price) AS average_pc_price
FROM tech_sales
--What is the most expensive PC sold?
SELECT TOP 1 pc_make, MAX(sale_price) AS most_expensive_pc
FROM tech_sales
GROUP BY PC_Make, Sale_Price
ORDER BY Sale_Price DESC
--Which brands dominate the market share?
SELECT pc_make, 
SUM(sale_price) AS pc_sales,
(SUM(sale_price) *100/ SUM(SUM(sale_price)) OVER()) AS market_share_percentage
FROM tech_sales
GROUP BY PC_Make
ORDER BY market_share_percentage DESC
--What percentage of revenue comes from high-end machines?
SELECT ram,
SUM(cast(sale_price)AS bigint) AS machine_revenue,
(SUM(sale_price)*100/SUM(SUM(sale_price)) OVER()) AS percentage_revenue
FROM tech_sales
GROUP BY ram
ORDER BY percentage_revenue DESC
--Which PCs are priced above the average market price?
