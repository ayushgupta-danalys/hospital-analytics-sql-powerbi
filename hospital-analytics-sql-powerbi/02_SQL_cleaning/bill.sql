create table raw_bill(
bill_id varchar(10),
appointment_id varchar(10),
treatment_cost varchar(20),
payment_amount varchar(20),
payment_mode varchar(10)
);

select*from raw_bill;

-- cleaning
create table clean_bill as
select 
bill_id,
case when appointment_id  in
(select appointment_id from trusted_appointment) then  appointment_id else null end  as appointment_id,
case when treatment_cost >0 then treatment_cost else null end as treatment_cost,
case when payment_amount>0 then payment_amount else null end as payment_amount,
case when payment_mode in('UPI','Card','Cash') then payment_mode else null end as payment_mode
from raw_bill;

-- flaging
create table quality_bill as
select 
bill_id,
case when appointment_id is null then 1 else 0 end as invalid_appointment_id,
case when treatment_cost is null then 1 else 0 end as missing_treatment_cost,
case when payment_amount is null then 1 else 0 end as missing_payment_amount,
case when payment_amount<treatment_cost then 1 else 0 end as pending_payment,
case when payment_mode is null then 1 else 0  end as missing_payment_mode
from clean_bill;

-- final trusted
create table trusted_bill as
select
c.bill_id,
c.appointment_id ,
c.treatment_cost,
c.payment_amount, 
c.payment_mode
from clean_bill c
join quality_bill q
on q.bill_id=c.bill_id
where 
q.invalid_appointment_id=0
and q.missing_treatment_cost=0
and q.missing_payment_amount=0
and missing_payment_mode=0;