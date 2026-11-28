-- Task 5.1
SELECT Code AS [Course Code], 
		Title AS [Course Title], 
		CreditHours AS [Course Credit Hours]
FROM [academic].[Courses]
ORDER BY CreditHours DESC, Title ASC


-- Task 5.2
SELECT TOP(5) *
FROM [identity].[StudentProfiles]
ORDER BY NEWID()


-- Task 5.3
SELECT FirstName, LastName, Email 
FROM [identity].[Users]
WHERE Email LIKE ' %' OR Email LIKE '% '


-- Task 5.4
SELECT Email
FROM [identity].[Users]
WHERE Email != LOWER(Email)


-- Task 5.5 
SELECT Email
FROM [identity].[Users]
WHERE Email NOT LIKE '_%@_%[.]%'


-- Task 5.6
SELECT DISTINCT SUBSTRING(Email, CHARINDEX('@', Email) + 1, LEN(Email)) AS [Email Provider]
FROM [identity].[Users]
ORDER BY [Email Provider]


-- Task 5.7
SELECT FirstName, LastName, LastLoginAtUtc
FROM [identity].[Users]
ORDER BY LastLoginAtUtc DESC


-- Task 5.8
SELECT PaidAtUtc
FROM [finance].[Payments]
WHERE PaidAtUtc >= '2026-10-01' AND PaidAtUtc < '2026-11-01'


-- Task 5.9        
SELECT 
	PaidAtUtc,
	PaidAtUtc AT TIME ZONE 'UTC'
              AT TIME ZONE 'Egypt Standard Time'
			  AS PaidAtCairoTime
FROM [finance].[Payments]
WHERE CAST
		(
			  PaidAtUtc AT TIME ZONE 'UTC'
              AT TIME ZONE 'Egypt Standard Time'
			  AS TIME
		)
		>= '00:00:00'
		AND
		CAST
		(
			  PaidAtUtc AT TIME ZONE 'UTC'
              AT TIME ZONE 'Egypt Standard Time'
			  AS TIME
		)
		<= '05:00:00'

-- Task 5.10
SELECT *
FROM [attendance].[AttendanceSessions]
WHERE DATENAME(WEEKDAY, SessionDate) = 'Friday'


-- Task 5.11

SELECT FirstName, LastName, PhoneNumber
FROM [identity].[Users]
WHERE PhoneNumber LIKE '01[0125][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]'
						OR  PhoneNumber LIKE '+201[0125][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]'


-- Task 5.12
SELECT FirstName, LastName, 
		CONCAT(SUBSTRING(PhoneNumber, 1, 3), '******', SUBSTRING(PhoneNumber, LEN(PhoneNumber)-1, 2)) AS [Phone Number]
FROM [identity].[Users]


-- Task 5.13
SELECT SUBSTRING (InvoiceNumber, LEN(InvoiceNumber) - CHARINDEX('-', REVERSE(InvoiceNumber)) + 2, 
			LEN(InvoiceNumber)) AS [Running Invoice Number]
FROM [finance].[Invoices]


-- Task 5.14
SELECT 
	CASE
		WHEN EstimatedMinutes IS NULL THEN 'Not Set'
		ELSE CONCAT(EstimatedMinutes/60,' h ', EstimatedMinutes%60, ' min')
	END AS [Lesson's Length]
FROM [content].[Lessons]


-- Task 5.15
SELECT Body
FROM [communication].[Announcements]
WHERE Body LIKE '%[0-9][0-9][%]%'


-- Task 5.16
SELECT TOP (5) WITH TIES TotalAmount
FROM [finance].[Invoices]
ORDER BY TotalAmount DESC


-- Task 5.17
SELECT TOP 10 PERCENT Amount
FROM [finance].[Payments]
ORDER BY Amount DESC


-- Task 5.18
SELECT SectionCode, Location
FROM [delivery].[Sections]
WHERE Location NOT LIKE'%Hall A%'


-- Task 5.19
SELECT 
	InvoiceNumber,
	PaidAmount,
	TotalAmount,
	CASE 
		WHEN PaidAmount = 0.00 THEN 'not paid'
		ELSE 'partially paid' 
	END AS [Payment Status],
	CAST(PaidAmount/TotalAmount*100 AS DECIMAL(5, 1))  AS [Percentage Paid],
	CASE 
		WHEN DueAtUtc > SYSDATETIME() THEN 'overdue'
		ELSE 'not overdue' 
	END AS [Overdue Status]
FROM [finance].[Invoices]
WHERE PaidAmount < TotalAmount
ORDER BY TotalAmount - PaidAmount


-- Task 5.20
SELECT
	FirstName,
	LastName,
	CreatedAtUtc
FROM [identity].[Users]
ORDER BY CreatedAtUtc DESC
OFFSET (3-1)*20 ROWS    -- (page number -1) * page size
FETCH NEXT 20 ROWS ONLY



-- Task 5.21
SELECT TOP (50)
	Id,
	FirstName,
	LastName,
	Email
FROM [identity].[Users]
WHERE Id > 50
ORDER BY Id 


-- Task 5.22
-- it is not correct, he had to sort descending then take top 10
SELECT TOP (10)
	InvoiceId,
	Amount,
	PaidAtUtc
FROM [finance].[Payments]
ORDER BY PaidAtUtc DESC


-- Task 5.23
SELECT DISTINCT TOP (10)
	UPPER(TRIM(Title)) AS Title,
	LEN(Title) AS [Title Length],
	CASE
		WHEN EstimatedMinutes IS NULL THEN 'not set'
		WHEN EstimatedMinutes > 45 THEN 'long'
		WHEN EstimatedMinutes > 15 THEN 'standard'
		ELSE 'quick'
	END AS Duration
FROM [content].[Lessons]
WHERE LEN(Title) > 40
ORDER BY [Title Length] DESC


-- Task 5.24
SELECT TOP (12)
	FORMAT(DueAtUtc, 'yyyy-MM') AS [Due Month],
	CurrencyCode,
	CASE 
		WHEN PaidAmount = 0.00 THEN 'not paid'
		ELSE 'partially paid' 
	END AS [Payment Status]
FROM [finance].[Invoices]
WHERE PaidAmount < TotalAmount
ORDER BY [Due Month] DESC
