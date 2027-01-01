--Problem 6: Get number of vehicles made between 1950 and 2000 per make and add total vehicles column beside


SELECT Makes.Make , COUNT(*) AS [Number of vehicles] , [Total Vehicles] = (select count(*) from VehicleDetails)
FROM VehicleDetails
JOIN Makes ON Makes.MakeID = VehicleDetails.MakeID
JOIN MakeModels ON MakeModels.ModelID = VehicleDetails.ModelID
WHERE Year BETWEEN 1950 AND 2000
GROUP BY Makes.Make
ORDER BY COUNT(*) DESC;