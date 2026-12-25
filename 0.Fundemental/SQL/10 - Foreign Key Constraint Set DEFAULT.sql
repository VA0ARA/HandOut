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
FORIEGN KEY CONSTRAINT
SET DEFAULT SET NULL
*/

USE Test01;
GO

-- بررسی جهت وجود جدول و حذف آن
DROP TABLE IF EXISTS Employees,Job_Type;
GO

-- (Parent) ایجاد جدول پدر
CREATE TABLE Job_Type
(
	Code INT IDENTITY,
	Title NVARCHAR(50) PRIMARY KEY
);
GO

-- Job_Type  درج رکورد در جدول
INSERT Job_Type
	VALUES	(N'مدیر'),(N'معاون'),(N'سرپرست'),
			(N'کارشناس'),(N'نامشخص');
GO

SELECT * FROM Job_Type;
GO

-- بررسی جهت وجود جدول و حذف آن
DROP TABLE IF EXISTS Employees;
GO

-- (Child) ایجاد جدول فرزند
CREATE TABLE Employees
(
	ID INT IDENTITY (0,100) PRIMARY KEY,
	Family NVARCHAR(100),
	JobTitle NVARCHAR(50) REFERENCES Job_Type(Title) ON DELETE SET DEFAULT DEFAULT N'نامشخص'
);
GO

-- Employees درج رکورد در جدول
INSERT Employees
	VALUES	(N'باقری',N'مدیر'),
			(N'سعادت',N'معاون'),
			(N'صدر',N'سرپرست'),
			(N'کریمی',N'سرپرست'),
			(N'صادقی',N'کارشناس'),
			(N'پویا',N'کارشناس');
GO

-- Employees های جدول CONSTRAINT مشاهده
EXEC sp_HelpConstraint 'Employees';
GO

-- مشاهده رکوردهای جداول پدر و فرزند
SELECT * FROM Job_Type;
SELECT * FROM Employees;
GO

-- (Parent) حذف رکورد از جدول
DELETE FROM Job_Type 
	WHERE Code = 3;
GO

-- مشاهده رکوردهای جداول پدر و فرزند
SELECT * FROM Job_Type;
SELECT * FROM Employees;
GO