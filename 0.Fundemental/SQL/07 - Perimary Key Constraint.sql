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
PRIMARY KEY  CONSTRAINT
(Column Level) در سطح فیلد
*/

USE Test01;
GO

-- بررسی جهت وجود جدول و حذف آن
DROP TABLE IF EXISTS Students;
GO

-- PK in Column Level
CREATE TABLE Students
(
	Code INT CONSTRAINT myConst1 PRIMARY KEY,
	FirstName NVARCHAR(100), 
	LastName NVARCHAR(100), 
	Age INT
);
GO

-- Students های جدولCONSTRAINT مشاهده
sp_helpconstraint 'Students';
GO

-- Students درج رکورد در جدول
INSERT INTO Students
	VALUES	(1000,N'سمیرا', N'محمودی', 15),
			(1001,N'ترانه', N'جاوید', 14);
GO

-- Students مشاهده رکوردهای جدول
SELECT * FROM students;
GO

-- Students درج رکورد با کلید تکراری در جدول
INSERT INTO students
	VALUES	(1000,N'شبنم',N'پرتوی',12);
GO

-- Students در جدول NULL درج رکورد با کلید
INSERT INTO students
	VALUES	(NULL,N'شبنم',N'پرتوی',12);
GO

--------------------------------------------------------------------
/*
PRIMARY KEY CONSTRAINT
(Table Level) در سطح جدول
*/

-- بررسی جهت وجود جدول و حذف آن
DROP TABLE IF EXISTS Students;
GO

-- PK in Table Level
CREATE TABLE Students
(
	Code INT IDENTITY,
	FirstName NVARCHAR(100), 
	LastName NVARCHAR(100), 
	Age INT,
	CONSTRAINT myConst1 PRIMARY KEY(FirstName,LastName)
);
GO

-- Students درج رکورد در جدول
INSERT INTO Students
	VALUES	(N'سمیرا', N'محمودی', 15),
			(N'ترانه', N'جاوید', 14);
GO

-- Students مشاهده رکوردهای جدول
SELECT * FROM Students;	
GO

-- Students درج رکورد با کلید تکراری در جدول
INSERT INTO Students
	VALUES	(N'سمیرا',N'محمودی',12);
GO

-- Students در جدول NULL درج رکورد با کلید
INSERT INTO Students
	VALUES	(NULL,N'پرتوی',12);
GO

-- Students در جدول NULL درج رکورد با کلید
INSERT INTO Students
	VALUES	(NULL,NULL,12);
GO

INSERT INTO Students
	VALUES	(N'سمیرا',N'احمدی',12);
GO

SELECT * FROM Students;	
GO