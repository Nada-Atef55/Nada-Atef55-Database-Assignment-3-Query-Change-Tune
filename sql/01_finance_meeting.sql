
-- Task 1.1
SELECT
	StudentId, TotalAmount, PaidAmount,
	TotalAmount - PaidAmount AS [Amount Left],
	GREATEST(DATEDIFF_BIG(DAY, DueAtUtc, SYSDATETIME()), 0) AS [Days Late]
FROM [finance].[Invoices]


-- Task 1.2
SELECT 
	Id AS InvoiceId,
	CASE
		WHEN DATEDIFF(MONTH, DueAtUtc, SYSDATETIME()) > 2
			 OR (TotalAmount - PaidAmount) > 10000 
			 THEN 'urgent'
		WHEN DATEDIFF(MONTH, DueAtUtc, SYSDATETIME()) > 1 THEN 'medium'
		ELSE 'low'
	END AS [Priority]
FROM [finance].[Invoices]


-- Task 1.3
SELECT 
	Id AS InvoiceId,
	TotalAmount - PaidAmount AS [Amount Left],
	CASE
		WHEN DATEDIFF(MONTH, DueAtUtc, SYSDATETIME()) > 2
			 OR (TotalAmount - PaidAmount) > 10000 
			 THEN 'urgent'
		WHEN DATEDIFF(MONTH, DueAtUtc, SYSDATETIME()) > 1 THEN 'medium'
		ELSE 'low'
	END AS [Priority]
FROM [finance].[Invoices]
ORDER BY [Priority] DESC, [Amount Left] DESC

