SELECT Name,
       ListPrice,
       NTILE(4) OVER (
           ORDER BY ListPrice
       ) AS PriceQuartile
FROM Product
WHERE ListPrice > 0
ORDER BY ListPrice;