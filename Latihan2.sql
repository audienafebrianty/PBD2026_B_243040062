SELECT
	p.Name AS ProductName,
	pc.Name AS CategoryName
FROM Production.Product AS p
JOIN Production.ProductSubcategory AS ps ON p.ProductSubcategoryID = 
ps.ProductSubcategoryID
JOIN Production.ProductCategory AS pc ON ps.ProductCategoryID = 
pc.ProductCategoryID;