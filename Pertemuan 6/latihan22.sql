DECLARE @n INT = 0;
WHILE @n < 10
BEGIN
 SET @n = @n + 1;
 IF @n % 2 = 0 CONTINUE; -- Skip genap
 PRINT @n;
END
