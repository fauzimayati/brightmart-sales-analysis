-- Lesson 1: Summaries with GROUP BY
-- Database: BrightMart (SQL Server)

-- Q1: (a) How many orders are in each Status?
USE BrightMart
SELECT Status, COUNT(*) AS Orders
FROM orders
GROUP BY Status;

-- (b) How many orders are in each Channel?
SELECT Channel, COUNT (*) AS Orders
FROM orders
GROUP BY Channel;

-- Q2: Show in one query: The number of orders, total quantity, average quantity (2 decimals), smallest and largest quantity. For orders with Status = 'Delivered' and Quantity above 0.
SELECT 
	COUNT(*) AS Orders,
	SUM(Quantity) AS TotalQty,
	CAST(AVG(Quantity*1.0) AS DECIMAL(10,2)) AS AvgQty,
	MIN(Quantity) AS MinQty,
	MAX(Quantity) AS MaxQty
FROM orders
WHERE Status = 'Delivered'
	AND Quantity > 0;

-- Q3: (a) Count of orders by Channel and Status
SELECT Channel, Status, COUNT(*) AS Orders
FROM orders
GROUP BY Channel, Status
ORDER BY Channel, Status;

-- (b) Count of Delivered orders per month, with the busiest month first.
SELECT MONTH(OrderDate) AS MonthNo, COUNT(*) AS Qty
FROM orders
WHERE Status = 'Delivered'
GROUP BY MONTH(OrderDate)
ORDER BY Qty DESC, MonthNo;

-- Q4: (a) Which products (ProductID) have at least 20 orders in total?
SELECT ProductID, COUNT(*) AS Orders
FROM orders
GROUP BY ProductID 
HAVING COUNT(*) >= 20
ORDER BY Orders DESC, ProductID;

-- (b) For Delivered orders with Quantity above 0, which ProductID has the largest total quantity, and what is it?
SELECT TOP 1 ProductID, SUM(Quantity) AS TotalQty
FROM orders
WHERE Status = 'Delivered' 
	AND Quantity > 0
GROUP BY ProductID
ORDER BY TotalQty DESC, ProductID;

-- Q5: How many customers have 2 or more Returned orders? Who has the most, and how many?
SELECT CustomerID, COUNT(*) Qty
FROM orders
WHERE Status = 'Returned'
GROUP BY CustomerID
HAVING COUNT(*) >= 2
ORDER BY Qty DESC, CustomerID;