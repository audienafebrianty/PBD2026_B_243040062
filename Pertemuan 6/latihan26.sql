BEGIN TRANSACTION
 UPDATE Production.Product SET ListPrice = ListPrice + 10 WHERE
ProductID = 707;
COMMIT TRANSACTION;
PRINT 'Update Berhasil';