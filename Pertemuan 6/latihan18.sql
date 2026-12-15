DECLARE @ShowPrice BIT = 0; -- Ubah ke 1 untuk melihat harga
IF @ShowPrice = 1
 SELECT Name, ListPrice FROM Production.Product;
ELSE
 SELECT Name, 'Hidden' as ListPrice FROM Production.Product;