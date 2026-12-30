# Write your MySQL query statement below
select driver_id, driver_name, 
round(first_half_avg, 2) as first_half_avg,
round(second_half_avg, 2) as second_half_avg,
round(second_half_avg - first_half_avg, 2) as efficiency_improvement 
from (
    select d.driver_id, driver_name,
    avg(case when (month(trip_date) between 1 and 6) then distance_km / fuel_consumed end) as first_half_avg,
    avg(case when (month(trip_date) between 7 and 12) then distance_km / fuel_consumed end) as second_half_avg
    from trips t
    join drivers d
    on t.driver_id = d.driver_id
    group by driver_id
) t
where first_half_avg is not null
and second_half_avg is not null
and second_half_avg - first_half_avg > 0
order by efficiency_improvement desc, driver_name asc;