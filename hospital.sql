CREATE DATABASE hospital_data;
USE hospital_data;

SELECT * FROM HOSPITAL ;
SELECT age, gender FROM hospital;
SELECT AGE, gender FROM hospital order by age desc;

alter table hospital add column patient_name varchar(20);
alter table hospital rename column patient_name to patient;
alter table hospital drop column patient;
alter table hospital add column Age_Category varchar(20);

SELECT AGE, outcome FROM hospital WHERE AGE > 20 AND outcome = 'recovered';
SELECT outcome FROM hospital WHERE outcome  IN ('stable', 'Recovered');
SELECT outcome FROM hospital WHERE outcome  NOT IN  ('stable');
SELECT gender FROM hospital WHERE gender like '%e';
SELECT disease FROM hospital WHERE Disease like '%e'; 
 

SELECT AGE FROM hospital WHERE AGE>20 ORDER BY AGE DESC;
SELECT AGE, gender, satisfaction FROM hospital WHERE satisfaction < 5 ORDER BY satisfaction asc;
SELECT AGE, gender, readmission FROM hospital WHERE AGE > 20 ORDER BY age DESC limit 4 offset 5;


select sum(cost) from hospital;
select avg(age) from hospital;
select gender, avg(age) from hospital group by gender;

select gender, sum(cost) from hospital 
group by gender having sum(cost) > 20000;

select outcome, count(satisfaction) from hospital group by outcome 
having count(satisfaction) > 2 
order by count(satisfaction) asc limit 7;  

select gender, count(length_of_stay) from hospital 
group by gender 
having count(length_of_stay) limit 2 offset 1;

select outcome, sum(cost) from hospital 
group by Outcome 
having sum(cost) 
like 'R%' order by sum(cost) desc limit 1s;


UPDATE hospital set Age_Category = 'Teenager' where age <= 20;
Update hospital set Age_Category = 'senior' where age >= 40;
update hospital set Age_Category = 'adult' where age >20 and age<40;

UPDATE hospital set age_category = CASE 
WHEN age <=20 THEN 'Teenager'
WHEN age >=40 THEN 'Senior'
WHEN age >20 and age <40 THEN 'Adult'
END;
