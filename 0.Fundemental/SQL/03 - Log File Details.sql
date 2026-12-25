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

USE Test01;
GO

--Log File مشاهده محتوای
DBCC LOG('Test01');
GO

-- Recovery Model: Simple در حالت Log File بررسی رفتار
ALTER DATABASE Test01 SET RECOVERY SIMPLE;
GO

-- ها از حافظه به دیسکDirty Page انتقال 
CHECKPOINT;

--Log File مشاهده محتوای
DBCC LOG('Test01');
GO

-- بررسی جهت وجود جدول و حذف آن 
DROP TABLE IF EXISTS MyTbl;
GO

-- ایجاد جدول
CREATE TABLE MyTbl
(
	Family NVARCHAR(100)
);
GO

--Log File مشاهده محتوای
DBCC LOG('Test01');
GO

CHECKPOINT;
GO

--Log File مشاهده محتوای
DBCC LOG('Test01');
GO

-- MyTbl درج رکورد در جدول
INSERT INTO MyTbl 
	VALUES (N'داوری');
GO

--Log File مشاهده محتوای
DBCC LOG('Test01');
GO