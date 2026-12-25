--------------------------------------------------------------------


USE NikamoozDB;
GO

-- بدون جدول SELECT
SELECT N'علی';
SELECT 1, 5*4, 'Test', N'علی';
GO

-- Orders انتخاب تمامی ستون‌های جدول
SELECT * FROM dbo.Orders;
GO

-- Drag & Drop درج تمامی ستون‌های یک جدول با استفاده از
SELECT
	[OrderID], [CustomerID], [EmployeeID], [OrderDate], [ShipperID], [Freight]
FROM dbo.Orders;
GO

-- Orders انتخاب ستون‌های دلخواه از جدول
SELECT
	OrderID, OrderDate
FROM dbo.Orders;
GO
--------------------------------------------------------------------
 
/* Alias
<expression> AS <alias> (Readable & Safety)
<expression> <alias>
<alias> = <expression>
*/

-- <expression> AS <alias> 
--YEAR >> this is function to extract years from date 
SELECT
	EmployeeID, YEAR(OrderDate) AS OrderYear
FROM dbo.Orders;
GO

-- <alias> = <expression>
SELECT
	EmployeeID, OrderYear = YEAR(OrderDate)  
FROM dbo.Orders;
GO

-- <expression> <alias>
SELECT
	EmployeeID, YEAR(OrderDate)  OrderYear
FROM dbo.Orders;
GO

-- !!!همیشه قرار نیست کوئری ها این قدر ساده باشد
SELECT
	OrderID OrderDate
FROM dbo.Orders;
GO

-- معادل کوئری بالا
SELECT 
	OrderID AS OrderDate
FROM dbo.Orders;
GO
--------------------------------------------------------------------

-- ???
SELECT 
	OrderID, YEAR(OrderDate) AS OD
FROM dbo.Orders
	WHERE OD > 2015;
GO

-- اصلاح کوئری بالا
SELECT 
	OrderID, YEAR(OrderDate) AS OD
FROM dbo.Orders
	WHERE YEAR(OrderDate) > 2015;
GO

-- ???
SELECT 
	OrderID, YEAR(OrderDate) AS OD
FROM dbo.Orders
	WHERE OrderDate > 2015;
GO

--??? اصلاح کوئری بالا
SELECT 
	OrderID, YEAR(OrderDate) AS OD
FROM dbo.Orders
	WHERE OrderDate > '2015'; -- '20151231'
GO

/*
Data type precedence
https://docs.microsoft.com/en-us/sql/t-sql/data-types/data-type-precedence-transact-sql?view=sql-server-2017

Data type conversion (Database Engine)
https://docs.microsoft.com/en-us/sql/t-sql/data-types/data-type-conversion-database-engine?view=sql-server-ver15
*/

SELECT 
	OrderID, YEAR(OrderDate) AS OD
FROM dbo.Orders
	WHERE OrderDate >= '20160101';
GO