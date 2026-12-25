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

/*
ALTER DATABASE Test01 
SET SINGLE_USER 
WITH ROLLBACK IMMEDIATE;
GO
*/

-- در صورت وجود Test01 حذف دیتابیس 
DROP DATABASE IF EXISTS Test01;
GO

-- Test01 ایجاد دیتابیس 
CREATE DATABASE Test01;
GO
--------------------------------------------------------------------

/*
DEFAULT CONSTRAINT
*/
USE Test01;
GO

-- بررسی جهت وجود جدول و حذف آن 
DROP TABLE IF EXISTS Students;
GO

-- ایجاد جدول
CREATE TABLE Students
(
	NationalCode INT CONSTRAINT myConst1 DEFAULT 0,
	Family NVARCHAR(100) NOT NULL,
	Medical_Status NVARCHAR(100) CONSTRAINT myConst2 DEFAULT N'ندارد',	
	Blood_Group NVARCHAR(100) CONSTRAINT myConst3 DEFAULT N'OOOOO'
);
GO

-- Students های جدولCONSTRAINT مشاهده
sp_helpconstraint 'Students';
GO

-- Students درج رکورد در جدول
INSERT INTO Students (Family)
	VALUES (N'احمدی'),(N'راد'),(N'سعیدی');
GO

-- Students مشاهده رکوردهای جدول
SELECT * FROM Students;
GO
--------------------------------------------------------------------

/*
در زمان اضافه کردن فیلد جدید به جدول موجود DEFAULT CONSTRAINT پیاده‌سازی 
*/ 

-- WITH VALUES با استفاده از
ALTER TABLE Students
	ADD Code1 INT DEFAULT 100000  WITH VALUES;
GO

-- Students مشاهده رکوردهای جدول
SELECT * FROM Students;
GO

-- WITH VALUES بدون استفاده از
ALTER TABLE students
	ADD Code2 INT DEFAULT 200000;
GO

-- Students مشاهده رکوردهای جدول
SELECT * FROM Students;
GO

-- Students درج رکورد در جدول
INSERT INTO students (Family)
	VALUES (N'حیدری');
GO

-- Students مشاهده رکوردهای جدول
SELECT * FROM Students;
GO

-- Optional --------------------------------------------------------------------
/*
 پس از اضافه کردن فیلد به جدول موجود DEFAULT CONSTRAINT اعمال 
*/	

ALTER TABLE Students
	ADD City NVARCHAR(50);
GO

SELECT * FROM Students;
GO

-- Students درج رکورد در جدول
INSERT INTO Students (Family)
	VALUES (N'شفیعی');
GO

-- Students مشاهده رکوردهای جدول
SELECT * FROM Students;
GO

ALTER TABLE Students
	ADD  DEFAULT N'تهران' FOR  City ;
GO

-- Students درج رکورد در جدول
INSERT INTO Students (family)
	VALUES (N'صابری')
GO

-- students مشاهده رکوردها در جدول
SELECT * FROM Students;
GO
--------------------------------------------------------------------

/*
 CONSTRAINT حذف 
*/
ALTER TABLE Students
	DROP CONSTRAINT myConst1;
GO