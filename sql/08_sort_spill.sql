-- spills to tempdp
SELECT 
	StudentId,
	FinalScore 
FROM delivery.Enrollments 
ORDER BY FinalScore; 

-- fix spill
CREATE NONCLUSTERED INDEX IX_Enrollments_FinalScore
ON delivery.Enrollments(FinalScore)
INCLUDE (StudentId);

DROP INDEX IX_Enrollments_FinalScore
ON delivery.Enrollments;