SELECT 
    Emp.BusinessEntityID AS EmployeeID,
    Emp.FullName AS EmployeeName,
    Mgr.BusinessEntityID AS ManagerID,
    Mgr.FullName AS ManagerName
FROM HumanResources.EmployeeDemo AS Emp
LEFT JOIN HumanResources.EmployeeDemo AS Mgr
    ON Emp.ManagerID = Mgr.EmployeeID;

SELECT * FROM HumanResources.EmployeeDemo;

SELECT
	Emp.BusinessEntityID AS EmployeeID,
	Mgr.BusinessEntityID AS ManagerID
FROM HumanResources.EmployeeDemo AS Emp
LEFT JOIN HumanResources.EmployeeDemo AS Mgr
	ON Emp.ManagerID = Mgr.EmployeeID;