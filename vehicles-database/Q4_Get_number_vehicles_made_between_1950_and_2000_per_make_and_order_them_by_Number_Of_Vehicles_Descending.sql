-- Problem 4 : Get number vehicles made between 1950 and 2000 per make and order them by Number Of Vehicles Descending

select Makes.Make,Count(*) AS [Number of vehicles] from VehicleDetails
join Makes ON Makes.MakeID = VehicleDetails.MakeID
where Year between 1950 and 2000
Group by Makes.Make
order by Count(*) DESC
