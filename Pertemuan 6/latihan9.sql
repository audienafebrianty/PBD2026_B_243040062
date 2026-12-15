SELECT Name, REPLACE(REPLACE(Name, 'a', '*'), 'i', '*') AS MaskedName
FROM Production.Product;