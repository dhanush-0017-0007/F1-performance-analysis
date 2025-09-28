create database f1_project;

use f1_project;

CREATE TABLE dim_races AS -- dim_races is our new dimension table combining circuits and races
SELECT 
    r.raceId,
    r.year,
    r.round,
    r.name AS race_name,
    r.date,
    r.time,
    r.fp1_date,r.fp1_time,r.fp2_date,r.fp2_time,r.fp3_date,r.fp3_time,
    r.quali_date,r.quali_time,
    r.sprint_date,r.sprint_time,
    c.name AS circuit_name,
    c.location,
    c.country,
    c.lat,c.lng,c.alt
FROM races r
INNER JOIN circuits c
ON r.circuitId = c.circuitId;

 select * from dim_races order by raceId asc limit 100;

select * from driver_details limit 10;
select * from constructor_results limit 10;
select * from driver_standings ;

select * from results limit 100;


CREATE TABLE merged_driver_results AS -- results+driver standings
SELECT
    ds.raceId,
    ds.driverId,
    ds.points AS ds_points,
    ds.position AS ds_position,
    ds.wins,
    r.grid,
    r.laps,
    r.time,
    r.milliseconds,
    r.fastestLap,
    r.rank,
    r.fastestLapTime,
    r.fastestlapSpeed,
    r.constructorId,
    r.statusId,
    r.position AS result_position,
    r.positionOrder,
    r.points AS result_points
FROM driver_standings ds
JOIN results r
    ON ds.raceId = r.raceId AND ds.driverId = r.driverId;
    
select * from merged_driver_results order by driverId asc limit 100 ;
select * from sprint_results;


create table driver_results as select mdr.*,s.status
from merged_driver_results mdr
left join
status_metadata s on mdr.statusId=s.statusId;

select * from driver_results limit 55;

create table sprint_results_final as select sr.*,s.status
from sprint_results sr
left join
status_metadata s on sr.statusId=s.statusId
;
select * from sprint_results_final limit 55
;
select distinct raceId from constructor_standings where raceId not in (select raceid from lap_timings);
select max(raceid) FROM dim_races;
select max(raceid) FROM constructor_results;
select max(raceid) FROM constructor_standings;

select * from qualification_timings limit 50;
