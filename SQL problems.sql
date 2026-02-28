select Makes.Make,count(VehicleDetails.ID) as NumberOfVehicle
from VehicleDetails
join Makes on VehicleDetails.MakeID=Makes.MakeID
where VehicleDetails.Year between 1950 and 2000
group by Makes.Make
having count(*)>12000
order by NumberOfVehicle DESC;

select * from(
select Makes.Make,count(VehicleDetails.ID) as NumberOfVehicle
from VehicleDetails
join Makes on VehicleDetails.MakeID=Makes.MakeID
where VehicleDetails.Year between 1950 and 2000
group by Makes.Make


)R1
where NumberOfVehicle>12000
ORDER BY NumberOfVehicle Desc;


select Makes.Make,count(VehicleDetails.ID) as NumberOfVehicle,TotalVehicels=(select count(*) from VehicleDetails)
from VehicleDetails
join Makes on VehicleDetails.MakeID=Makes.MakeID
where VehicleDetails.Year between 1950 and 2000
group by Makes.Make
ORDER BY NumberOfVehicle Desc;
