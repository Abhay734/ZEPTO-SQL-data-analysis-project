drop table if exists Zepto;

create table zepto(
sku_id SERIAL PRIMARY KEY,
category VARCHAR(120),
name VARCHAR(120) NOT NULL,
mrp NUMERIC(8,2),
discountPercent NUMERIC(5,2),
availableiQuantity INTEGER,
discountedSellingPrice NUMERIC(8,2),
weightInGms INTEGER,
outofStock BOOLEAN,
quantity INTEGER
)



--data exploration 

--count of rows 

SELECT COUNT(*) FROM Zepto;


-- sample data 

SELECT * FROM Zepto
LIMIT 10;

--NULL VALUES

SELECT * FROM Zepto
WHERE name IS NULL
OR 
category IS NULL
OR 
mrp IS NULL
OR 
discountPercent IS NULL
OR
discountedSellingPrice IS NULL
OR 
WeightinGms IS NULL
OR
availableiQuantity IS NULL
OR 
outofStock IS NULL
OR 
quantity IS NULL;


--Different product id 


SELECT DISTINCT category 
FROM Zepto
ORDER BY category;

--products instock or out of stock 
SELECT outofStock, COUNT(sku_id)
FROM zepto
GROUP BY outofStock;

--product names present multiple times 
SELECT name, COUNT(sku_id) as "Number of SKUS"
FROM Zepto
GROUP BY name
HAVING COUNT(sku_id) > 1
ORDER BY COUNT(sku_id) DESC;

--DATA CLEANING 

--PRODUCT WITH PRICE ZERO 

SELECT * FROM  Zepto
WHERE mrp = 0 OR discountedSellingPrice = 0;

DELETE FROM Zepto
WHERE mrp = 0;

--convert paise into rupees
UPDATE Zepto 
SET mrp = mrp/100.0,
discountedSellingPrice = discountedSellingPrice/100.0;


SELECT mrp,discountedSellingPrice FROM zepto;


--FIND THE TOP 10 BEST VALUE PRODUCTS BASED ON THE DISCOUNTED PERCENTAGE.
SELECT DISTINCT name,mrp,discountPercent
from Zepto
order by discountPercent DESC
LIMIT 10;


--WHAT ARE THE PRODUCTS WITH HIGH MRP BUT UT OF STOCK
SELECT DISTINCT name,mrp
FROM Zepto
WHERE outofStock = TRUE AND mrp > 300
ORDER BY mrp DESC;

--CALCULATE REVENUE OF EACH PRODDUCT 

SELECT category,
SUM(discountedSellingPrice * availableiQuantity) AS  total_revenue
FROM zepto
GROUP BY category
ORDER BY total_revenue;

--FIND ALL THE PRODUCTS WHERE MRP IS GREATER THAN 500 AND DISCOUNT IS LESS THAN 10%

SELECT DISTINCT name,mrp,discountPercent 
FROM Zepto
WHERE mrp > 500 and discountPercent < 10
ORDER BY mrp Desc, discountPercent DESC;

-- identify the top 5 categories offerreing the highest average discount percentage 
SELECT category,
AVG(discountPercent) AS avg_discount 
FROM Zepto
GROUP BY category
ORDER BY avg_discount DESC;
