-- Task 11.1
UPDATE [academic].[Courses]
SET PassingScore = 65.00
WHERE Code = 'DSAI' 


-- Task 11.2
UPDATE [delivery].[Enrollments]
SET FinalGrade =
				CASE 
					WHEN FinalScore >= 90 THEN 'A'
					WHEN FinalScore >= 80 THEN 'B'
					WHEN FinalScore >= 70 THEN 'C'
					WHEN FinalScore >= 60 THEN 'D'
					ELSE 'F'
				END
WHERE FinalScore IS NOT NULL


-- Task 11.3
DELETE FROM [identity].[Roles]
WHERE Code = 'TEACHING_ASSISTANT'


-- Task 11.4
SELECT TOP (3) *
INTO #StagingTable
FROM [finance].[Payments]

TRUNCATE TABLE #StagingTable


-- Task 11.5
DROP TABLE #StagingTable