-- DISTINCT with no index
SELECT DISTINCT
	FinalGrade 
FROM delivery.Enrollments 

-- DISTINCT with unique column
SELECT DISTINCT
	Id 
FROM delivery.Enrollments
