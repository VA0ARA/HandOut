--------------------------------------------------------------------
/*
SQL Server 2019دوره آموزشی کوئری‌نویسی در 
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
CHECK CONSTRAINT
(Column Level) در سطح فیلد
*/

USE Test01;
GO

-- بررسی جهت وجود جدول و حذف آن 
DROP TABLE IF EXISTS Employees;
GO

-- Employees ایجاد جدول
CREATE TABLE Employees
(
	ID INT CONSTRAINT myConst10 CHECK (ID >= 100),
	Country NVARCHAR(100) CONSTRAINT myConst20 CHECK (Country IN (N'ایتالیا',N'ایران',N'آمریکا')),
	Barcode VARCHAR(100) CHECK (Barcode LIKE ('[0-9][a-h]/%'))
);
GO

-- Employees های جدولCONSTRAINT مشاهده
sp_helpconstraint 'Employees';
GO

-- Employees درج رکورد در جدول
INSERT INTO Employees
	VALUES	(100,N'آمریکا','0a/'),(101,N'ایران','1e/ir'),(102,N'ایتالیا','8h/10');
GO

-- Employees مشاهده رکوردهای جدول
SELECT * FROM Employees;
GO

-- Employees درج رکورد غیر‌مجاز در جدول
INSERT INTO Employees
	VALUES	(99,N'ایتالیا','aa/a55');
GO

-- Employees درج رکورد غیر‌مجاز در جدول
INSERT INTO Employees
	VALUES	(101,N'لهستان','9e/');
GO

-- Employees درج رکورد غیر‌مجاز در جدول
INSERT INTO Employees
	VALUES	(101,N'آمریکا','9/aaaa');
GO
--------------------------------------------------------------------

/*
پس از اضافه کردن فیلد به جدول  CHECK CONSTRAINT پیاده‌سازی
*/

ALTER TABLE Employees
	ADD Col1 INT DEFAULT -1 WITH VALUES;
GO

-- Employees مشاهده رکوردهای جدول
SELECT * FROM Employees;
GO

ALTER TABLE Employees
	WITH NOCHECK
		ADD CHECK (Col1 > 1000);
GO

-- Employees درج رکورد غیر‌مجاز در جدول
INSERT INTO Employees
	VALUES	(101,N'آمریکا','9h/aaaa',999);
GO

-- Employees مشاهده رکوردهای جدول
SELECT * FROM Employees;	
GO
--Optional--------------------------------------------------------------------

/*
CHECK CONSTRAINT
(Table Level) در سطح جدول
*/

-- بررسی جهت وجود جدول و حذف آن
DROP TABLE IF EXISTS TestTbl;
GO

-- TestTbl ایجاد جدول
CREATE TABLE TestTbl
(
	Col1 INT,
	Col2 INT,
	CHECK (Col1 >= Col2)
);
GO

-- TestTbl درج رکورد در جدول
INSERT INTO TestTbl
	VALUES(100,60);
GO

-- TestTbl مشاهده رکوردهای جدول
SELECT * FROM TestTbl;	
GO

-- TestTbl درج رکورد غیر‌مجاز در جدول
INSERT INTO TestTbl
	VALUES(80,90);
GO