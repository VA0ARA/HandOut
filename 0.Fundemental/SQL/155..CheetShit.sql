-----------------------------------------------database----------------------------------------
-- ایجاد یک دیتابیس ساده
CREATE DATABASE Test01;
GO
USE Test01;
GO
-- Test01 مشاهده مشخصات دیتابیس
SELECT * FROM sys.sysfiles;
GO
EXEC SP_HELPFILE;
GO
-- SQL 2016 بررسی جهت وجود دیتابیس و حذف آن قبل از
IF  DB_ID('Test01')>0
BEGIN
	DROP DATABASE Test01;
END
GO
-- به‌بعد SQL 2016 بررسی جهت وجود دیتابیس و حذف آن از
DROP DATABASE IF EXISTS Test01; -- DIE دستور
GO
-------------------------------------------------------------Table-----------------------------------
-- UserTable ایجاد جدول
CREATE TABLE UserTable
(
	Code int NOT NULL,
	Family NVARCHAR(100) NULL
);
GO
-- UserTable مشاهده اطلاعات جدول
EXEC SP_help 'UserTable';
GO
-- UserTable مشاهده اطلاعات جدول
SELECT * FROM INFORMATION_SCHEMA.COLUMNS
	WHERE table_name = 'UserTable';
GO

-- UserTable درج رکورد در جدول
INSERT INTO UserTable (Code,Family)
	VALUES	(1, N'طاهری'),(2, N'باقری');
GO

-- UserTable مشاهده رکوردهای جدول
SELECT * FROM UserTable;
GO
-- بررسی جهت وجود جدول و حذف آن 
DROP TABLE IF EXISTS UserTable;
GO
-- Users تغییرات بر روی ساختار جدول
CREATE TABLE Users
(
	Family VARCHAR(10)
);
GO
SELECT * FROM Users;
GO
ALTER TABLE Users
	ALTER COLUMN Family NVARCHAR(10);
GO

-- اضافه نمودن ستون جدید
ALTER TABLE Users
	ADD City NVARCHAR(10);
GO
-------------------------------------------------------------------------FROM
USE NikamoozDB;
GO

-- Orders مشاهده برخی از فیلدهای جدول
SELECT
	OrderID, CustomerID, EmployeeID, OrderDate
FROM dbo.Orders;
GO
-- FROM در بخش Alias استفاده از
--نام مستعار
SELECT
	O.OrderID, O.CustomerID
FROM dbo.Orders AS O;
GO
/* استفاده از [] برای جداول با نام‌های دوبخشی */
DROP TABLE IF EXISTS [Order Details]; --DIE
GO

-- Order Details ایجاد جدول
CREATE TABLE [Order Details]
(
	ID INT
);
GO
-- Order Details مشاهده رکوردهای جدول
SELECT * FROM [Order Details];
GO
--انواع سلکت
USE NikamoozDB
SELECT * 
 FROM Orders

SELECT *
FROM NikamoozDB..Orders

SELECT *
FROM NikamoozDB.Sales.Orders
--4 part
SELECT *
FROM [remotServer]NikamoozDB.Sales.Orders
------------------------------------------SCHEMA-------------------------
-- مشاهده اسکیمای پیش‌فرض
SELECT SCHEMA_NAME();
GO
-- مشاهده فهرستی از اسکیماهای دیتابیس
SELECT * FROM SYS.schemas;
GO
-- نحوه ایجاد اسکیما
CREATE SCHEMA MySchema;
GO
DROP TABLE IF EXISTS MySchema.Tbl1;
GO
-- MySchema در اسکیمای Tbl1 ایجاد جدول
CREATE TABLE MySchema.Tbl1
(
	ID INT
);
GO
-- دسترسی به اسکیمای یک جدول
SELECT * 
FROM INFORMATION_SCHEMA.TABLES   /* تمامی اسکیماهای مرتبط با جداول یک دیتابیس */
	WHERE TABLE_NAME = 'Tbl1';
GO
-- عدم نوشتن نام اسکیما و خطا
SELECT * FROM Tbl1; -- MySchema.Tbl1
GO

-- MySchema.Tbl1 درج رکورد در جدول
INSERT INTO MySchema.Tbl1
	VALUES (1),(2),(3),(4),(5);
GO

-- MySchema.Tbl1 مشاهده رکوردهای جدول
SELECT * FROM MySchema.Tbl1;
GO

DROP TABLE IF EXISTS Tbl1;
GO

--  در اسکیمای پیش‌فرض Tbl1 ایجاد جدول
CREATE TABLE Tbl1
(
	ID INT
);
GO

-- Tbl1 درج رکورد در جدول
INSERT INTO Tbl1
	VALUES (100),(200),(300),(400),(500);
GO

-- Tbl1 مشاهده رکوردهای جدول
SELECT * FROM Tbl1;
SELECT * FROM dbo.Tbl1;
GO

-- MySchema.Tbl1 مشاهده رکوردهای جدول
SELECT * FROM MySchema.Tbl1;
GO
SELECT * FROM Tbl1;
 
-- از دیتابیس Tbl1 حذف هر دو جدول
DROP TABLE IF EXISTS  MySchema.Tbl1,Tbl1;
GO
---------------------------------------DISTINCT-------------------------
/*
.مشاهده فهرست کارمندانی که با مشتری 71 ثبت سفارش داشته‌اند
.طبیعی است که یک کارمند برای یک مشتری چندین ثبت سفارش را انجام داده باشد
*/
SELECT 
	EmployeeID
FROM dbo.Orders
	WHERE CustomerID = 71;
GO
/*
DISTINCT
عدم درنظر گرفتن مقادیر تکراری
*/
SELECT
	DISTINCT EmployeeID
FROM dbo.Orders
	WHERE CustomerID = 71;
GO
/*
مشاهده فهرست کارمندانی که با مشتری 71
.ثبت سفارش داشته‌اند به‌همراه سال ثبت سفارش
تکرار رکوردها
*/ 
SELECT 
	EmployeeID, YEAR(OrderDate) AS OrderYear
FROM dbo.Orders
	WHERE CustomerID = 71
ORDER BY EmployeeID;
GO

-- بر روی بیش از یک ستون DISTINCT عملیات
SELECT 
	 DISTINCT EmployeeID, YEAR(OrderDate) AS OrderYear
FROM dbo.Orders
	WHERE CustomerID = 71
ORDER BY EmployeeID;
GO

-- ORDER BY و DISTINCT چالش
SELECT 
	DISTINCT State
FROM dbo.Employees;
GO

SELECT 
	  DISTINCT State, EmployeeID
FROM dbo.Employees
ORDER BY EmployeeID;
GO

-- ایجاد خطا
SELECT 
	   DISTINCT State
FROM dbo.Employees
ORDER BY EmployeeID;
GO
--------------------------------------------Top-----------------------
-- فهرست تمامی‌سفارشات، مرتب‌شده بر اساس 
SELECT
	OrderID, OrderDate
FROM dbo.Orders
GO

-- N   =   می تواند شامل هر مقداری باشد
--		     N
SELECT TOP (1000) *
FROM Orders
-- انتخاب پنج درصد از  سفارش‌های ثبت‌شده
SELECT
	TOP (5) PERCENT OrderID, OrderDate
FROM dbo.Orders
GO

-- ORDER BY بدون استفاده از TOP فیلتر
SELECT
	TOP (5) OrderID, OrderDate, CustomerID, EmployeeID
FROM dbo.Orders;
GO
--  انتخاب  پنج سفارش ثبت ‌شده با در نظر گرفتن سایر مقادیر برابر

SELECT
	TOP (15)  OrderID, OrderDate, CustomerID, EmployeeID
FROM dbo.Orders
ORDER BY OrderDate DESC;
GO

SELECT
	TOP (5) WITH TIES OrderID, OrderDate, CustomerID, EmployeeID
FROM dbo.Orders
ORDER BY OrderDate DESC;
GO








------------------------------------------------ِفعلا نیازی نیست------------------------------------------
USE master;
GO
-- ایجاد یک دیتابیس با چندین فایل به‌همراه تنظیمات اولیه
CREATE DATABASE Test01 
	ON
    (NAME = naDB1, FILENAME = 'E:\TmpDB\Test01Data1.mdf', SIZE = 10MB, MAXSIZE = 100, FILEGROWTH = 20MB),
    (NAME = naDB2, FILENAME = 'E:\TmpDB\Test01Data2.ndf', SIZE = 15MB, MAXSIZE = 100, FILEGROWTH = 20%),
    (NAME = naDB3, FILENAME = 'E:\TmpDB\Test01Data3.ndf', SIZE = 10MB, MAXSIZE = UNLIMITED, FILEGROWTH = 20)
LOG ON 
   (NAME = naL1, FILENAME = 'E:\TmpDB\Test01Log1.ldf', SIZE = 100MB, MAXSIZE = 100, FILEGROWTH = 20),
   (NAME = naL2, FILENAME = 'E:\TmpDB\Test01Log2.ldf', SIZE = 50MB, MAXSIZE = 100, FILEGROWTH = 20);
GO

-- به دیتابیس Data File اضافه کردن یک
ALTER DATABASE Test01
	ADD FILE (NAME = naDB24, FILENAME = 'D:\TmpDB\Test01Data6.mdf', SIZE = 10MB, MAXSIZE = 200, FILEGROWTH = 20MB)
GO

-- به دیتابیس LOG File اضافه کردن یک
ALTER DATABASE Test01
	ADD LOG FILE (NAME = naL3, FILENAME = 'E:\TmpDB\Test01Log3.ldf', SIZE = 2MB, MAXSIZE = 30MB, FILEGROWTH = 15MB) 
GO



