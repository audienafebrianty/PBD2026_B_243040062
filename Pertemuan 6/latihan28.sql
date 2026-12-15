DECLARE @InputTotal MONEY = -50;
BEGIN TRY
 IF @InputTotal < 0
 THROW 50001, 'Total tidak boleh negatif', 1;
 -- Lanjut proses insert
END TRY
BEGIN CATCH
 PRINT ERROR_MESSAGE();
END CATCH