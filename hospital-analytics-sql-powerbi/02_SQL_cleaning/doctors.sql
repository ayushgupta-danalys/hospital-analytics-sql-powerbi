create table raw_doctors(
doctor_id varchar(10),
doctor_name varchar(30),
department varchar(30),
experience_years varchar(10)
);
select*from raw_doctors;

-- cleaning 
create table clean_doctors as
select
doctor_id,
case when doctor_name = 'unknown' then null else doctor_name end as doctor_name,
department,
case when experience_years>=0 and experience_years<=45 then experience_years else null end as experience_years
from raw_doctors;

-- replace wrong department name with true
select* from clean_doctors
where department not in( 'Cardiology', 'Orthopedic' ,'Neurology'
 , 'Dermatology' , 'ENT'
 , 'Pediatrics' , 'Oncology' , 'General');
update clean_doctors
set department = 'Cardiology' 
where department ='Cardio' ;

-- flaging
create table quality_doctors as
select
doctor_id,
case when doctor_id in (select doctor_id
from clean_doctors 
group by doctor_id
having count(*)>1) then 1 else 0 end as confilict_doctor,
case when doctor_name is null then 1 else 0 end as missing_name,
case when department is null  then 1 else 0 end as unknown_department,
case when experience_years  is null then 1 else 0 end as invalid_experience,
case when experience_years=0 then 'yes' else 'no' end as is_fresher
from clean_doctors;

-- final trusted
create table trusted_doctors as
select
c.doctor_id ,
c.doctor_name, 
c.department,
c.experience_years
from clean_doctors c
join quality_doctors q
on q.doctor_id=c.doctor_id
where
q.confilict_doctor=0 
and q.missing_name=0 
and q.unknown_department=0
and q.invalid_experience=0
and q.is_fresher='no';