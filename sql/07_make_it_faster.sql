
CREATE INDEX IX_Users_Email ON [identity].Users (Email) INCLUDE (FirstName, LastName);
CREATE INDEX IX_Users_LastName ON [identity].Users (LastName) INCLUDE (FirstName, Email);
CREATE INDEX IX_Users_CreatedAtUtc ON [identity].Users (CreatedAtUtc) INCLUDE (Email);
CREATE INDEX IX_Payments_PaidAtUtc ON finance.Payments (PaidAtUtc) INCLUDE (InvoiceId, Amount);
CREATE INDEX IX_Invoices_Number ON finance.Invoices (InvoiceNumber);

-- Task 7.1
-- before
SELECT Id, Email
FROM [identity].Users
WHERE YEAR(CreatedAtUtc) = 2026
AND MONTH(CreatedAtUtc) = 3;
-- after
SELECT Id, Email
FROM [identity].Users
WHERE CreatedAtUtc >= '2026-03-01'
AND CreatedAtUtc < '2026-04-01';



-- Task 7.2
-- before
SELECT Id, InvoiceId, Amount
FROM finance.Payments
WHERE DATEDIFF(DAY, PaidAtUtc,
SYSUTCDATETIME()) <= 30;
-- after
SELECT Id, InvoiceId, Amount
FROM finance.Payments
WHERE PaidAtUtc >= DATEADD(day, -30, SYSDATETIME());


-- Task 7.3
-- before
SELECT Id, FirstName, LastName
FROM [identity].Users
WHERE LEFT(LastName, 3) = N'Abd';
-- after
SELECT Id, FirstName, LastName
FROM [identity].Users
WHERE LastName LIKE 'Abd%';


-- Task 7.4
-- before
SELECT *
FROM operations.AuditLogs
WHERE Id + 1 = 50001;
-- after
SELECT *
FROM operations.AuditLogs
WHERE Id = 50000;


-- Task 7.5
-- before
SELECT Id, TotalAmount, PaidAmount
FROM finance.Invoices
WHERE InvoiceNumber = N'LAB-INV-2026-000001';
-- after
SELECT Id, TotalAmount, PaidAmount
FROM finance.Invoices
WHERE InvoiceNumber = 'LAB-INV-2026-000001';


-- Task 7.6
-- before
DECLARE @Email NVARCHAR(320) = N'...';
SELECT Id, FirstName, LastName
FROM [identity].Users
WHERE UPPER(Email) = UPPER(@Email);
-- after
DECLARE @Email NVARCHAR(320) = N'...';
SELECT Id, FirstName, LastName
FROM [identity].Users
WHERE Email = LOWER(@Email);


-- Task 7.7
-- before
DECLARE @LastName NVARCHAR(100) = N'Hassan';
SELECT Id, FirstName, LastName, Email
FROM [identity].Users
WHERE (@LastName IS NULL
OR LastName = @LastName);
-- after
DECLARE @LastName NVARCHAR(100) = N'Hassan';
SELECT Id, FirstName, LastName, Email
FROM [identity].Users
WHERE (@LastName IS NOT NULL
AND LastName = @LastName);


-- Task 7.8
-- before
SELECT 
	FirstName, 
	LastName
FROM [identity].Users
WHERE LastName LIKE '%da'
-- after
-- the faster solution => adding a new column that has the reversed LastName with index on it

