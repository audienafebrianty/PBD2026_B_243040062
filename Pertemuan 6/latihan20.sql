DECLARE @LogTable TABLE (LogID INT, Msg VARCHAR(100));
DECLARE @i INT = 1;
WHILE @i <= 5
BEGIN
 INSERT INTO @LogTable VALUES (@i, 'Log Entry ' + CAST(@i AS
VARCHAR));
 SET @i = @i + 1;
END
SELECT * FROM @LogTable;