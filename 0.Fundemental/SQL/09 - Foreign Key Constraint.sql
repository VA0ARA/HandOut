--------------------------------------------------------------------
/*
SQL Server 2019ره آموزشی کوئری‌نویسی در 
Site:        http://www.NikAmooz.com
Email:       Info@NikAmooz.com
Instagram:   https://instagram.com/nikamooz/
Telegram:	 https://telegram.me/nikamooz
Created By:  Mehdi Shishebory 
*/
--------------------------------------------------------------------

USE master;
GO

-- در صورت وجود Test01 حذف دیتابیس 
DROP DATABASE IF EXISTS Test01;
GO

-- Test01 ایجاد دیتابیس 
CREATE DATABASE Test01;
GO

--------------------------------------------------------------------
/*
FOREIGN KEY CONSTRAINT
(Column Level) در سطح فیلد
*/

USE Test01;
GO

-- بررسی جهت وجود جدول و حذف آن
DROP TABLE IF EXISTS Orders,Customers;
GO

-- (Parent) ایجاد جدول پدر
CREATE TABLE Customers
(
	ID INT PRIMARY KEY ,
	CompanyName NVARCHAR(100)
);
GO

-- Customers های جدول CONSTRAINT مشاهده
EXEC sp_HelpConstraint 'Customers';
GO

-- Customers درج رکورد در جدول
INSERT INTO Customers 
	VALUES	(100,N'تهران گستر'),
			(101,N'ایران گستر'),
			(102,N'ایرانیان');
GO

-- Customers مشاهده رکوردهای جدول
SELECT * FROM Customers;
GO

-- بررسی جهت وجود جدول و حذف آن
DROP TABLE IF EXISTS Orders;
GO
	
-- (Child) ایجاد جدول فرزند
CREATE TABLE Orders
(
	ID INT REFERENCES Customers(ID) --FK
	ON DELETE CASCADE
	ON UPDATE CASCADE,
	OrderDate CHAR(10)
);
GO

-- Orders های جدول CONSTRAINT مشاهده
EXEC sp_HelpConstraint 'Orders'
GO

-- درج رکورد در جدول
INSERT INTO Orders 
	VALUES	(100,'1395.03.25'),
			(101,'1395.03.29'), (101,'1395.04.01'),
			(102,'1395.04.02'), (102,'1395.04.03'), (102,'1395.04.11');
GO

-- مشاهده رکوردهای جداول پدر و فرزند
SELECT * FROM Customers;
SELECT * FROM Orders;
GO

-- (Parent) درج رکورد در جدول
INSERT INTO Customers 
	VALUES	(103,N'نیک آموز');
GO

-- Customers مشاهده رکوردهای جدول
SELECT * FROM Customers;
GO

-- (Child) درج رکورد در جدول
INSERT INTO Orders 
	VALUES	(104,'1395.04.22');
GO

-- (Parent) حذف رکورد از جدول
DELETE FROM Customers
	WHERE ID = 100;
GO

-- مشاهده رکوردهای جداول پدر و فرزند
SELECT * FROM Customers;
SELECT * FROM Orders;
GO

-- (Child) حذف رکورد از جدول
DELETE FROM Orders
	WHERE ID = 101;
GO

-- مشاهده رکوردهای جدول
SELECT * FROM Customers;
SELECT * FROM Orders;
GO

-- (Parent) به‌روز رسانی رکورد در جدول
UPDATE Customers
	SET ID = 1000
		WHERE ID = 102;
GO
		
-- مشاهده رکوردهای جداول پدر و فرزند
SELECT * FROM Customers;
SELECT * FROM Orders;
GO

-- (Child) به‌روز رسانی رکورد در جدول
UPDATE Orders
	SET ID = 2000
		WHERE ID = 1000;
GO

--------------------------------------------------------------------
/*
FOREIGN KEY CONSTRAINT
(Table Level) در سطح جدول
*/

-- بررسی جهت وجود جدول و حذف آن
DROP TABLE IF EXISTS ParentTbl;
GO

-- (Parent) ایجاد جدول پدر
CREATE TABLE ParentTbl
(
	Col1 INT,
	Col2 INT,
	PRIMARY KEY(Col1,Col2)
);
GO

-- (Parent) درج رکورد در جدول
INSERT INTO ParentTbl 
	VALUES	(1,1),(1,2),
			(2,1),(2,2);
GO

-- ParentTbl مشاهده رکوردهای جدول
SELECT * FROM ParentTbl;
GO

-- ParentTbl های جدول CONSTRAINT مشاهده
EXEC sp_HelpConstraint 'ParentTbl';
GO

-- بررسی جهت وجود جدول و حذف آن
DROP TABLE IF EXISTS ChildTbl;
GO

-- (Child) ایجاد جدول فرزند
CREATE TABLE ChildTbl
(
	Fld1 INT,
	Fld2 INT,
	Title VARCHAR(10),
	FOREIGN KEY(Fld1,Fld2) REFERENCES ParentTbl(Col1,Col2)
);
GO

-- (Child) درج رکورد در جدول
INSERT INTO ChildTbl 
	VALUES	(1,1,'test1'), (1,2,'test2'),
			(2,1,'test3'), (2,2,'test4');
GO

-- ChildTbl مشاهده رکوردهای جدول
SELECT * FROM ChildTbl;
GO

-- ChildTbl های جدول CONSTRAINT مشاهده
EXEC sp_HelpConstraint 'ChildTbl';
GO

-- (Parent) درج رکورد در جدول
INSERT INTO ParentTbl 
	VALUES (3,3);
GO

-- (Child) درج رکورد در جدول
INSERT INTO ChildTbl 
	VALUES (10, 10, 'test10');
GO

-- (Parent) حذف رکورد از جدول
DELETE FROM ParentTbl
	WHERE Col1 = 1 
	AND Col2 = 1;
GO

-- (Child) حذف رکورد از جدول
DELETE FROM ChildTbl
	WHERE Fld1 = 1 
	AND Fld2 = 1;
GO

-- مشاهده رکوردهای جداول پدر و فرزند
SELECT * FROM ParentTbl;
SELECT * FROM ChildTbl;
GO

-- (Parent) به‌روز رسانی رکورد در جدول
UPDATE ParentTbl
	SET Col2 = 20
		WHERE Col1 = 1;
GO

-- (Child) به‌روز رسانی رکورد در جدول
UPDATE ChildTbl
	SET Fld2 = 20
		WHERE Fld1 = 1;
GO