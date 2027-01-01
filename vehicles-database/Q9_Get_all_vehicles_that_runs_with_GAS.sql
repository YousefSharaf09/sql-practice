--Problem 9: Get all vehicles that runs with GAS

SELECT VehicleDetails.* ,FuelTypeS.FuelTypeName FROM VehicleDetails
JOIN FuelTypes ON VehicleDetails.FuelTypeID = FuelTypeS.FuelTypeID
WHERE FuelTypeName = N'GAS'

-- N Used for Unicode...