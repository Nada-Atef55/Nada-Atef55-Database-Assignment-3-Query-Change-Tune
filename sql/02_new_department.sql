
-- Task 2.1
INSERT INTO [academic].[Departments] (Name, Code)
VALUES (N'Data Science & Artificial Intelligence', 'DSAI')


-- Task 2.2
INSERT INTO [academic].[Courses] (DepartmentId, Code, Title, CreditHours, PassingScore)
VALUES (1056, 'DSAI-101', N'Introduction to Data Analysis', 3, 60)


-- Task 2.3
INSERT INTO [delivery].[AcademicTerms] (AcademicYear, TermCode, Name, StartDate, EndDate,
										RegistrationStartDate, RegistrationEndDate)
VALUES(2027, 'SUMMER', N'Summer 2027', '2027-06-15', '2027-08-31', '2027-05-01', '2027-06-10')


-- Task 2.4
INSERT INTO [communication].[Announcements] (Title,Body, CreatedByUserId)
VALUES (N'New Registration !!', N'We would like to inform you that Summer 2027 registration opens on 1 May', 1)


-- Task 2.5
INSERT INTO [identity].[Roles] (Code, Name)
VALUES ('TEACHING_ASSISTANT', N'Teaching Assistant')


