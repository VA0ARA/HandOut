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

USE NikamoozDB;
GO

/*
Scalar-Value FUNCTION

CREATE FUNCTION FUNCTION_Name
	({@Parameter [AS] type[=default]}[,...n])
	RETURNS Type
AS
BEGIN
	Function_Body
	RETURN Expression
END
*/

DROP FUNCTION IF EXISTS dbo.Abbreviation;
GO

-- تعریف تابع
CREATE FUNCTION dbo.Abbreviation (@FirstName NVARCHAR(50),@LastName NVARCHAR(100))
RETURNS NCHAR(3)
AS
BEGIN
	DECLARE @Output NCHAR(3)
	SET @Output = LEFT(@FirstName,1) + '.' + LEFT(@LastName,1)
	RETURN @Output
END
GO

-- استفاده از تابع در حالت عادی
SELECT dbo.Abbreviation(N'سعید',N'پاشایی');
GO

/*
استفاده از تابع برای بازیابی رکوردهای جداول

ترکیب نام و نام‌خانوادگی کارمندان
*/
SELECT
	EmployeeID, FirstName, LastName,
	dbo.Abbreviation(FirstName,LastName)
FROM dbo.Employees;
GO
--------------------------------------------------------------------

/*
تمرین کلاسی
.تابعی بنویسید که سن کارمندان را نمایش دهد

EmployeeID    Age
----------   -----
   1          61
   2          57
   3          46
   4          72
   5          54
   6          46
   7          49
   8          51
   9          43

(9 rows affected)

*/

DROP FUNCTION IF EXISTS dbo.GetAge;
GO

CREATE FUNCTION dbo.GetAge (@BirthDate DATE)
RETURNS TINYINT
AS
BEGIN
	--DECLARE @Age TINYINT
	--SET @Age = DATEDIFF(YEAR,@BirthDate,GETDATE())
	--RETURN @Age
	RETURN DATEDIFF(YEAR,@BirthDate,GETDATE())
END
GO

SELECT
	EmployeeID, FirstName, LastName,
	dbo.GetAge(Birthdate) AS Age
FROM dbo.Employees;
GO