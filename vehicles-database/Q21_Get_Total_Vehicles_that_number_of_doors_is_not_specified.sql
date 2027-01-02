--Problem 21: Get Total Vehicles that number of doors is not specified

SELECT COUNT(*) AS [TOTAL VEHICLES WITH NO SPECIFIED DOORS] FROM VehicleDetails
WHERE VehicleDetails.NumDoors IS NULL;