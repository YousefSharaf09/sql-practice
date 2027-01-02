# SQL Practice

Query exercises from learning SQL with Microsoft SQL Server (T-SQL). Each file is one problem, and some show more than one way to solve it.

## Vehicles database

Queries on a vehicles database: makes, models, sub-models, bodies, drive types and fuel types. The database itself is not included.

| # | Problem | What it covers |
|---|---|---|
| [1](vehicles-database/Q1_Create_Master_View.sql) | Create a master view | `CREATE VIEW`, joining 7 tables |
| [2](vehicles-database/Q2_Get_all_vehicles_made_between_1950_and_2000.sql) | All vehicles made between 1950 and 2000 | `BETWEEN` |
| [3](vehicles-database/Q3_Get_number_vehicles_made_between_1950_and_2000.sql) | Number of vehicles made between 1950 and 2000 | `COUNT`, column aliases |
| [4](vehicles-database/Q4_Get_number_vehicles_made_between_1950_and_2000_per_make_and_order_them_by_Number_Of_Vehicles_Descending.sql) | Number of vehicles per make, 1950 to 2000, highest first | `GROUP BY`, `ORDER BY` |
| [5](vehicles-database/Q5_Get_All_Makes_that_have_manufactured_more_than_12000_Vehicles_in_years_1950_to_2000.sql) | Makes with more than 12,000 vehicles, 1950 to 2000 | `HAVING`, and the same result with a subquery |
| [6](vehicles-database/Q6_Get_number_of_vehicles_made_between_1950_and_2000_per_make_and_add_total_vehicles_column_beside.sql) | Vehicles per make, 1950 to 2000, beside the total number of vehicles | Scalar subquery |
| [7](vehicles-database/Q7_Get_number_of_vehicles_made_between_1950_and_2000_per_make_and_add_total_vehicles_column_beside_it__then_calculate_it_s_percentage.sql) | The same, with each make's share of the total | `CAST`, subquery, CTE (three versions) |
| [8](vehicles-database/Q8_Get_Make__FuelTypeName_and_Number_of_Vehicles_per_FuelType_per_Make.sql) | Vehicles per fuel type per make, 1950 to 2000 | Grouping by two columns |
| [9](vehicles-database/Q9_Get_all_vehicles_that_runs_with_GAS.sql) | All vehicles that run on gas | `JOIN` with a filter, Unicode literals |
| [10](vehicles-database/Q10_Get_all_Makes_that_runs_with_GAS.sql) | All makes that run on gas | `DISTINCT` |
| [11](vehicles-database/Q11_Get_Total_Makes_that_runs_with_GAS.sql) | Number of makes that run on gas | `COUNT(DISTINCT ...)`, and the same result with a subquery |
| [12](vehicles-database/Q12_Count_Vehicles_by_make_and_order_them_by_NumberOfVehicles_from_high_to_low.sql) | Number of vehicles per make, highest first | `GROUP BY`, and the same result with a subquery |
| [13](vehicles-database/Q13_Get_all_Makes_Count_Of_Vehicles_that_manufactures_more_than_20K_Vehicles.sql) | Makes with more than 20,000 vehicles, highest first | `HAVING`, and the same result with a CTE and a subquery |
| [14](vehicles-database/Q14_Get_all_Makes_with_make_starts_with_B.sql) | Makes that start with B | `LIKE` with the `%` wildcard |
| [15](vehicles-database/Q15_Get_all_Makes_with_make_ends_with_W.sql) | Makes that end with W | `LIKE` with a leading `%` wildcard |
| [16](vehicles-database/Q16_Get_all_Makes_that_manufactures_DriveTypeName_FWD.sql) | Makes that manufacture FWD vehicles | `DISTINCT`, joining 3 tables |
| [17](vehicles-database/Q17_Get_total_Makes_that_Mantufactures_DriveTypeName_FWD.sql) | Number of makes that manufacture FWD vehicles | `COUNT` over a `DISTINCT` subquery |
| [18](vehicles-database/Q18_Get_total_vehicles_per_DriveTypeName_Per_Make_and_order_them_per_make_asc_then_per_total_Desc.sql) | Vehicles per drive type per make, by make and then highest first | Grouping and ordering by two columns |
| [19](vehicles-database/Q19_Get_total_vehicles_per_DriveTypeName_Per_Make_then_filter_only_results_with_total_more_than_10_000.sql) | Vehicles per drive type per make, only totals above 10,000 | `HAVING` on a two-column group |
| [20](vehicles-database/Q20_Get_all_Vehicles_that_number_of_doors_is_not_specified.sql) | Vehicles with no number of doors specified | `IS NULL` |
| [21](vehicles-database/Q21_Get_Total_Vehicles_that_number_of_doors_is_not_specified.sql) | Number of vehicles with no number of doors specified | `COUNT(*)` with `IS NULL` |
| [22](vehicles-database/Q22_Get_percentage_of_vehicles_that_has_no_doors_specified.sql) | Percentage of vehicles with no number of doors specified | `COUNT` with `CASE`, CTE, subqueries (three versions) |

More problems will be added over time.
