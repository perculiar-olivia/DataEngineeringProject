--Which brand generates the most revenue?
SELECT TOP 1 pc_make, SUM(sale_price) AS total_revenue
FROM tech_sales
GROUP BY PC_Make
ORDER BY total_revenue DESC
--Which processor type sells the most?
SELECT TOP 1 ram, COUNT(sale_price) AS sales
FROM tech_sales
GROUP BY ram
ORDER BY sale_price DESC
--What is the average PC price?

--What is the most expensive PC sold?

--Which brands dominate the market share?

--What percentage of revenue comes from high-end machines?

--Which PCs are priced above the average market price?
