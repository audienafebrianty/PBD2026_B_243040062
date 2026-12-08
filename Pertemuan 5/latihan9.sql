SELECT Name
FROM Product
WHERE Color = 'Blue'

UNION

SELECT Name
FROM Product
WHERE Color = 'Yellow'

ORDER BY Name;