-- Problem 10: Get all Makes that runs with GAS

SELECT Distinct Makes.Make , FuelTypes.FuelTypeName FROM VehicleDetails
JOIN Makes ON Makes.MakeID = VehicleDetails.MakeID
JOIN FuelTypes ON FuelTypes.FuelTypeID = VehicleDetails.FuelTypeID
WHERE FuelTypeName = N'GAS';