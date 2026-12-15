DECLARE @Counter INT = 1;
WHILE @Counter <= 5
BEGIN
 PRINT 'Nomor: ' + CAST(@Counter AS VARCHAR);
 SET @Counter = @Counter + 1;
END
