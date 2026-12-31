-- Lesson 3: JOINs
-- Database: BrightMart (SQL Server)

-- Q1: (a) Show the first 5 orders (by OrderID) with ProductName and Category.
USE BrightMart
SELECT TOP 5 o.OrderID, o.ProductID, p.ProductName
FROM orders AS o
JOIN products AS p
	ON o.ProductID = p.ProductID;

-- (b) How many rows does the inner join of orders and products return?
SELECT COUNT(*)
FROM orders AS o
JOIN products AS p
	ON o.ProductID = p.ProductID;

-- Q2: (a) How many orders have no matching product?
SELECT *
FROM orders AS o
LEFT JOIN customers AS C
	ON O.CustomerID = C.CustomerID
WHERE C.CustomerID IS NULL;

-- (b) How many orders have no matching customer?
SELECT COUNT(*)
FROM orders AS o
LEFT JOIN customers AS c
    ON o.CustomerID = c.CustomerID
WHERE c.CustomerID IS NULL;

-- Q3: Net Revenue by Category, for orders with Status = 'Delivered' and Quantity above 0
-- STEP 1: See the revenue for each order
SELECT TOP 10 o.OrderID, p.Category,
       o.Quantity * p.UnitPrice * (1 - o.Discount) AS Revenue
FROM orders AS o
JOIN products AS p
    ON o.ProductID = p.ProductID
WHERE o.Status = 'Delivered'
  AND o.Quantity > 0;

-- STEP 2: Sum it by category
SELECT p.Category, CAST(ROUND(SUM(p.UnitPrice * o.Quantity * (1 - o.Discount)), 2) AS DECIMAL (10,2)) AS NetRevenue
FROM orders AS o 
JOIN products as P
	ON o.ProductID = p.ProductID
WHERE o.Status = 'Delivered'
	AND  o.Quantity > 0
GROUP BY p.Category
ORDER BY NetRevenue DESC;

-- Q4: The same Net Revenue by Region. Customers that don't exist in the customers table must appear as 'Unknown'.
SELECT COALESCE(c.Region, 'Unknown') AS Region, CAST(ROUND(SUM(p.UnitPrice * o.Quantity * (1 - o.Discount)), 2) AS DECIMAL (10,2)) AS NetRevenue
FROM orders AS o 
JOIN products AS P
	ON o.ProductID = p.ProductID
LEFT JOIN customers AS c
	ON o.CustomerID = c.CustomerID
WHERE o.Status = 'Delivered'
	AND  o.Quantity > 0
GROUP BY Region
ORDER BY NetRevenue DESC;

-- Q5: (a) The top 3 products by Net Revenue, showing ProductName.
SELECT TOP 3 p.ProductName, CAST(ROUND(SUM(p.UnitPrice * o.Quantity * (1 - o.Discount)), 2) AS DECIMAL (10,2)) AS NetRevenue
FROM orders AS o
JOIN products AS p
	ON o.ProductID = p.ProductID
WHERE o.Status = 'Delivered'
	AND o.Quantity > 0
GROUP BY p.ProductName
ORDER BY NetRevenue DESC;

-- (b) The top 5 customers by Net Revenue, showing CustomerID and CustomerName
SELECT TOP 5 o.CustomerID, c.CustomerName, CAST(ROUND(SUM(p.UnitPrice * o.Quantity * (1 - o.Discount)), 2) AS DECIMAL (10,2)) AS NetRevenue
FROM orders AS o 
JOIN products AS P
	ON o.ProductID = p.ProductID
LEFT JOIN customers AS c
	ON o.CustomerID = c.CustomerID
WHERE o.Status = 'Delivered'
	AND  o.Quantity > 0
GROUP BY o.CustomerID, c.CustomerName
ORDER BY NetRevenue DESC, CustomerID;

-- (c) Return rate by Category.
SELECT p.Category, CAST(ROUND(SUM(CASE WHEN o.Status = 'Returned' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS DECIMAL (10,2)) AS ReturnRate
FROM orders AS o
JOIN products AS p
	ON o.ProductID = p.ProductID
WHERE o.Status <> 'Cancelled'
	AND Quantity > 0
GROUP BY p.Category
ORDER BY ReturnRate DESC;