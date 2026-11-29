-- Task 12.1

DECLARE @Temp TABLE
(
	RowId NVARCHAR(200),
	OldValue NVARCHAR(200),
	NewValue NVARCHAR(200)
)

UPDATE [academic].[Courses]
SET PassingScore = 65.00 
OUTPUT Inserted.Id, Deleted.PassingScore, Inserted.PassingScore
INTO @Temp 
WHERE DepartmentId = 3;

INSERT INTO [operations].[AuditLogs]
	(ActorUserId, ActionCode, EntitySchema, EntityName, EntityKey, OldValuesJson, NewValuesJson)
SELECT 1, 'UPDATED', 'academic', 'Courses', RowId, CONCAT('{"PassingScore":',OldValue,'}'), CONCAT('{"PassingScore":',NewValue,'}')
FROM @Temp


SELECT 
	EntityKey AS CourseId,
	OldValuesJson,
	NewValuesJson,
	OccurredAtUtc,
	ActorUserId
FROM [operations].[AuditLogs]
WHERE OldValuesJson Like '__PassingScore%'



-- Task 12.2
DECLARE @AnnouncementsArchive TABLE
(
	SectionId INT,
	Title NVARCHAR(200),
	Body NVARCHAR(200),
	PublishedAt DATETIME2(0)
)

DELETE FROM [communication].[Announcements]
OUTPUT Deleted.SectionId, Deleted.Title, Deleted.Body, Deleted.PublishedAtUtc
INTO @AnnouncementsArchive
WHERE ExpiresAtUtc < DATEADD(MONTH, -6, SYSDATETIME())



