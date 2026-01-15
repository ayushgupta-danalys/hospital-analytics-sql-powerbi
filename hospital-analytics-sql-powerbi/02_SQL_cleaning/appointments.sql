create table raw_appointments(
appointment_id varchar(10),
patient_id varchar(10),
doctor_id varchar(10),
appointment_date varchar(15),
appointment_time varchar(10),
check_in_time varchar(10),
check_out_time varchar(10),
appointment_status varchar(20)
);

select*from raw_appointments;

-- cleaning
create table clean_appointments as
select
appointment_id,
case when patient_id  in
(
select patient_id from trusted_patients)then patient_id else  null end as patient_id,
case when doctor_id in(
select doctor_id from trusted_doctors) then doctor_id else null end as doctor_id,
case when appointment_date regexp'^[0-9]{4}-[0-9]{2}-[0-9]{2}$' then appointment_date
when appointment_date regexp'^[0-9]{2}-[0-9]{2}-[0-9]{4}$' then str_to_date( appointment_date, '%d-%m-%Y')
when appointment_date regexp'^[0-9]{4}/[0-9]{2}/[0-9]{2}$' then str_to_date( appointment_date, '%Y/%m/%d')
else null end as appointment_date,
case when appointment_time regexp '^[0-9]{2}:[0-9]{2}$' 
then str_to_date(concat(appointment_time , ':00'),'%H:%i:%s')
when appointment_time regexp '^[0-9]{2}:[0-9]{2}:[0-9]{2}$' 
then str_to_date(appointment_time , '%H:%i:%s') 
else null end as appointment_time,
case when check_in_time regexp '^[0-9]{2}:[0-9]{2}$' 
then str_to_date(concat(check_in_time , ':00'),'%H:%i:%s')
 when check_in_time regexp '^[0-9]{2}:[0-9]{2}:[0-9]{2}$' 
then str_to_date(check_in_time , '%H:%i:%s') 
else null end as check_in_time,
case when check_out_time regexp '^[0-9]{2}:[0-9]{2}$' 
then str_to_date(concat(check_out_time , ':00'),'%H:%i:%s')
 when check_out_time regexp '^[0-9]{2}:[0-9]{2}:[0-9]{2}$' 
then str_to_date(check_out_time , '%H:%i:%s') 
else null end as check_out_time,
appointment_status 
from raw_appointments;

select *from  clean_appointments
where appointment_status not in('Completed','Cancelled');
update clean_appointments
set appointment_status='Completed'
where appointment_status='Done';

-- flaging
create table quality_appointments as
select
appointment_id,
case when patient_id is null then 1 else 0 end as invalid_patient_id,
case when doctor_id is null then 1 else 0 end as invalid_doctor_id,
case when patient_id is null or doctor_id is null then 1 else 0 end as invalid_appointment,
case when appointment_date is null then 1 else 0 end as missing_date ,
 case when appointment_date>current_date then 1 else 0 end as future_date,
case when check_in_time >check_out_time then 1 else 0 end as invalid_time,
case when appointment_status='Cancelled' then 1 else 0  end as cancelled_appointment
from clean_appointments;

-- final trusted
create table trusted_appointment  as
select
c.appointment_id ,
c.patient_id,
c.doctor_id, 
c.appointment_date,
c.check_in_time,
c.check_out_time,
c.appointment_status
from clean_appointments c
join quality_appointments q
on q.appointment_id=c.appointment_id
where 
q.invalid_appointment=0
and missing_date=0
and q.future_date=0
and q.invalid_time=0;