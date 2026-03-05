
-- ======================================================
-- SQL PROJECT QUESTIONS
-- Dataset: PC Sales
-- ======================================================

-- BASIC QUESTIONS

-- 1. Count the total number of sales records.
SELECT * FROM tech_sales
-- 2. Count the number of sales per Continent.
SELECT continent, COUNT (*) AS number_of_sales
FROM tech_sales
GROUP BY continent
-- 3. Count the number of sales per Country or State.
SELECT Country_or_State, COUNT (*) AS number_of_sales
FROM tech_sales
GROUP BY Country_or_State
-- 4. List all distinct Shop Name values.
SELECT DISTINCT shop_name
FROM tech_sales
-- 5. Find the average Sale Price.
SELECT AVG(sale_price) AS avg_sale_price
FROM tech_sales
-- 6. Find the highest and lowest Sale Price.
SELECT MAX(sale_price) AS highest, MIN(sale_price) AS lowest
FROM tech_sales
-- 7. Count the number of sales by Payment Method.
SELECT payment_method,COUNT(*) AS no_of_sales
FROM tech_sales
GROUP BY Payment_Method
-- 8. Count the number of sales by Channel (Online vs Offline).
SELECT Channel,COUNT(*) AS no_of_sales
FROM tech_sales
GROUP BY Channel
-- 9. Count the number of sales by Priority level.
SELECT Priority,COUNT(*) AS no_of_sales
FROM tech_sales
GROUP BY Priority
-- 10. Count the number of distinct PC Make values.
SELECT COUNT(DISTINCT pc_make) AS no_of_brands
FROM tech_sales