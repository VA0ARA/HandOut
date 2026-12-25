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

-- Data File بررسی جزئیات

-- بررسی جهت وجود دیتابیس و حذف آن 
DROP DATABASE IF EXISTS Test01;
GO

-- ایجاد دیتابیس
CREATE DATABASE Test01;
GO 

USE Test01;
GO

-- Test01 مشاهده مشخصات دیتابیس
SELECT * FROM sys.sysfiles;
GO

EXEC SP_HELPFILE;
GO

-- SQL 2016 بررسی جهت وجود جدول و حذف آن قبل از
IF OBJECT_ID('Students')>0
	DROP TABLE Students;
GO

-- به‌بعد SQL 2016 بررسی جهت وجود جدول و حذف آن از
DROP TABLE IF EXISTS Students;
GO

-- Students ایجاد جدول
CREATE TABLE Students
(
	FirstName NVARCHAR(100), 
	LastName NVARCHAR(100), 
	Age INT
);
GO

-- Students درج رکورد در جدول
INSERT INTO Students 
	VALUES (N'علی', N'تقوی', 21),(N'سهیلا', N'کاشفی', 22);
GO

-- Students مشاهده رکوردهای جدول
SELECT * FROM Students;
GO

/*Data File مشاهده جزئیات هر 
PageFID : Data FileID
PagePID : Page ID
*/
-- Students های تخصیص داده‌شده به جدولpage مشاهده
-- DBCC: Database Console Command
DBCC IND ('Test01', 'Students', 1);
GO 

-- students مشاهده محتوای جدول
DBCC TRACEON (3604) 
DBCC PAGE ('Test01',1 ,??? ,3);
GO