--  Problem 11: Get Total Makes that runs with GAS

Select Count(distinct VehicleDetails.MakeID) AS [TOTAL MAKES RUN ON GAS] from VehicleDetails
Inner join FuelTypes on FuelTypes.FuelTypeID = VehicleDetails.FuelTypeID
where FuelTypes.FuelTypeName = N'GAS';

--------------------------------------------------------------

SELECT COUNT(*) AS [TOTAL MAKES RUN ON GAS] FROM
	(
		SELECT Distinct Makes.Make , FuelTypes.FuelTypeName FROM VehicleDetails
		JOIN Makes ON Makes.MakeID = VehicleDetails.MakeID
		JOIN FuelTypes ON FuelTypes.FuelTypeID = VehicleDetails.FuelTypeID
		WHERE FuelTypeName = N'GAS'
)R1