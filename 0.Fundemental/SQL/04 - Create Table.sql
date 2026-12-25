--------------------------------------------------------------------
/*
SQL Server 2019 دوره آموزشی کوئری‌نویسی در 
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

USE Test01;
GO

-- بررسی جهت وجود جدول و حذف آن 
DROP TABLE IF EXISTS UserTable;
GO

-- UserTable ایجاد جدول
CREATE TABLE UserTable
(
	Code INT NOT NULL,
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
	VALUES	(1, N'صابری'),(2, N'شمس');
GO

-- UserTable مشاهده رکوردهای جدول
SELECT * FROM UserTable;
GO
-----------------------------------------------------------------------------------------------------

/*
ALTER TABLE
*/

-- بررسی جهت وجود جدول و حذف آن 
DROP TABLE IF EXISTS Users;
GO

-- Users ایجاد جدول
CREATE TABLE Users
(
	Family VARCHAR(10)
);
GO

SELECT * FROM Users;
GO

-- Users تغییرات بر روی ساختار جدول
ALTER TABLE Users
	ALTER COLUMN Family NVARCHAR(10);
GO

-- Users درج رکورد در جدول
INSERT INTO Users (Family)
	VALUES	(N'سلامت'), (N'مجیدی'), (N'قبادی');
GO

-- Users مشاهده رکوردهای جدول
SELECT * FROM Users;
GO

-- Users درج رکورد در جدول
INSERT INTO Users (Family)
	VALUES	(N'حسین زاده گان');
GO

-- Users مشاهده رکوردهای جدول
SELECT * FROM Users;
GO
-----------------------------------------------------------------------------------------------------

/*
IDENTITY Property
*/

-- بررسی جهت وجود جدول و حذف آن 
DROP TABLE IF EXISTS IdentityUsers;
GO

-- IdentityUsers ایجاد جدول
CREATE TABLE IdentityUsers
(
	ID INT IDENTITY(1,1), -- SEED, INCREMENT 
	Family NVARCHAR(50)
);
GO

-- IdentityUsers درج رکورد در جدول
INSERT INTO IdentityUsers (Family)
	VALUES	(N'راد'), (N'طلایی'), (N'اخوان'),
			(N'سرافراز'),(N'سعیدی'), (N'پرتوی');
GO

-- IdentityUsers مشاهده رکوردهای جدول
SELECT * FROM IdentityUsers;
GO

-- IdentityUsers اضافه کردن فیلد به جدول
ALTER TABLE IdentityUsers
	ADD Country NVARCHAR(50) NULL,
		City NVARCHAR(50) NULL ;
GO

-- IdentityUsers مشاهده رکوردهای جدول
SELECT * FROM IdentityUsers;
GO