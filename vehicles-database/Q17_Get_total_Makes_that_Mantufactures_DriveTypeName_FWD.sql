-- Problem 17: Get total Makes that Mantufactures DriveTypeName=FWD

SELECT COUNT(*) AS [TOTAL MAKES MANTUFACTURING FWD] FROM(
	SELECT DISTINCT Makes.Make, DriveTypes.DriveTypeName FROM Makes
	JOIN VehicleDetails ON Makes.MakeID = VehicleDetails.MakeID
	JOIN DriveTypes ON DriveTypes.DriveTypeID = VehicleDetails.DriveTypeID
	WHERE DriveTypes.DriveTypeName = N'FWD'
) R1;
