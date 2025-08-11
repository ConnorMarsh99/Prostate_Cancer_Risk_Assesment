SELECT * 
FROM `prostate.risk`.`prostate risk project` 
;

#average age by risk level
SELECT avg(age), risk_level
FROM `prostate.risk`.`prostate risk project`
group by risk_level 
;

#average bmi by risk_level
select avg(bmi), risk_level
from `prostate.risk`.`prostate risk project` 
group by risk_level
;

# risk_level by smoker
select smoker, risk_level, count(*) as count
from `prostate.risk`.`prostate risk project` 
group by smoker, risk_level
order by smoker, risk_level
;

#risk level by alcohol consumption
select alcohol_consumption, risk_level, count(*) as count
from `prostate.risk`.`prostate risk project` 
group by alcohol_consumption, risk_level
order by alcohol_consumption, risk_level
;

#risk_level by diet_type
select diet_type, risk_level, count(*) as count
from `prostate.risk`.`prostate risk project` 
group by diet_type, risk_level
order by diet_type, risk_level
;

#physical activity and risk_level
select physical_activity_level, risk_level, count(*) as count
from `prostate.risk`.`prostate risk project` 
group by physical_activity_level, risk_level
order by physical_activity_level, risk_level
;

#family history and risk_level
select family_history, risk_level, count(*) as count
from `prostate.risk`.`prostate risk project` 
group by family_history, risk_level
order by family_history, risk_level
;

#regular health checkups
select regular_health_checkup, risk_level, count(*) as count
from `prostate.risk`.`prostate risk project` 
group by regular_health_checkup, risk_level
order by regular_health_checkup, risk_level
;

#regular prostate exams
select prostate_exam_done, risk_level, count(*) as count
from `prostate.risk`.`prostate risk project` 
group by prostate_exam_done, risk_level
order by prostate_exam_done, risk_level
;

select *
from `prostate.risk`.`prostate risk project` 
;

#averages for risk level
select risk_level, avg(age) as avg_age, avg(bmi) as avg_bmi
from `prostate.risk`.`prostate risk project` 
group by risk_level
;

#most common risk factor with high risk_level individuals
select smoker,
 alcohol_consumption,
 diet_type,
 physical_activity_level, 
 family_history,
 mental_stress_level,
 count(*) as high_risk_count
from `prostate.risk`.`prostate risk project` 
where risk_level = "High"
group by smoker,
 alcohol_consumption,
 diet_type,
 physical_activity_level, 
 family_history,
 mental_stress_level
 order by high_risk_count DESC
 limit 10
 ;
 
 select avg(sleep_hours), risk_level
 from `prostate.risk`.`prostate risk project` 
 group by risk_level
 ;