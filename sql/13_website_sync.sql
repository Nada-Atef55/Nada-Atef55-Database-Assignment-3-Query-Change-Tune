
SELECT *
INTO #CourseCatalogue     -- target
FROM [academic].[Courses]

MERGE #CourseCatalogue AS t
USING [academic].[Courses] AS s
	ON t.Id = s.Id
WHEN MATCHED AND
	(
		t.Code != s.Code 
		OR t.Title != s.Title
		OR t.CreditHours != s.CreditHours
		OR t.IsActive != s.IsActive
	)
	THEN UPDATE SET 
					t.Code = s.Code,
					t.Title = s.Title,
					t.CreditHours = s.CreditHours,
					t.IsActive = s.IsActive; 


UPDATE [academic].[Courses]
SET Title = 'Operating Systems New'
WHERE Code = 'CS107'

UPDATE [academic].[Courses]
SET IsActive = 0
WHERE Code = 'CS107'

SELECT *
FROM #CourseCatalogue
