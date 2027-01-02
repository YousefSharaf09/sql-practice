--Problem 22: Get percentage of vehicles that has no doors specified

WITH R1 AS(
	SELECT COUNT(*) AS [TOTAL VEHICLES] ,
	COUNT(CASE WHEN VehicleDetails.NumDoors IS NULL THEN 1 END) AS [VEHICLES WITH NO SPECIFIED DOORS]
	FROM VehicleDetails
)
SELECT  R1.[VEHICLES WITH NO SPECIFIED DOORS]/CAST( R1.[TOTAL VEHICLES] AS float)   AS [PERC OF NO SPECIFIED DOORS] FROM R1;

-------------------------------------------------------------------------------------------------------------------------------

SELECT CAST(( COUNT(CASE WHEN  VehicleDetails.NumDoors IS NULL THEN 1 END)) AS FLOAT)
 / COUNT(*) AS [PERC OF NO SPECIFIED DOORS] FROM VehicleDetails

-------------------------------------------------------------------------------------------------------------------------------

SELECT (
	CAST((SELECT COUNT(*) AS VehiclesWithNoSpecifiedDoors FROM VehicleDetails WHERE VehicleDetails.NumDoors IS NULL) as float)
	/
	CAST((SELECT COUNT(*) AS TotalVehicles FROM VehicleDetails) AS float)

			)AS [PERC OF NO SPECIFIED DOORS];

