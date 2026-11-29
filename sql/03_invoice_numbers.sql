
-- Task 3.1
CREATE SEQUENCE finance.InvoiceNo
	AS INT START WITH 1 INCREMENT BY 1

ALTER TABLE [finance].[Invoices]
ADD CONSTRAINT DF_Invoice_InvoiceNumber
DEFAULT CONCAT('LAB-INV-', YEAR(GETDATE()), '-', 
				RIGHT(REPLICATE('0', 6) + CAST(NEXT VALUE FOR finance.InvoiceNo AS VARCHAR(10)), 6)) 
		FOR InvoiceNumber



-- Task 3.2
INSERT INTO [finance].[Invoices] (StudentId, TermId, CurrencyCode, DueAtUtc, TotalAmount)
VALUES (1, 5, 'EGP', '2026-12-26 00:00:00', 4500)



-- Task 3.3
SELECT NEXT VALUE FOR finance.InvoiceNo  -- 2
-- the generated number from a sequence cann't be returned even if the transaction is cancelled
-- so the next generated value is 3

