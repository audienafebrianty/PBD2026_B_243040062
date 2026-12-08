WITH SalesYear AS (
    SELECT YEAR(OrderDate) AS Year,
           TotalDue
    FROM SalesOrder
)
SELECT
    CASE
        WHEN GROUPING(Year) = 1 THEN 'Grand Total'
        ELSE CAST(Year AS VARCHAR(4))
    END AS Year,
    SUM(TotalDue) AS Total
FROM SalesYear
GROUP BY ROLLUP(Year)
ORDER BY GROUPING(Year), Year;