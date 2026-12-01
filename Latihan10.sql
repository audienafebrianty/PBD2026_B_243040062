SELECT soh.SalesOrderID,
       calc.DaysDiff,
       calc.Status
FROM Sales.SalesOrderHeader AS soh
CROSS APPLY (
    VALUES (
        DATEDIFF(DAY, soh.OrderDate, soh.ShipDate),
        CASE
            WHEN DATEDIFF(DAY, soh.OrderDate, soh.ShipDate) > 7 THEN 'Late'
            ELSE 'OnTime'
        END
    )
) AS calc(DaysDiff, Status);