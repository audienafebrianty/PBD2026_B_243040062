SELECT Gender,
       [M] AS Married,
       [S] AS Single
FROM (
    SELECT Gender,
           MaritalStatus,
           BusinessEntityID
    FROM HumanResources.Employee
) AS Source
PIVOT (
    COUNT(BusinessEntityID)
    FOR MaritalStatus IN ([M], [S])
) AS Pvt;