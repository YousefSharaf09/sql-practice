--Problem 8: Get Make, FuelTypeName and Number of Vehicles per FuelType per Make


SELECT Makes.Make, FuelTypeName ,COUNT(*) AS NumberOfVehicles FROM VehicleDetails
JOIN FuelTypes ON FuelTypes.FuelTypeID = VehicleDetails.FuelTypeID
JOIN Makes on Makes.MakeID = VehicleDetails.MakeID
Where Year between 1950 and 2000
Group by Makes.Make , FuelTypeName
Order by Makes.Make