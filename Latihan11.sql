SELECT p.Name,
       tags.value AS ColorTag
FROM Production.Product AS p
CROSS APPLY STRING_SPLIT(p.Color, ',') AS tags
WHERE p.Color IS NOT NULL;