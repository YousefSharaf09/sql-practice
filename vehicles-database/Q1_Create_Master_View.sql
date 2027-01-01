
--CREATE VIEW VehicleMasterView AS
--select ID ,VehicleDetails.MakeID, Makes.Make ,MakeModels.ModelName,VehicleDetails.SubModelID,SubModels.SubModelName
--, VehicleDetails.BodyID , Bodies.BodyName , Vehicle_Display_Name , VehicleDetails.Year ,VehicleDetails.DriveTypeID , DriveTypes.DriveTypeName
--, Engine , Engine_CC , Engine_Cylinders , Engine_Liter_Display , VehicleDetails.FuelTypeID ,FuelTypes.FuelTypeName,NumDoors
--from VehicleDetails
--join Makes ON Makes.MakeID = VehicleDetails.MakeID
--join Bodies ON Bodies.BodyID = VehicleDetails.BodyID
--join MakeModels ON MakeModels.ModelID = VehicleDetails.ModelID
--join SubModels ON SubModels.SubModelID = VehicleDetails.SubModelID
--join DriveTypes ON DriveTypes.DriveTypeID = VehicleDetails.DriveTypeID
--join FuelTypes ON FuelTypes.FuelTypeID = VehicleDetails.FuelTypeID;



select * from VehicleMasterDetails;