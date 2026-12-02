create database Hospital;
use Hospital;

-- -----------------------------------------------------------------------------------------------------------------
-- CREATE 17 TABLES
-- -----------------------------------------------------------------------------------------------------------------
-- 1. Departments
create table departments (
department_id int primary key,
department_name varchar(50) not null,
department_type varchar(50),
is_active boolean);

-- 2. Staff
create table staff (
staff_id int primary key,
staff_code varchar(50) unique,
full_name varchar(50) not null,
roles varchar(50),
designation varchar(100),
department_id int,
phone varchar(20),
email varchar(50),
license_number varchar(30),
status_s varchar(50),
date_joined date,
username varchar(50),

foreign key (department_id) references departments(department_id));

-- 3. Patients
create table patients (
patient_id int primary key,
patient_code varchar(30),
full_name varchar(50),
date_of_birth date,
gender varchar(20),
phone varchar(20),
email varchar(30),
national_id varchar(30),
address text(50),
city varchar(30),
blood_group varchar(10),
weight_kg decimal(5,2),
height_cm decimal(5,2),
registration_date date);


-- 4. Rooms
create table rooms (
room_id int primary key,
room_number varchar(30),
bed_number varchar(20),
room_type varchar(50),
department_id int,
daily_charge decimal(10,2),
status_us varchar(30),

foreign key (department_id) references departments(department_id));

-- 5. Procedures
create table procedures (
procedure_id int primary key,
procedure_name varchar(50),
department_id int,
price decimal(10,2),
duration_minutes int,
status varchar(30),

foreign key (department_id) references departments(department_id));


-- 6. Lab Tests
create table lab_tests (
test_id int primary key,
test_name varchar(50),
test_type varchar(30),
department_id int,
price decimal(10,2),
status_us varchar(30),

foreign key (department_id) references departments(department_id));

-- 7. Medicines
create table medicines (
medicine_id int primary key,
medicine_name varchar(50) not null,
generic_name varchar(50),
category varchar(50),
unit text,
price decimal(10,2),
quantity int,
expiry_date date,
reorder_level int,
status_us varchar(30));


-- 8. Appointments
create table appointments (
appointment_id int primary key,
patient_id int,
doctor_id int,
department_id int,
appointment_date date,
appointment_time time,
appointment_type varchar(50),
consultaion_type varchar(30),
patient_type varchar(30),
severity varchar(30),
reason_for_visit varchar(100),
diagnosis_notes varchar(100),
status_us varchar(50),
created_at date,

foreign key (patient_id) references patients(patient_id),
foreign key (doctor_id) references staff(staff_id),
foreign key (department_id) references departments(department_id));

-- 9. Admissions
create table admissions (
admission_id int primary key,
patient_id int not null,
doctor_id int,
room_id int,
appointment_id int,
admit_date date,
discharge_date date,
discharge_summary text,
status_us varchar(30),

foreign key (patient_id) references patients(patient_id),
foreign key (doctor_id) references staff(staff_id),
foreign key (room_id) references rooms(room_id),
foreign key (appointment_id) references appointments(appointment_id));


-- 10. Vitals
create table vitals (
vital_id int primary key,
patient_id int not null,
appointment_id	int,
admission_id int,
blood_pressure	varchar(30),
temperature	decimal(5,2),
pulse int,
spo2 decimal(5,2),
weight_kg decimal(5,2),
recorded_by	int,
recorded_at datetime,

foreign key (patient_id) references patients(patient_id),
foreign key (appointment_id) references appointments(appointment_id),
foreign key (admission_id) references admissions(admission_id),
foreign key (recorded_by) references staff(staff_id));



-- 11. Patient Procedures
create table patient_procedures (
patient_procedure_id int primary key,
patient_id int not null,
appointment_id int,
admission_id int,
procedure_id int not null,	
performed_by int,
performed_at datetime,
notes text,
status_us varchar(30),

foreign key (patient_id) references patients(patient_id),
foreign key (appointment_id) references appointments(appointment_id),
foreign key (admission_id) references admissions(admission_id),
foreign key (procedure_id) references procedures(procedure_id),
foreign key (performed_by) references staff(staff_id));


-- 12. Lab Orders
create table lab_orders (
order_id int primary key,
patient_id int not null,
doctor_id int,	
appointment_id int,	
admission_id int,
order_date	datetime,
status_us varchar(30),

foreign key (patient_id) references patients(patient_id),
foreign key (doctor_id) references staff(staff_id),
foreign key (appointment_id) references appointments(appointment_id),
foreign key (admission_id) references admissions(admission_id));


-- 13. Lab Order Items
create table lab_order_items (
item_id	int primary key,
order_id int not null,
test_id	int not null,
result_value text,	
technician_id int,
status_us varchar(30),
completed_at datetime,

foreign key (order_id) references lab_orders(order_id),
foreign key (test_id) references lab_tests(test_id),
foreign key (technician_id) references staff(staff_id));


-- 14. Prescriptions
create table prescriptions (
prescription_id	int primary key,
patient_id int not null,
doctor_id int,
appointment_id int,	
admission_id int,
created_at datetime,

foreign key (patient_id) references patients(patient_id),
foreign key (doctor_id) references staff(staff_id),
foreign key (appointment_id) references appointments(appointment_id),
foreign key (admission_id) references admissions(admission_id));


-- 15. Prescription Items
create table prescription_items (
item_id	int primary key,
prescription_id int not null,
medicine_id	int not null,
dosage varchar(30),
frequency varchar(30),
duration varchar(30),
quantity int,

foreign key (prescription_id) references prescriptions(prescription_id),
foreign key (medicine_id) references medicines(medicine_id));


-- 16. Invoices
create table invoices (
invoice_id int primary key,
invoice_number varchar(50) unique,
patient_id int not null,
appointment_id int,
admission_id int,
generated_by int,
invoice_date date,
sub_total decimal(12,2),
tax	decimal(12,2),
discount decimal(12,2),
total_amount decimal(12,2),	
payment_mode varchar(30),
payment_status varchar(30),
created_at date,

foreign key (patient_id) references patients(patient_id),
foreign key (appointment_id) references appointments(appointment_id),
foreign key (admission_id) references admissions(admission_id),
foreign key (generated_by) references staff(staff_id));


-- 17. Invoice Items
create table invoice_items (
item_id	int primary key,
invoice_id int not null,
item_type varchar(30),
descriptions text,
quantity int,
unit_price decimal(12,2),
total_price decimal(12,2),

foreign key (invoice_id) references invoices(invoice_id));



show tables;


-- -----------------------------------------------------------------------------------------------------------------
-- DATA PREPARATION
-- -----------------------------------------------------------------------------------------------------------------
select * from departments;
select * from staff;
select * from patients;
select * from rooms;
select * from procedures;
select * from lab_tests;
select * from medicines;
select * from appointments;
select * from admissions;
select * from vitals;
select * from patient_procedures;
select * from lab_orders;
select * from prescriptions;
select * from lab_order_items;
select * from prescription_items;
select * from invoices;
select * from invoice_items;


-- -----------------------------------------------------------------------------------------------------------------
-- Check the imported row counts
-- -----------------------------------------------------------------------------------------------------------------
select 'department' as table_name, count(*) as table_rows from departments union all
select 'staff', count(*) from staff union all
select 'patients', count(*) from patients union all
select 'rooms', count(*) from rooms union all
select 'procedures', count(*) from procedures union all
select 'lab_tests', count(*) from lab_tests union all
select 'medicines', count(*) from medicines union all
select 'appointments', count(*) from appointments union all
select 'admissions', count(*) from admissions union all
select 'vitals', count(*) from vitals union all
select 'patient_procedures', count(*) from patient_procedures union all
select 'lab_orders', count(*) from lab_orders union all
select 'prescriptions', count(*) from prescriptions union all
select 'lab_order_items', count(*) from lab_order_items union all
select 'prescription_items', count(*) from prescription_items union all
select 'invoices', count(*) from invoices union all
select 'invoice_items', count(*) from invoice_items;


-- -----------------------------------------------------------------------------------------------------------------
-- DATA QUALITY CHECKS 
-- -----------------------------------------------------------------------------------------------------------------
-- Identify and handle duplicate records
-- Each query should return NO rows. Any row returned is a duplicate.

-- duplicate patient national ids
select national_id, count(*) as occurrences
from patients
group by national_id
having count(*) > 1;

-- duplicate emails in patients
select email, count(*) as occurrences
from patients
where email is not null
group by email
having count(*) > 1;

-- discharge date earlier than admit date
select admission_id, admit_date, discharge_date
from admissions
where discharge_date < admit_date;

-- invoices where total does not match sub_total + tax - discount
select invoice_id, sub_total, tax, discount, total_amount, round(sub_total + tax - discount, 2) as expected_total
from invoices
where abs(total_amount - (sub_total + tax - discount)) > 0.01;

-- orphan check: appointments pointing to a missing patient
select a.appointment_id, a.patient_id
from appointments a
left join patients p on a.patient_id = p.patient_id
where p.patient_id is null;

-- FIX: grouping by patient_id (the primary key) can never find a duplicate; each natural key is checked on its own
select 'patient_code' as duplicate_column, patient_code as duplicate_value, count(*) as occurrences from patients group by patient_code having count(*) > 1
union all select 'national_id', national_id, count(*) from patients group by national_id having count(*) > 1
union all select 'email', email, count(*) from patients group by email having count(*) > 1
union all select 'phone', phone, count(*) from patients group by phone having count(*) > 1;

select invoice_number,
count(*) from invoices
group by invoice_number
having count(*) > 1;

select patient_id,doctor_id,appointment_date,appointment_time,
count(*) from appointments
group by patient_id,doctor_id,appointment_date,appointment_time
having count(*) > 1;

select staff_code,full_name,
count(*) from staff
group by staff_code,full_name
having count(*) > 1;

-- -----------------------------------------------------------------------------------------------------------------
-- Identify and handle missing values
-- -----------------------------------------------------------------------------------------------------------------
-- Missing staff license numbers
select * from staff
WHERE license_number IS NULL;

select 'staff.license_number' as column_name, 
count(*) as missing from staff 
where license_number is null;

-- Missing discharge_date and discharge_summary
select 'discharge_date' as column_name,
count(*) as missing from admissions
where discharge_date is null 
union all
select 'discharge_summary' as column_name,
count(*) as missing from admissions
where discharge_summary is null;

-- Missing appointment and admission ID
select 'appointment_id' as column_name,
count(*) as missing from invoices
where appointment_id is null 
union all
select 'admission_id' as column_name,
count(*) as missing from invoices
where admission_id is null;

-- Missing admission discharge details
select * from admissions
where admission_id is null
or discharge_date is null
or discharge_summary is null;

-- Missing lab result details
select
count(case when technician_id is null then 1 end) as technician_id,
count(case when completed_at is null then 1 end) as completed_at,
count(case when result_value is null then 1 end) as result_value
from lab_order_items;

-- Missing appointment or admission references in vitals
select 'appointment_id' as column_name,count(*) as missing from vitals where vitals.appointment_id is null
union all
select 'admission_id', count(*) from vitals where admission_id is null;


-- -----------------------------------------------------------------------------------------------------------------
-- Inconsistent data.
-- -----------------------------------------------------------------------------------------------------------------
-- Check inconsistent appointment statuses -> result: 3 rows
select status_us, count(*) as total
from appointments
group by status_us
order by status_us;

-- Check negative medicine values -> result: 0 rows (OK)
select * from medicines
where price < 0
or quantity < 0
or reorder_level < 0;

-- Appointment BEFORE the patient registered  -> result: 43 rows (PROBLEM)
select a.appointment_id, a.appointment_date, p.registration_date
from appointments a 
join patients p on p.patient_id = a.patient_id
where a.appointment_date < p.registration_date;

-- Lab test completed BEFORE it was ordered  -> result: 26 rows (PROBLEM)
select i.item_id, o.order_date, i.completed_at
from lab_order_items i 
join lab_orders o on o.order_id = i.order_id
where i.completed_at < o.order_date;

-- Same patient admitted twice at the same time  -> result: 2 pairs
select a1.patient_id, a1.admission_id, a2.admission_id, a1.admit_date, a2.admit_date, a1.discharge_date, a2.discharge_date
from admissions a1 
join admissions a2 on a1.patient_id = a2.patient_id 
and a1.admission_id < a2.admission_id
and a1.admit_date <= IFNULL(a2.discharge_date, CURDATE())
and a2.admit_date <= IFNULL(a1.discharge_date, CURDATE());

-- -----------------------------------------------------------------------------------------------------------------
-- Validate data types and dates
-- -----------------------------------------------------------------------------------------------------------------
-- Check the data types of all table columns
select table_name,column_name,column_type,is_nullable,column_key
from information_schema.columns
where table_schema = database()
order by table_name, ordinal_position;

-- Check invoice amount calculations
select invoice_id, sub_total, tax, discount, total_amount, 
      sub_total + tax - discount as calculated_total
from invoices
where abs(total_amount - (sub_total + tax - discount)) > 0.01;

-- Check invalid or future patient birth dates
select patient_id, date_of_birth
from patients
where date_of_birth > CURDATE();

-- Check negative prices
select medicine_id, medicine_name, price
from medicines
where price < 0;

-- Check invalid quantities
select medicine_id, medicine_name, quantity
from medicines
where quantity < 0;

-- Check admissions with discharge before admission
select admission_id, admit_date, discharge_date
from admissions
where discharge_date < admit_date;

-- Check date column data types
select table_name, column_name, data_type, column_type
from information_schema.columns
where table_schema = database()
and data_type in ('date', 'datetime', 'timestamp', 'time')
order by table_name, ordinal_position;

-- MIN To MAX dates in paticulart column in the tables
select 'appointments (appointment_date)' as table_name, MIN(appointment_date) as earliest, MAX(appointment_date) as latest from appointments union all
select 'admissions  (admit_date)' , MIN(admit_date), MAX(admit_date) from admissions union all
select 'patients (DOB)', MIN(date_of_birth), MAX(date_of_birth) from patients union all
select 'invoices (invoice_date)', MIN(invoice_date), MAX(invoice_date) from invoices;

-- -----------------------------------------------------------------------------------------------------------------
-- key constraints
-- -----------------------------------------------------------------------------------------------------------------
-- Check primary key constraints
select table_name, column_name as PRIMARY_KEYS_COLUMN, constraint_name
from information_schema.key_column_usage
where table_schema = database()
and constraint_name = 'primary'
order by table_name;

-- Check foreign key constraints
select table_name, column_name as FOREIGN_KEYS_COLUMN, constraint_name, referenced_table_name, referenced_column_name
from information_schema.key_column_usage
where table_schema = 'hospital'
and referenced_table_name is not null
order by table_name;

-- -----------------------------------------------------------------------------------------------------------------
-- SQL Queries
-- -----------------------------------------------------------------------------------------------------------------
-- SELECT  +  WHERE   (filtering)
-- -----------------------------------------------------------------------------------------------------------------

-- View all patients
select * from patients;

-- Selected columns only
select staff_id, full_name, roles, designation, status_s, date_joined
from staff;

-- Female patients from bangalore
select patient_id, full_name, gender, city
from patients
where gender = 'female' and city = 'bangalore';

-- Patients with blood group O+ or O-
select patient_id, full_name, gender, city, blood_group
from patients
where blood_group in ('o+' , 'o-');

-- Patients registered in 2026
select patient_id, full_name, gender, registration_date
from patients
where registration_date between '2026-01-01' and '2026-12-31';

-- Patients whose name starts with 'A'
select full_name from patients
where full_name like 'A%';

-- Active doctors only
select * from staff
where roles = 'doctor' and status_s = 'active';

-- Medicines with stock at or below the reorder level
select medicine_id, medicine_name, unit, quantity, reorder_level
from medicines
where quantity <= reorder_level;

-- Medicines expiring within the next 12 months
select * from medicines
where expiry_date between current_date() and date_add(curdate(), interval 1 year);

-- Critical emergency appointments
select * from appointments
where severity = 'critical' and appointment_type = 'emergency';

--  Patients currently admitted (not yet discharged)
select patient_id, admission_id, room_id, admit_date, status_us
from admissions
where status_us = 'admitted';

-- -----------------------------------------------------------------------------------------------------------------
-- ORDER BY   (sorting)
-- -----------------------------------------------------------------------------------------------------------------
-- Patients alphabetically
select patient_id, full_name, city
from patients
order by full_name asc;

-- Newest registrations first
select patient_id, full_name, city, registration_date
from patients
order by registration_date desc;

-- Oldest 10 patients
select patient_id, full_name, city, date_of_birth, timestampdiff(year, date_of_birth, curdate()) as age
from patients
order by date_of_birth asc
limit 10;

-- Top 10 highest invoices
select invoice_number, patient_id, total_amount
from invoices
order by total_amount desc
limit 10;

-- Staff by department, then most recently joined first
select staff_id, full_name, department_id, date_joined
from staff
order by department_id asc, date_joined desc;

-- -----------------------------------------------------------------------------------------------------------------
-- GROUP BY (aggregation)
-- -----------------------------------------------------------------------------------------------------------------
-- Patients per city
select city, count(*) as total_patients
from patients
group by city
order by total_patients desc;

-- Patients per blood group
select blood_group, count(*) as Total_count
from patients
group by blood_group
order by Total_count desc;

-- Average weight and height by gender
select gender,
ROUND(avg(weight_kg), 1)  as avg_weight_kg,
ROUND(avg(height_cm), 1)  as avg_height_cm
from patients
group by gender;

-- Appointments by type and severity
select appointment_type, severity, count(*) as total
from appointments
group by appointment_type, severity
order by appointment_type, total desc;

-- OPD vs IPD, and In-person vs Online split
select patient_type, consultaion_type, count(*) as total
from appointments
group by patient_type, consultaion_type;

-- Monthly appointment trend
select
date_format(appointment_date, '%Y-%m') as month,
count(*) as total_appointments
from appointments
group by date_format(appointment_date, '%Y-%m')
order by month;

-- Cancellation count per department
select department_id, count(*) as cancelled_appointments
from appointments
where status_us = 'Cancelled'
group by department_id
order by cancelled_appointments desc;

-- Most common diagnoses
select diagnosis_notes, count(*) as cases
from appointments
group by diagnosis_notes
order by cases desc
limit 10;

-- Rooms by type: count, average and total daily charge
select room_type,
count(*) as total_beds,
avg(daily_charge) as avg_daily_charge,
sum(daily_charge) as total_daily_charge
from rooms
group by room_type
order by avg_daily_charge desc;

-- Admissions by status, with average length of stay (discharged only)
select status_us,
count(*) as total_admissions,
round(avg(datediff(discharge_date,admit_date)),1) as avg_stay_days
from admissions
group by status_us;

-- Medicines by stock status
select status_us, count(*) as total_medicines
from medicines
group by status_us;

--  Medicines by category: count, stock and average price
select category,
count(*) as medicine_count,
sum(quantity) as total_stock,
round(avg(price), 2) as avg_price
from medicines
group by category
order by total_stock desc;

-- Monthly revenue
select date_format(invoice_date, '%Y-%m') as month,
round(sum(total_amount), 2) as revenue
from invoices
group by date_format(invoice_date, '%Y-%m')
order by month;

-- -----------------------------------------------------------------------------------------------------------------
-- GROUP BY + HAVING   (filtering groups)
-- -----------------------------------------------------------------------------------------------------------------
-- cities with more than 10 patients
select city, count(*) as total_patients
from patients
group by city
having count(*) > 10
order by total_patients desc;

-- patients who visited more than 2 times
select patient_id, count(*) as visits
from appointments
group by patient_id
having count(*) > 2
order by visits desc;

-- doctors with at least 20 completed appointments
select doctor_id, count(*) as completed_appointments
from appointments
where status_us = 'completed'
group by doctor_id
having count(*) >= 20
order by completed_appointments desc;

-- patients whose total billing exceeds 5000
select patient_id, round(sum(total_amount)) as total_billed
from invoices
group by patient_id
having sum(total_amount) > 5000
order by total_billed desc;

-- medicines prescribed more than 5 times
select medicine_id, count(*) as times_prescribed, sum(quantity) as total_qty
from prescription_items
group by medicine_id
having count(*) > 5
order by times_prescribed desc;

-- -----------------------------------------------------------------------------------------------------------------
-- JOINS with WHERE / GROUP BY / ORDER BY
-- -----------------------------------------------------------------------------------------------------------------
-- All departments and their staff (RIGHT JOIN)
select d.department_name,
s.staff_id,
s.full_name,
s.designation
from staff s
right join departments d on d.department_id = s.department_id;

-- All patients and their appointments (LEFT JOIN)
select p.patient_id,
p.full_name,
a.appointment_id,
a.appointment_date
from patients p
left join appointments a on p.patient_id = a.patient_id
order by p.patient_id;

--  Appointment list with patient, doctor and department names (Multiple JOINs)
select a.appointment_id,
p.full_name as patient_name,
s.full_name as doctor_name,
d.department_name as department,
a.appointment_date,
a.status_us
from appointments a
join patients p on a.patient_id = p.patient_id
left join staff s on a.doctor_id = s.staff_id
left join departments d on a.department_id = d.department_id
order by a.appointment_date desc;

-- Lab orders and test results (Joins)
select lo.order_id,
p.full_name as patient_name,
lt.test_name,
loi.result_value,
loi.status_us as test_status,
loi.completed_at
from lab_orders lo
join lab_order_items loi on lo.order_id = loi.order_id
join patients p on p.patient_id = lo.patient_id
left join lab_tests lt on loi.test_id = lt.test_id
order by lo.order_date desc;

-- Patients who have never had an appointment (LEFT JOIN + IS NULL)
select p.patient_id, p.full_name
from patients p
left join appointments a on p.patient_id = a.patient_id
where a.appointment_id is null;

-- Average vitals per patient with abnormal readings flagged
-- (fever > 100.4 F or SpO2 < 94)
select p.full_name,
round(avg(v.temperature), 1) as avg_temp_f,
round(avg(v.pulse), 0) as avg_pulse,
round(avg(v.spo2), 1) as avg_spo2
from vitals v
join patients p on v.patient_id = p.patient_id
group by p.patient_id, p.full_name
having avg(v.temperature) > 100.4 or avg(v.spo2) < 94
order by avg_spo2 asc;

-- Outstanding (Unpaid / Partial) amount by patient city
select p.city, round(sum(i.total_amount), 2) as outstanding_amount
from invoices i
join patients p on i.patient_id = p.patient_id
where i.payment_status in ('Unpaid', 'Partial')
group by p.city
order by outstanding_amount desc;

-- Revenue and outstanding bills per patient (top 10)
select p.patient_id, p.full_name,
count(i.invoice_id) as invoices,
round(sum(i.total_amount), 2) as total_billed,
round(sum(case when i.payment_status in ('Unpaid','Partial') then i.total_amount else 0 end), 2) as outstanding
from invoices i
join patients p on i.patient_id = p.patient_id
group by p.patient_id, p.full_name
order by total_billed desc
limit 10;

-- Current inpatients with room and doctor details
select p.full_name as patient,
s.full_name as doctor,
r.room_number, r.bed_number, r.room_type,
ad.admit_date
from admissions ad
join patients p on ad.patient_id = p.patient_id
join staff s on ad.doctor_id = s.staff_id
join rooms r on ad.room_id = r.room_id
where ad.status_us = 'Admitted'
order by ad.admit_date;

-- Compare staff in the same department (SELF JOIN)
select s1.full_name as staff_member_1,
s2.full_name as staff_member_2,
s1.department_id
from staff s1
join staff s2 on s1.department_id = s2.department_id and s1.staff_id < s2.staff_id;

-- Patients who have never booked an appointment
select p.patient_id, p.full_name
from patients p
left join appointments a on p.patient_id = a.patient_id
where a.appointment_id is null;

-- Top 5 most frequently prescribed medicines
select m.medicine_name,
sum(pi.quantity) as total_quantity_prescribed
from prescription_items pi
join medicines m on pi.medicine_id = m.medicine_id
group by m.medicine_id, m.medicine_name
order by total_quantity_prescribed desc
limit 5;


-- -----------------------------------------------------------------------------------------------------------------
-- AGGREGATE FUNCTIONS : COUNT, SUM, AVG, MIN, MAX
-- -----------------------------------------------------------------------------------------------------------------
-- COUNT 
-- -----------------------------------------------------------------------------------------------------------------
-- Total number of patients
select count(*) as Total_patients
from patients;

-- Number of patients with an email (COUNT(column) ignores NULLs)
select count(email) as patient_with_email
from patients;

-- Number of different cities (DISTINCT)
select count(distinct city) as total_cities
from patients;

-- Completed appointments
select count(*) as completed_appointments
from appointments
where status_us = 'Completed';

-- Patients per city
select city, count(*) as total_patients
from patients
group by city
order by total_patients desc;

-- -----------------------------------------------------------------------------------------------------------------
-- SUM 
-- -----------------------------------------------------------------------------------------------------------------
-- total revenue
select round(sum(total_amount), 2) as total_revenue
from invoices;

-- total amount still to be collected (unpaid + partial)
select round(sum(total_amount), 2) as outstanding_amount
from invoices
where payment_status in ('unpaid', 'partial');

-- total medicine stock
select sum(quantity) as total_medicine_units
from medicines;

-- revenue by payment mode
select payment_mode, round(sum(total_amount), 2) as revenue
from invoices
group by payment_mode
order by revenue desc;

-- revenue by invoice item type
select item_type, sum(total_price) as revenue
from invoice_items
group by item_type
order by revenue desc;

-- -----------------------------------------------------------------------------------------------------------------
-- AVG
-- -----------------------------------------------------------------------------------------------------------------
-- average invoice amount
select round(avg(total_amount), 2) as avg_invoice
from invoices;

-- average patient weight and height
select round(avg(weight_kg), 1) as avg_weight_kg,
       round(avg(height_cm), 1) as avg_height_cm
from patients;

-- average length of stay (days) for discharged patients
select round(avg(datediff(discharge_date, admit_date)), 1) as avg_stay_days
from admissions
where status_us = 'Discharged';

-- average procedure price by department
select department_id, round(avg(price), 2) as avg_price
from procedures
group by department_id
order by avg_price desc;

-- average daily room charge by room type
select room_type, round(avg(daily_charge), 2) as avg_daily_charge
from rooms
group by room_type
order by avg_daily_charge desc;

-- -----------------------------------------------------------------------------------------------------------------
-- MIN 
-- -----------------------------------------------------------------------------------------------------------------
-- cheapest lab test
select min(price) as lowest_test_price
from lab_tests;

-- earliest patient registration date
select min(registration_date) as first_registration
from patients;

-- oldest patient (earliest date of birth)
select min(date_of_birth) as oldest_patient_dob
from patients;

-- medicine that expires first
select min(expiry_date) as earliest_expiry
from medicines;

-- lowest procedure price by department
select department_id, min(price) as lowest_price
from procedures
group by department_id;

-- -----------------------------------------------------------------------------------------------------------------
-- MAX 
-- -----------------------------------------------------------------------------------------------------------------
-- most expensive procedure
select max(price) as highest_procedure_price
from procedures;

-- highest invoice amount
select max(total_amount) as highest_invoice
from invoices;

-- latest appointment date
select max(appointment_date) as latest_appointment
from appointments;

-- longest hospital stay (days)
select max(datediff(discharge_date, admit_date)) as longest_stay_days
from admissions;

-- highest invoice per payment mode
select payment_mode, max(total_amount) as highest_invoice
from invoices
group by payment_mode;

-- -----------------------------------------------------------------------------------------------------------------
-- ALL FIVE TOGETHER
-- -----------------------------------------------------------------------------------------------------------------
-- invoice summary
select count(*) as total_invoices,
round(sum(total_amount), 2) as total_revenue,
round(avg(total_amount), 2) as avg_invoice,
min(total_amount) as lowest_invoice,
max(total_amount) as highest_invoice
from invoices;

-- medicine price summary by category
select category,
count(*) as medicines,
round(avg(price), 2) as avg_price,
min(price) as min_price,
max(price) as max_price,
sum(quantity) as total_stock
from medicines
group by category
order by total_stock desc;

-- vitals summary (lowest, highest and average)
select count(*) as readings,
min(pulse) as min_pulse,
max(pulse) as max_pulse,
round(avg(pulse), 1) as avg_pulse,
min(spo2) as min_spo2,
max(temperature) as max_temp_f
from vitals;

-- billing summary per patient, only patients billed above 5000
select patient_id,
count(*) as invoices,
round(sum(total_amount), 2) as total_billed,
round(avg(total_amount), 2) as avg_bill,
max(total_amount) as biggest_bill
from invoices
group by patient_id
having sum(total_amount) > 5000
order by total_billed desc;


-- -----------------------------------------------------------------------------------------------------------------
-- Subqueries
-- -----------------------------------------------------------------------------------------------------------------
-- Find medicines priced above the average medicine price
select medicine_id, medicine_name, price
from medicines
where price > (select avg(price)from medicines)
order by price desc;

-- Find patients who have booked at least one appointment
select patient_id, full_name
from patients
where patient_id in (select patient_id from appointments);

-- Find departments with more appointments than the average appointments per department
select d.department_id, d.department_name, count(a.appointment_id) as total_appointment
from departments d
join appointments a on a.department_id=d.department_id
group by d.department_id, d.department_name 
having count(a.appointment_id) > 
(select avg(department_appointment) from (select count(*) as department_appointment
from appointments group by department_id) as department_totals);
	
-- Find patients who have never booked an appointment
select patient_id,full_name
from patients
where patient_id not in
(select patient_id from appointments where patient_id is not null);    

-- Find invoices greater than the average invoice amount
select invoice_id, invoice_number, patient_id, total_amount
from invoices
where total_amount > 
(select avg(total_amount) from invoices)
order by total_amount desc;

-- Find the most expensive procedure in each department
select p.procedure_id, p.procedure_name, p.department_id, p.price
from procedures p
where p.price =
(select max(p2.price) from procedures p2 where p2.department_id = p.department_id);

-- Find medicines that have never been prescribed
select m.medicine_id, m.medicine_name
from medicines m
where not exists 
(select * from prescription_items pi where pi.medicine_id = m.medicine_id);


-- -----------------------------------------------------------------------------------------------------------------
-- Common Table Expressions (CTEs)
-- -----------------------------------------------------------------------------------------------------------------
-- Calculate the average medicine price and identify expensive medicines
with averageprice as (select avg(price) as avg_price from medicines)
select m.medicine_name, m.price, round(a.avg_price, 2) as average_price
from medicines m
cross join averageprice a
where m.price > a.avg_price
order by m.price desc;

-- Calculate the number of appointments per department
with departmentappointments as (select department_id, count(*) as total_appointments from appointments 
group by department_id)
select d.department_name, coalesce(da.total_appointments, 0) as total_appointments
from departments d
left join departmentappointments da on d.department_id = da.department_id
order by total_appointments desc;

-- Find the top 5 patients with the highest number of appointments
with averageprice as (select avg(price) as avg_price from medicines)
select m.medicine_name, m.price, round(a.avg_price, 2) as average_price
from medicines m
cross join averageprice a
where m.price > a.avg_price
order by m.price desc;

-- Calculate monthly invoice totals
with monthlyinvoices as 
(select date_format(invoice_date, '%Y-%m') as invoice_month,
        count(*) as total_invoices,
        sum(total_amount) as total_amount
from invoices
group by date_format(invoice_date, '%Y-%m'))
select invoice_month, total_invoices, total_amount
from monthlyinvoices
order by invoice_month;

-- Find patients with above-average admission duration
with admissionduration as 
(select admission_id, patient_id, datediff(discharge_date, admit_date) as stay_days
from admissions
where discharge_date is not null
and discharge_date >= admit_date),
averagestay as 
(select avg(stay_days) as avg_stay_days 
from admissionduration)
select p.patient_id, p.full_name, ad.admission_id, ad.stay_days, round(ast.avg_stay_days, 2) as average_stay_days
from admissionduration ad
join patients p on ad.patient_id = p.patient_id
cross join averagestay ast
where ad.stay_days > ast.avg_stay_days
order by ad.stay_days desc;

-- Rank all departments according to appointment volume.
with departmentsummary as 
(select d.department_id, d.department_name, count(a.appointment_id) as total_appointments
from departments d
left join appointments a on d.department_id = a.department_id
group by d.department_id, d.department_name)
select department_id, department_name, total_appointments,
dense_rank() over 
(order by total_appointments desc) as department_rank
from departmentsummary
order by department_rank, department_name;



-- -----------------------------------------------------------------------------------------------------------------
-- Window Functions
-- -----------------------------------------------------------------------------------------------------------------
-- ROW_NUMBER() 
-- -----------------------------------------------------------------------------------------------------------------
-- The three functions side by side on procedure prices
select procedure_name, price,
    row_number() over (order by price desc) as row_num,
    rank() over (order by price desc) as rnk,
    dense_rank() over (order by price desc) as dense_rnk
from procedures;


-- Number each patient's appointments
-- Assign a sequential number to each appointment for every patient, starting with their most recent appointment.
with patientappointments as 
   (select
        appointment_id,
        patient_id,
        appointment_date,
        row_number() over (partition by patient_id order by appointment_date) as appointment_number
    from appointments)
select
    appointment_id,
    patient_id,
    appointment_date,
    appointment_number
from patientappointments
order by patient_id, appointment_date;

-- Number every patient by registration order
select patient_id, full_name, registration_date,
row_number() over (order by registration_date, patient_id) as reg_order
from patients;

-- Remove duplicates: keep only the first row for each national ID
select * from 
   (select p.*, row_number() over (partition by national_id order by patient_id) as rn
    from patients p) as t
where rn = 1; 	



-- -----------------------------------------------------------------------------------------------------------------
-- RANK() 
-- -----------------------------------------------------------------------------------------------------------------
-- Rank departments by appointment count
-- Rank departments according to the number of appointments they receive, allowing ties.
with departmentcounts as 
    (select
        d.department_id,
        d.department_name,
        count(a.appointment_id) as total_appointments
    from departments d
    left join appointments a on d.department_id = a.department_id
    group by
        d.department_id,
        d.department_name)
select
    department_id,
    department_name,
    total_appointments,
    rank() over (order by total_appointments desc) as department_rank
from departmentcounts
order by department_rank;

-- Rank medicines by price inside each category
select category, medicine_name, price,
rank() over (partition by category order by price desc) as price_rank
from medicines;


-- -----------------------------------------------------------------------------------------------------------------
-- DENSE_RANK()
-- ----------------------------------------------------------------------------------------------------------------- 
-- Rank medicines by price
-- Rank medicines from highest to lowest price without gaps in the rankings when prices tie.
select
    medicine_id,
    medicine_name,
    price,
    dense_rank() over (order by price desc) as price_rank
from medicines
order by price_rank, medicine_name;

-- Top 3 most expensive medicines in every category
select * from 
(select category, medicine_name, price,
dense_rank() over (partition by category order by price desc) as price_rank
from medicines) as t
where price_rank <= 3
order by category, price_rank;


-- Find each patient's latest appointment
-- Return only the most recent appointment for each patient.
with rankedappointments as 
    (select
        appointment_id,
        patient_id,
        appointment_date,
        status_us,
        row_number() over 
        (partition by patient_id order by appointment_date desc, appointment_id desc) as rn
    from appointments)
select
    p.patient_id,
    p.full_name,
    ra.appointment_id,
    ra.appointment_date,
    ra.status_us
from rankedappointments ra
join patients p on ra.patient_id = p.patient_id
where ra.rn = 1
order by ra.appointment_date desc;



-- -----------------------------------------------------------------------------------------------------------------
-- Hospital-related analytical queries
-- -----------------------------------------------------------------------------------------------------------------
--  PATIENTS
-- -----------------------------------------------------------------------------------------------------------------
-- Find the top 10 patients with the highest number of appointments.
select p.patient_id, p.full_name, count(a.appointment_id) as total_appointments
from patients p
join appointments a on p.patient_id = a.patient_id
group by p.patient_id, p.full_name
order by total_appointments desc
limit 10; 

-- Age group distribution
select case
        when age < 18 then '0-17'
        when age < 36 then '18-35'
        when age < 60 then '36-59'
        else '60+'
    end as age_group,
    count(*) as total_patients
from (select timestampdiff(year, date_of_birth, curdate()) as age
    from patients) as t
group by age_group
order by min(age);

-- New registrations per month and cumulative total
with monthly as (
    select date_format(registration_date, '%Y-%m') as month,
		count(*) as new_patients
    from patients
    group by date_format(registration_date, '%Y-%m'))
select month, new_patients,
    sum(new_patients) over (order by month) as cumulative_patients
from monthly;

-- -----------------------------------------------------------------------------------------------------------------
-- APPOINTMENTS
-- -----------------------------------------------------------------------------------------------------------------
-- Age group distribution
select case
        when age < 18 then '0-17'
        when age < 36 then '18-35'
        when age < 61 then '36-60'
        else '60+'
    end as age_group,
    count(*) as total_patients
from (select timestampdiff(year, date_of_birth, curdate()) as age
    from patients) as t
group by age_group
order by min(age);

--  Top 3 cities by patient count (with rank)
select city, total_patients, 
dense_rank() over (order by total_patients desc) as city_rank
from (select city, count(*) as total_patients
    from patients
    group by city) as c
order by city_rank
limit 3;

-- -----------------------------------------------------------------------------------------------------------------
-- APPOINTMENTS
-- -----------------------------------------------------------------------------------------------------------------
-- Rank departments by number of appointments
select d.department_name, count(*) as total_appointments,
    rank() over (order by count(*) desc) as dept_rank
from appointments a
join departments d on a.department_id = d.department_id
group by d.department_name
order by dept_rank;

-- Busiest doctor inside each department
select department_name, doctor, total_appointments
from (select d.department_name, s.full_name as doctor, count(*) as total_appointments,
        row_number() over (partition by d.department_name order by count(*) desc) as rn
    from appointments a
    join staff s on a.doctor_id = s.staff_id
    join departments d
        on a.department_id = d.department_id
    group by d.department_name, s.staff_id, s.full_name) as t
where rn = 1
order by total_appointments desc;

-- Each patient's visit number (1st visit, 2nd visit, ...)
select patient_id, appointment_id, appointment_date,
    row_number() over (partition by patient_id
        order by appointment_date, appointment_id) as visit_number
from appointments;

-- Patients who returned: those with 2 or more visits
select patient_id, count(*) as visits,
    min(appointment_date) as first_visit,
    max(appointment_date) as last_visit
from appointments
group by patient_id
having count(*) >= 2
order by visits desc;


-- -----------------------------------------------------------------------------------------------------------------
-- ADMISSIONS
-- -----------------------------------------------------------------------------------------------------------------
--  Longest stays: top 5 by length of stay (ties share a rank)
select * from 
        (select p.full_name, ad.admit_date, ad.discharge_date,
        datediff(ad.discharge_date, ad.admit_date) as stay_days,
        dense_rank() over (order by datediff(ad.discharge_date, ad.admit_date) desc) as stay_rank
    from admissions ad
    join patients p on ad.patient_id = p.patient_id
    where ad.discharge_date is not null) as t
where stay_rank <= 5
order by stay_rank;


-- Current inpatients and how many days they have stayed so far
select p.full_name, r.room_type, ad.admit_date,
       datediff(curdate(), ad.admit_date) as days_admitted
from admissions ad
join patients p on ad.patient_id = p.patient_id
join rooms r on ad.room_id = r.room_id
where ad.status_us = 'Admitted'
order by days_admitted desc;

-- -----------------------------------------------------------------------------------------------------------------
-- LABORATORY TESTS
-- -----------------------------------------------------------------------------------------------------------------
-- Technician workload ranking (completed tests)
select s.full_name as technician,
       count(*) as tests_completed,
       dense_rank() over (order by count(*) desc) as workload_rank
from lab_order_items li
join staff s on li.technician_id = s.staff_id
where li.status_us = 'Completed'
group by s.staff_id, s.full_name
order by workload_rank;

-- Patients with the most lab tests
select p.full_name, count(*) as lab_tests
from lab_orders lo
join lab_order_items li on li.order_id = lo.order_id
join patients p on lo.patient_id = p.patient_id
group by p.patient_id, p.full_name
order by lab_tests desc
limit 10;


-- -----------------------------------------------------------------------------------------------------------------
-- INVOICES / BILLING
-- -----------------------------------------------------------------------------------------------------------------
-- Overall billing summary
select
    count(*) as total_invoices,
    round(sum(total_amount), 2) as total_billed,
    round(avg(total_amount), 2) as avg_invoice,
    min(total_amount) as lowest_invoice,
    max(total_amount) as highest_invoice
from invoices;

-- Outstanding amount by patient city
select p.city, round(sum(i.total_amount), 2) as outstanding
from invoices i
join patients p on i.patient_id = p.patient_id
where i.payment_status in ('Unpaid', 'Partial')
group by p.city
order by outstanding desc;

-- Revenue by payment mode
select
    payment_mode,
    count(*) as invoices,
    round(sum(total_amount), 2) as revenue
from invoices
group by payment_mode
order by revenue desc;


-- CROSS-TABLE PATIENT SUMMARY (patients + appointments + admissions + lab + prescriptions + invoices in one view)
with appt as (
    select patient_id, count(*) as appointments
    from appointments
    group by patient_id
),
adm as (
    select patient_id, count(*) as admissions
    from admissions
    group by patient_id
),
lab as (
    select patient_id, count(*) as lab_orders
    from lab_orders
    group by patient_id
),
rx as (
    select patient_id, count(*) as prescriptions
    from prescriptions
    group by patient_id
),
bill as (
    select patient_id, round(sum(total_amount), 2) as total_billed
    from invoices
    group by patient_id
)
select
    p.full_name,
    p.city,
    coalesce(a.appointments, 0) as appointments,
    coalesce(ad.admissions, 0) as admissions,
    coalesce(l.lab_orders, 0) as lab_orders,
    coalesce(r.prescriptions, 0) as prescriptions,
    coalesce(b.total_billed, 0) as total_billed,
    rank() over (order by coalesce(b.total_billed, 0) desc) as billing_rank
from patients p
left join appt a on p.patient_id = a.patient_id
left join adm ad on p.patient_id = ad.patient_id
left join lab l on p.patient_id = l.patient_id
left join rx r on p.patient_id = r.patient_id
left join bill b on p.patient_id = b.patient_id
order by billing_rank
limit 20;



-- -----------------------------------------------------------------------------------------------------------------
-- VIEWS 
-- -----------------------------------------------------------------------------------------------------------------
-- patient summary with age
create or replace view vw_patient_summary as
select
    p.patient_id,
    p.full_name,
    p.gender,
    p.city,
    p.blood_group,
    timestampdiff(year, p.date_of_birth, curdate()) as age,
    case
        when timestampdiff(year, p.date_of_birth, curdate()) < 18 then 'Child'
        when timestampdiff(year, p.date_of_birth, curdate()) < 60 then 'Adult'
        else 'Senior'
    end as age_group,
    p.registration_date
from patients p;


-- appointment details with patient, doctor and department names
create or replace view vw_appointment_details as
select
    a.appointment_id,
    a.appointment_date,
    p.full_name as patient_name,
    s.full_name as doctor_name,
    d.department_name,
    a.appointment_type,
    a.consultaion_type,
    a.patient_type,
    a.severity,
    a.status_us,
    a.diagnosis_notes
from appointments a
join patients p on a.patient_id = p.patient_id
join staff s on a.doctor_id = s.staff_id
join departments d on a.department_id = d.department_id;


-- doctor workload
create or replace view vw_doctor_workload as
select
    s.staff_id,
    s.full_name as doctor_name,
    d.department_name,
    count(a.appointment_id) as total_appointments,
    sum(case when a.status_us = 'Completed' then 1 else 0 end) as completed,
    sum(case when a.status_us = 'Cancelled' then 1 else 0 end) as cancelled
from staff s
join departments d on s.department_id = d.department_id
left join appointments a on a.doctor_id = s.staff_id
where s.roles = 'Doctor'
group by s.staff_id, s.full_name, d.department_name;


-- current inpatients with room details and days stayed so far
create or replace view vw_current_inpatients as
select
    ad.admission_id,
    p.full_name as patient_name,
    s.full_name as doctor_name,
    r.room_number,
    r.bed_number,
    r.room_type,
    ad.admit_date,
    datediff(curdate(), ad.admit_date) as days_stayed
from admissions ad
join patients p on ad.patient_id = p.patient_id
join staff s on ad.doctor_id = s.staff_id
join rooms r on ad.room_id = r.room_id
where ad.status_us = 'Admitted';


-- monthly revenue report
create or replace view vw_monthly_revenue as
select
    date_format(invoice_date, '%Y-%m') as month,
    count(*) as invoices,
    round(sum(total_amount), 2) as revenue,
    round(avg(total_amount), 2) as avg_invoice,
    round(sum(case when payment_status in ('Unpaid', 'Partial')
				   then total_amount else 0 end), 2) as outstanding
from invoices
group by date_format(invoice_date, '%Y-%m');


-- lab test usage
create or replace view vw_lab_test_usage as
select
    t.test_id,
    t.test_name,
    t.test_type,
    t.price,
    count(li.test_id) as times_ordered,
    count(li.test_id) * t.price as potential_revenue
from lab_tests t
left join lab_order_items li
    on li.test_id = t.test_id
group by t.test_id, t.test_name, t.test_type, t.price;


-- using the views

select * from vw_patient_summary
where age_group = 'Senior'
order by age desc;

select * from vw_doctor_workload
order by total_appointments desc;

select * from vw_current_inpatients
order by days_stayed desc;

select * from vw_monthly_revenue
order by month;


 
-- -----------------------------------------------------------------------------------------------------------------
   -- FUNCTIONS
-- -----------------------------------------------------------------------------------------------------------------
-- 2.1 age from date of birth   
delimiter //
drop function if exists fn_calc_age//
create function fn_calc_age(p_dob date)
returns int
deterministic
begin
    return timestampdiff(year, p_dob, curdate());
end //
delimiter ;

select
    full_name,
    fn_calc_age(date_of_birth) as age
from patients
limit 10;

-- Length of stay in days (uses today if still admitted)
delimiter //
drop function if exists fn_stay_days //
create function fn_stay_days(p_admit date, p_discharge date)
returns int
deterministic
begin
    return datediff(coalesce(p_discharge, curdate()), p_admit);
end //
delimiter ;

select
    admission_id,
    fn_stay_days(admit_date, discharge_date) as stay_days
from admissions
limit 10;


-- Total billed to a patient
delimiter //
drop function if exists fn_stay_days //
create function fn_stay_days(p_admit date, p_discharge date)
returns int
deterministic
begin
    return datediff(coalesce(p_discharge, curdate()), p_admit);
end //
delimiter ;

select
    patient_id,
    full_name,
    fn_patient_total_billed(patient_id) as total_billed
from patients
order by total_billed desc
limit 10;


-- Medicine stock label
delimiter //
drop function if exists fn_stock_status //
create function fn_stock_status(
    p_qty int,
    p_reorder int,
    p_expiry date
)
returns varchar(20)
deterministic
begin
    if p_expiry < curdate() then
        return 'Expired';
    elseif p_qty = 0 then
        return 'Out of stock';
    elseif p_qty <= p_reorder then
        return 'Low stock';
    else
        return 'In stock';
    end if;
end //
delimiter ;

select
    medicine_name,
    quantity,
    fn_stock_status(quantity, reorder_level, expiry_date) as stock_label
from medicines;



-- -----------------------------------------------------------------------------------------------------------------
   -- STORED PROCEDURES
-- -----------------------------------------------------------------------------------------------------------------
   
--  Full history of one patient (appointments, admissions, billing)
delimiter //
drop procedure if exists sp_patient_history //

create procedure sp_patient_history(in p_patient_id int)
begin
    select * from patients
    where patient_id = p_patient_id;

    select appointment_id, appointment_date, doctor_id, status_us, diagnosis_notes
    from appointments
    where patient_id = p_patient_id
    order by appointment_date desc;

    select admission_id, admit_date, discharge_date, status_us
    from admissions
    where patient_id = p_patient_id
    order by admit_date desc;

    select invoice_number, invoice_date, total_amount, payment_status
    from invoices
    where patient_id = p_patient_id
    order by invoice_date desc;
end //
delimiter ;



-- Appointments between two dates for a department
delimiter //
drop procedure if exists sp_appointments_by_period //

create procedure sp_appointments_by_period(
    in p_from date,
    in p_to date,
    in p_department_id int
)
begin
    select * from vw_appointment_details
    where appointment_date between p_from and p_to
      and (p_department_id is null
            or department_name = (select department_name from departments
                                   where department_id = p_department_id))
    order by appointment_date;
end //
delimiter ;


-- Revenue summary for a month (OUT parameters)
delimiter //
drop procedure if exists sp_monthly_revenue //

create procedure sp_monthly_revenue(
    in p_year int,
    in p_month int,
    out o_invoices int,
    out o_revenue decimal(12,2),
    out o_outstanding decimal(12,2)
)
begin
    select count(*), coalesce(sum(total_amount), 0),
        coalesce(sum(case when payment_status in ('Unpaid', 'Partial')
                          then total_amount end), 0)
    into o_invoices, o_revenue, o_outstanding
    from invoices
    where year(invoice_date) = p_year
      and month(invoice_date) = p_month;
end //
delimiter ;


-- Restock a medicine (with checks)
delimiter //
drop procedure if exists sp_restock_medicine //

create procedure sp_restock_medicine(in p_medicine_id int,in p_add_qty int)
begin
    if p_add_qty <= 0 then
        signal sqlstate '45000'
        set message_text = 'Restock quantity must be positive';
    end if;

    if not exists (select * from medicines where medicine_id = p_medicine_id) then
        signal sqlstate '45000'
        set message_text = 'Medicine not found';
    end if;

    update medicines
    set quantity = quantity + p_add_qty
    where medicine_id = p_medicine_id;

    select medicine_id, medicine_name, quantity
    from medicines
    where medicine_id = p_medicine_id;
end //
delimiter ;


-- Calling the procedures
call sp_patient_history(2);

call sp_appointments_by_period(
    '2026-01-01',
    '2026-06-30',
    null
);

call sp_monthly_revenue(2026, 1, @inv, @rev, @out);
select
    @inv as invoices,
    @rev as revenue,
    @out as outstanding;

call sp_restock_medicine(10, 50);



-- -----------------------------------------------------------------------------------------------------------------
   -- TRANSACTIONS
 -- -----------------------------------------------------------------------------------------------------------------
   
   -- Discharge a patient: close the admission and free the room together
delimiter //
drop procedure if exists sp_discharge_patient //

create procedure sp_discharge_patient(
    in p_admission_id int,
    in p_discharge_date date
)
begin
    declare v_room_id int;
    declare v_admit date;

    declare exit handler for sqlexception
    begin
        rollback;
        resignal;
    end;

    start transaction;

    select room_id, admit_date into v_room_id, v_admit
    from admissions
    where admission_id = p_admission_id
	  and status_us = 'Admitted' 
    for update;

    if v_room_id is null then
        signal sqlstate '45000'
        set message_text = 'Admission not found or already discharged';
    end if;

    if p_discharge_date < v_admit then
        signal sqlstate '45000'
        set message_text = 'Discharge date is before admit date';
    end if;

    update admissions
    set status_us = 'Discharged',
        discharge_date = p_discharge_date
    where admission_id = p_admission_id;

    update rooms
    set status_us = 'Available'
    where room_id = v_room_id;

    commit;
end //
delimiter ;



-- Record a payment: update invoice status safely
delimiter //
drop procedure if exists sp_mark_invoice_paid //

create procedure sp_mark_invoice_paid(
    in p_invoice_id int,
    in p_mode varchar(30)
)
begin
    declare v_status varchar(20);

    declare exit handler for sqlexception
    begin
        rollback;
        resignal;
    end;

    start transaction;

    select payment_status
    into v_status
    from invoices
    where invoice_id = p_invoice_id
    for update;

    if v_status is null then
        signal sqlstate '45000'
        set message_text = 'Invoice not found';
    elseif v_status = 'Paid' then
        signal sqlstate '45000'
        set message_text = 'Invoice is already paid';
    end if;

    update invoices
    set
        payment_status = 'Paid',
        payment_mode = p_mode
    where invoice_id = p_invoice_id;

    commit;
end //
delimiter ;



-- Plain transaction example with SAVEPOINT (test, then undo)
start transaction;

update medicines
set quantity = quantity - 10
where medicine_id = 1;

savepoint after_first_update;

update medicines
set quantity = quantity - 10
where medicine_id = 2;

rollback to savepoint after_first_update;

select
    medicine_id,
    quantity
from medicines
where medicine_id in (1, 2);

rollback;
-- use commit; instead of rollback to keep the change


-- -----------------------------------------------------------------------------------------------------------------
-- CONSTRAINTS
-- -----------------------------------------------------------------------------------------------------------------

-- CHECK constraints
alter table patients
    add constraint chk_patient_gender check (gender in ('Male', 'Female', 'Other')),
	add constraint chk_patient_dob    check (date_of_birth >= '1900-01-01'),
    add constraint chk_patient_weight check (weight_kg is null or weight_kg > 0),
    add constraint chk_patient_height check (height_cm is null or height_cm > 0);
    
alter table medicines
    add constraint chk_med_qty check (quantity >= 0),
    add constraint chk_med_price check (price >= 0),
    add constraint chk_med_reorder check (reorder_level >= 0);
    
alter table invoices
    add constraint chk_inv_total check (total_amount >= 0),
    add constraint chk_inv_discount check (discount >= 0),
    add constraint chk_inv_status check (payment_status in ('Paid', 'Unpaid', 'Partial'));
    
alter table admissions
    add constraint chk_adm_dates check (discharge_date is null or discharge_date >= admit_date);
    
alter table rooms
    add constraint chk_room_charge check (daily_charge >= 0);
    
alter table lab_tests
    add constraint chk_lab_price check (price >= 0);
    
    
-- Unique Constraints
alter table patients add constraint uq_patient_national_id unique (national_id);

-- Default Values
alter table appointments alter column status_us set default 'Waiting';

-- Indexes for faster reports (foreign key columns and common filters)
create index idx_appt_patient on appointments (patient_id);
create index idx_appt_doctor on appointments (doctor_id);
create index idx_appt_date on appointments (appointment_date);
create index idx_adm_patient on admissions (patient_id);
create index idx_inv_patient on invoices (patient_id);
create index idx_inv_date on invoices (invoice_date);


-- Trigger - Invoice Total Check
delimiter //
drop trigger if exists trg_invoice_total_check //

create trigger trg_invoice_total_check
before insert on invoices
for each row
begin
    if abs(new.total_amount -(new.sub_total + new.tax - new.discount)) > 0.01 
    then signal sqlstate '45000'
         set message_text = 'total_amount must equal sub_total + tax - discount';
    end if;
end //
delimiter ;


-- Trigger - Reduce Medicine Stock
delimiter //
drop trigger if exists trg_prescription_reduce_stock //

create trigger trg_prescription_reduce_stock
after insert on prescription_items
for each row
begin
    update medicines
    set quantity = quantity - new.quantity
    where medicine_id = new.medicine_id;
end //
delimiter ;




-- -----------------------------------------------------------------------------------------------------------------
-- FINAL VALIDATION SUMMARY  (every line should say PASS after the data cleaning)
-- -----------------------------------------------------------------------------------------------------------------
select check_name, rows_found, case when rows_found = 0 then 'PASS' else 'REVIEW' end as result
from (
    select 'Duplicate patient national_id' as check_name, count(*) as rows_found from (select national_id from patients group by national_id having count(*) > 1) t1
    union all select 'Duplicate patient e-mail', count(*) from (select email from patients group by email having count(*) > 1) t2
    union all select 'Duplicate invoice number', count(*) from (select invoice_number from invoices group by invoice_number having count(*) > 1) t3
    union all select 'Duplicate staff code', count(*) from (select staff_code from staff group by staff_code having count(*) > 1) t4
    union all select 'Duplicate appointment slot', count(*) from (select 1 from appointments group by patient_id, doctor_id, appointment_date, appointment_time having count(*) > 1) t5
    union all select 'Orphan appointments (patient / doctor / department)', count(*) from appointments a
        left join patients p on p.patient_id = a.patient_id left join staff s on s.staff_id = a.doctor_id left join departments d on d.department_id = a.department_id
        where p.patient_id is null or s.staff_id is null or d.department_id is null
    union all select 'Orphan admissions (patient / room)', count(*) from admissions ad
        left join patients p on p.patient_id = ad.patient_id left join rooms r on r.room_id = ad.room_id
        where p.patient_id is null or r.room_id is null
    union all select 'Orphan invoice items', count(*) from invoice_items ii left join invoices i on i.invoice_id = ii.invoice_id where i.invoice_id is null
    union all select 'Orphan prescription items', count(*) from prescription_items pi left join medicines m on m.medicine_id = pi.medicine_id where m.medicine_id is null
    union all select 'Orphan lab items (order / test)', count(*) from lab_order_items li
        left join lab_orders lo on lo.order_id = li.order_id left join lab_tests t on t.test_id = li.test_id
        where lo.order_id is null or t.test_id is null
    union all select 'Appointments booked with a non-doctor', count(*) from appointments a join staff s on s.staff_id = a.doctor_id where s.roles <> 'Doctor'
    union all select 'Discharge date before admit date', count(*) from admissions where discharge_date < admit_date
    union all select 'Discharged without discharge date', count(*) from admissions where status_us = 'Discharged' and discharge_date is null
    union all select 'Admitted but has discharge date', count(*) from admissions where status_us = 'Admitted' and discharge_date is not null
    union all select 'Invoice total <> sub_total + tax - discount', count(*) from invoices where abs(total_amount - (sub_total + tax - discount)) > 0.01
    union all select 'Invoice sub_total <> sum of its items', count(*) from invoices i join (select invoice_id, sum(total_price) as s from invoice_items group by invoice_id) x on x.invoice_id = i.invoice_id where abs(i.sub_total - x.s) > 0.01
    union all select 'Invoice item total <> quantity x unit price', count(*) from invoice_items where abs(total_price - quantity * unit_price) > 0.01
    union all select 'Negative price / quantity', count(*) from medicines where price < 0 or quantity < 0
    union all select 'Future date of birth', count(*) from patients where date_of_birth > curdate()
    union all select 'Visit before registration date', count(*) from appointments a join patients p on p.patient_id = a.patient_id where a.appointment_date < p.registration_date
    union all select 'Admission before registration date', count(*) from admissions ad join patients p on p.patient_id = ad.patient_id where ad.admit_date < p.registration_date
    union all select 'Medicine status does not match stock', count(*) from medicines where status_us <> case when quantity = 0 then 'Out of Stock' when quantity <= reorder_level then 'Low Stock' else 'Available' end
    union all select 'Occupied room marked Available', count(*) from rooms r where r.status_us = 'Available' and exists (select 1 from admissions ad where ad.room_id = r.room_id and ad.status_us = 'Admitted')
    union all select 'Completed lab test without result', count(*) from lab_order_items where status_us = 'Completed' and (result_value is null or completed_at is null or technician_id is null)
    union all select 'Vitals out of realistic range', count(*) from vitals where pulse not between 30 and 220 or spo2 not between 50 and 100 or temperature not between 90 and 110
) checks
order by result desc, check_name;


-- Row count of every table (compare with the Excel sheets)
select 'departments' as table_name, count(*) as table_rows from departments union all
select 'staff', count(*) from staff union all
select 'patients', count(*) from patients union all
select 'rooms', count(*) from rooms union all
select 'procedures', count(*) from procedures union all
select 'lab_tests', count(*) from lab_tests union all
select 'medicines', count(*) from medicines union all
select 'appointments', count(*) from appointments union all
select 'admissions', count(*) from admissions union all
select 'vitals', count(*) from vitals union all
select 'patient_procedures', count(*) from patient_procedures union all
select 'lab_orders', count(*) from lab_orders union all
select 'prescriptions', count(*) from prescriptions union all
select 'lab_order_items', count(*) from lab_order_items union all
select 'prescription_items', count(*) from prescription_items union all
select 'invoices', count(*) from invoices union all
select 'invoice_items', count(*) from invoice_items;
