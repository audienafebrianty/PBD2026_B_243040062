DECLARE @c INT = 1;
WHILE @c <= 10
BEGIN
 IF @c = 7 BREAK;
 PRINT @c;
 SET @c = @c + 1;
END