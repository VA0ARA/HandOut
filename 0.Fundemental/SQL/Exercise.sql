/*
GROUP BY حل برخی از تمرینات موضوعی مرتبط با
*/

-- تمرین شماره 2
SELECT
	COUNT(OrderID) AS Num_Orders
FROM dbo.Orders
	WHERE OrderDate > '2016-05-04';
GO
---------------------------------------------------

-- تمرین شماره 5
SELECT
	YEAR(OrderDate) AS OrderYear, MONTH(OrderDate) AS OrderMonth,
	COUNT(OrderID) AS Num
FROM dbo.Orders
	WHERE MONTH(OrderDate) = 2
GROUP BY YEAR(OrderDate), MONTH(OrderDate);
GO
---------------------------------------------------

-- تمرین شماره 6
SELECT
	YEAR(OrderDate) AS OrderDate, MONTH(OrderDate) AS OrderMonth,
	AVG(Freight) AS AVG_Freight
FROM dbo.Orders
GROUP BY YEAR(OrderDate), MONTH(OrderDate);
GO
---------------------------------------------------

-- تمرین شماره 8
SELECT
	CustomerID,
	COUNT(OrderID) AS Num,
	MAX(OrderDate) AS New_Order,
	MIN(OrderDate) AS Old_Order
FROM dbo.Orders
	WHERE OrderDate BETWEEN '2015-01-01' AND '2015-03-31'
GROUP BY CustomerID
	HAVING COUNT(OrderID) > 2;
GO