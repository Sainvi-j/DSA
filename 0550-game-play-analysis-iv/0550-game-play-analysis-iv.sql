select 
    round(sum(if(a1.event_date=DATE_ADD(a2.first_date,INTERVAL 1 DAY),1,0))/(select count(DISTINCT player_id) from Activity),2) as fraction
from 
    Activity a1 
    join 
    (select player_id,min(event_date) as first_date from Activity group by player_id) as a2
on
    a1.player_id=a2.player_id;    