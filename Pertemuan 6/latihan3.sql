UPDATE Production.Product SET ListPrice = ListPrice * 1.1 WHERE
ProductID = 707;
PRINT 'Jumlah baris yang berubah: ' + CAST(@@ROWCOUNT AS VARCHAR);