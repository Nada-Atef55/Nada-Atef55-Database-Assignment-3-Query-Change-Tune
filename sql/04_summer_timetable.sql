
-- Task 4
INSERT INTO [delivery].[Sections] (CourseId, TermId, SectionCode, Capacity, Location)
SELECT CourseId, 13, SectionCode, Capacity, Location -- 13 is the TermId of the new term
FROM [delivery].[Sections]
WHERE TermId = 12  -- 12 is the most recent term that i have to copy sections from

SELECT * 
FROM [delivery].[Sections]
WHERE TermId = 13


