

-- SQL 2016 بررسی جهت وجود دیتابیس و حذف آن قبل از
IF DB_ID('Test01')>0
BEGIN
	DROP DATABASE Test01;
END
GO

-- به‌بعد SQL 2016 بررسی جهت وجود دیتابیس و حذف آن از
DROP DATABASE IF EXISTS Test01; -- DIE دستور
GO
--در یک سشن  باید ارتباط با دیتا بیس مربوطه را قطع کنی
ALTER DATABASE Test01 SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
GO
DROP DATABASE Test01;
GO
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

USE master;
GO

-- بررسی جهت وجود دیتابیس و حذف آن 
DROP DATABASE IF EXISTS Test01;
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

USE Test01;
GO

-- Test01 مشاهده مشخصات دیتابیس
SELECT * FROM sys.sysfiles;
GO

EXEC SP_HELPFILE;
GO

-- به دیتابیس Data File اضافه کردن یک
ALTER DATABASE Test01
	ADD FILE (NAME = naDB24, FILENAME = 'D:\TmpDB\Test01Data6.mdf', SIZE = 10MB, MAXSIZE = 200, FILEGROWTH = 20MB)
GO

-- Test01 مشاهده مشخصات دیتابیس
SELECT * FROM sys.sysfiles
GO

EXEC SP_HELPFILE;
GO

-- به دیتابیس LOG File اضافه کردن یک
ALTER DATABASE Test01
	ADD LOG FILE (NAME = naL3, FILENAME = 'E:\TmpDB\Test01Log3.ldf', SIZE = 2MB, MAXSIZE = 30MB, FILEGROWTH = 15MB) 
GO

-- Test01 مشاهده مشخصات دیتابیس
SELECT * FROM sys.sysfiles
GO

EXEC SP_HELPFILE;
GO