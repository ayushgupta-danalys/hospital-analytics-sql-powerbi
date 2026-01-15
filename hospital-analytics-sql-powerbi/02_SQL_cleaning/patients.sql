create table raw_patients(
patient_id varchar(10),
patient_name varchar(50),
gender varchar(10),
age varchar(10),
phone varchar(20),
email varchar(50),
city varchar(30)
);

create table clean_patients as
select
patient_id,
patient_name,
case when gender='M' then 'Male' when gender='F' then 'Female' else gender end as gender,
case when age>0 and age<101 then age else null end as age,
case when phone regexp'^[0-9]{10}$' then phone  else null end as phone,
case when email  like '%@%.%' then email else null end as email,
concat(
upper(left(trim(city),1)),
lower(substring(trim(city),2))
) as city
from raw_patients;

-- duplicate find and removed
select patient_id,patient_name from (
select patient_id,patient_name ,
row_number() over( 
partition by patient_id order by patient_id desc) as rn
from clean_patients)t
where rn=2;

delete from clean_patients
where patient_name='Amit K.' and patient_id='P001';

select*from clean_patients;

-- flag patients
create table quality_patients as
select
patient_id,
case when patient_name is null then 1 else 0 end as missing_name,
case when gender is null then 1 else 0 end as invalid_gender,
case when age is null then 1 else 0 end as invalid_age,
case when phone is null then 1 else 0 end as invalid_phone,
case when email is null then 1 else 0 end as invalid_email,
case when city is null then 1 else 0 end as missing_city,
case when phone is null and email is null then 1 else 0 end as invalid_contact
from clean_patients;

-- final trusted patients
create table trusted_patients as
select
c.patient_id ,
c.patient_name, 
c.gender,
c.age ,
c.phone,
c.email ,
c.city 
from clean_patients c
join quality_patients q
on q.patient_id=c.patient_id
where q.missing_name=0 and
q.invalid_gender=0
and q.invalid_age=0
and q.missing_city=0
and q.invalid_contact=0;
select*from trusted_patients;