SELECT
	d.Name AS DepartementName,
	s.Name AS ShiftName
FROM HumanResources.Department AS d
CROSS JOIN HumanResources.Shift AS s;