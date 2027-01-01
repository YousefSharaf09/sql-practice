--Problem 5 : Get All Makes that have manufactured more than 12000 Vehicles in years 1950 to 2000

-------With Having
SELECT Makes.Make , COUNT(*) AS [Number of vehicles] FROM VehicleDetails
JOIN Makes ON Makes.MakeID = VehicleDetails.MakeID
WHERE Year BETWEEN 1950 AND 2000
GROUP BY Makes.Make
HAVING Count(*) > 12000
ORDER BY COUNT(*) DESC;


-------Without Having
select * from (
SELECT Makes.Make , COUNT(*) AS [Number of vehicles] FROM VehicleDetails
JOIN Makes ON Makes.MakeID = VehicleDetails.MakeID
WHERE Year BETWEEN 1950 AND 2000
GROUP BY Makes.Make
--HAVING Count(*) > 12000
--ORDER BY COUNT(*) DESC                       // cannot be used in sub queries
) R1 
where R1.[Number of vehicles] >12000
order by R1.[Number of vehicles] DESC;