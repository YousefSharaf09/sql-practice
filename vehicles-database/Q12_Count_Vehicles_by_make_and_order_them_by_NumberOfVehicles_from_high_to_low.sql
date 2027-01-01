-- Problem 12: Count Vehicles by make and order them by NumberOfVehicles from high to low.

SELECT Makes.Make,COUNT(*) AS[Number Of Vehicles] FROM VehicleDetails
JOIN Makes ON VehicleDetails.MakeID = Makes.MakeID
GROUP BY Makes.Make
ORDER BY COUNT(*) DESC

-------------------------------------------------------------
SELECT * FROM(
	SELECT Makes.Make,COUNT(*) AS[Number Of Vehicles] FROM VehicleDetails
	JOIN Makes ON VehicleDetails.MakeID = Makes.MakeID
	GROUP BY Makes.Make
)R1
ORDER BY R1.[Number Of Vehicles] DESC