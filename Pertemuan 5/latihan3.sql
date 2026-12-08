SELECT p1.Name, p1.ListPrice, p1.ProductCategoryID
FROM Product p1
WHERE p1.ListPrice = (
    SELECT MAX(p2.ListPrice)
    FROM Product p2
    WHERE p2.ProductCategoryID = p1.ProductCategoryID
);