-- Lesson 1: SELECT, WHERE, ORDER BY
-- Database: BrightMart (SQL Server)

-- Q1: (a) Show the first 10 rows of orders.
USE BrightMart
SELECT TOP 10 * 
FROM orders;

-- (b) List the distinct Status values and the distinct Channel values. How many of each?
SELECT DISTINCT Status
FROM orders;

-- Q2: (a) How many rows are in orders?
SELECT COUNT (*) 
FROM orders;

-- (b) How many orders have Quantity of 0 or less?
SELECT COUNT(*)
FROM orders
WHERE Quantity <= 0;

-- (c) How many orders have ProductID = 'P099'?
SELECT COUNT(*)
FROM orders
WHERE ProductID = 'P099';

-- Q3: (a) How many orders are Delivered, in the Online channel, with Quantity of 5 or more?
SELECT COUNT(*)
FROM orders
WHERE Status = 'Delivered'
	AND Channel = 'Online'
	AND Quantity >= 5;

-- (b) How many orders are Returned with an OrderDate in March 2026?
SELECT COUNT(*)
FROM orders
WHERE Status = 'Returned'
	AND OrderDate BETWEEN '2026-03-01' AND '2026-03-31'

-- Q4: (a) The top 5 orders by Quantity.
SELECT TOP 5 OrderID, Quantity
FROM orders
ORDER BY Quantity DESC, OrderID;

-- (b) The 3 earliest-joined customers in the West region.
SELECT TOP 3 CustomerID, CustomerName, JoinDate
FROM customers
WHERE Region = 'West'
ORDER BY JoinDate;

-- (c) How many orders have a ProductID of P001, P002 or P003?
SELECT COUNT(*)
FROM orders
WHERE ProductID IN ('P001', 'P002', 'P003');

-- (d) How many customers have a name starting with "A"?
SELECT COUNT(*)
FROM customers
WHERE CustomerName LIKE 'A%';

-- Q5: The 3 orders with the largest Quantity where Discount is at least 0.1, Status is not Cancelled and Quantity is above 0.
SELECT TOP 3 OrderID, Quantity, Discount
FROM orders
	WHERE Discount >= 0.1
	AND Status <> 'Cancelled'
	AND Quantity > 0
ORDER BY Quantity DESC, OrderID