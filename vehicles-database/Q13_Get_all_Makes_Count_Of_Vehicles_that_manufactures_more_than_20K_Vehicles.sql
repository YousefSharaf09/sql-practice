--Problem 13: Get all Makes/Count Of Vehicles that manufactures more than 20K Vehicles

SELECT Makes.Make,COUNT(*) AS[Number Of Vehicles] FROM VehicleDetails
JOIN Makes ON VehicleDetails.MakeID = Makes.MakeID
GROUP BY Makes.Make
HAVING COUNT(*) > 20000
ORDER BY [Number Of Vehicles] DESC;


------------------------------------------------------------------
With R1 AS(
SELECT Makes.Make,COUNT(*) AS[Number Of Vehicles] FROM VehicleDetails
JOIN Makes ON VehicleDetails.MakeID = Makes.MakeID
GROUP BY Makes.Make
)
Select * from R1 
where R1.[Number Of Vehicles] > 20000
ORDER BY R1.[Number Of Vehicles] DESC;

------------------------------------------------------------------
Select * from  (
SELECT Makes.Make,COUNT(*) AS[Number Of Vehicles] FROM VehicleDetails
JOIN Makes ON VehicleDetails.MakeID = Makes.MakeID
GROUP BY Makes.Make
) R1 
where R1.[Number Of Vehicles] > 20000
ORDER BY R1.[Number Of Vehicles] DESC;