--Problem 7: Get number of vehicles made between 1950 and 2000 per make and add total vehicles column beside it, then calculate it's percentage

-------------------------------------------------------------------- NOT READABLE
SELECT Makes.Make , COUNT(*) AS [Number of vehicles] 
, [Total Vehicles] = (select count(*) from VehicleDetails) , Cast(COUNT(*) AS float) / (select count(*) from VehicleDetails) AS PERC
FROM VehicleDetails
JOIN Makes ON Makes.MakeID = VehicleDetails.MakeID
JOIN MakeModels ON MakeModels.ModelID = VehicleDetails.ModelID
WHERE Year BETWEEN 1950 AND 2000
GROUP BY Makes.Make
ORDER BY COUNT(*) DESC;



-------------------------------------------------------------------- MORE READABLE
Select * , Cast([Number of vehicles] AS FLOAT)/[Total Vehicles] AS PERC 
from (
SELECT Makes.Make , COUNT(*) AS [Number of vehicles], [Total Vehicles] = (select count(*) from VehicleDetails)
FROM VehicleDetails
JOIN Makes ON Makes.MakeID = VehicleDetails.MakeID
JOIN MakeModels ON MakeModels.ModelID = VehicleDetails.ModelID
WHERE Year BETWEEN 1950 AND 2000
GROUP BY Makes.Make

)R1 
Order by R1.[Number of vehicles] Desc;


-------------------------------------------------------------------- BEST APPROACH
WITH R1 AS( 
SELECT Makes.Make , COUNT(*) AS [Number of vehicles], [Total Vehicles] = (select count(*) from VehicleDetails)
FROM VehicleDetails
JOIN Makes ON Makes.MakeID = VehicleDetails.MakeID
JOIN MakeModels ON MakeModels.ModelID = VehicleDetails.ModelID
WHERE Year BETWEEN 1950 AND 2000
GROUP BY Makes.Make
)

SELECT * , CAST(R1.[Number of vehicles] AS float)/R1.[Total Vehicles] AS PERC FROM R1 
ORDER BY R1.[Number of vehicles] DESC;