SELECT SalesOrderID,
       OrderDate,
       ROW_NUMBER() OVER (
           ORDER BY OrderDate DESC, SalesOrderID DESC
       ) AS Urutan
FROM SalesOrder;