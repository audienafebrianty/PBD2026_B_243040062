SELECT ProductID,
       LocationID,
       SUM(Quantity) AS TotalStok
FROM ProductInventory
GROUP BY CUBE(ProductID, LocationID);