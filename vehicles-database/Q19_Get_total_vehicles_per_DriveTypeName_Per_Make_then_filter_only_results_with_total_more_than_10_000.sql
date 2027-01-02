-- Problem 19: Get total vehicles per DriveTypeName Per Make then filter only results with total > 10,000

SELECT Makes.Make , DriveTypes.DriveTypeName , COUNT(*) AS [TOTAL VEHICLES] FROM Makes
JOIN VehicleDetails ON VehicleDetails.MakeID = Makes.MakeID
JOIN DriveTypes ON DriveTypes.DriveTypeID = VehicleDetails.DriveTypeID
GROUP BY Makes.Make , DriveTypes.DriveTypeName
HAVING COUNT(*) > 10000
Order By Make ASC, [TOTAL VEHICLES] Desc;
