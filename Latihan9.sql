SELECT ps.Name AS Subcategory,
       tp.Name AS ProductName,
       tp.ListPrice
FROM Production.ProductSubcategory AS ps
OUTER APPLY (
    SELECT TOP (3) p.Name, p.ListPrice
    FROM Production.Product AS p
    WHERE p.ProductSubcategoryID = ps.ProductSubcategoryID
    ORDER BY p.ListPrice DESC
) AS tp;