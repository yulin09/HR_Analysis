-- Attrition (voluntary and involuntary termination)
select
	a.left_emp,
    a.start_emp,
    a.end_emp,
    round(a.left_emp / ((a.start_emp + a.end_emp) / 2), 2) as attrition
from(
	select
-- 1. left employee in year 2023
	(select count(*)
    from employee_datas
    where ExitDate between '2023-01-01' and '2023-12-31') as left_emp,

-- 2. active employee before 2023
	(select count(*)
    from employee_datas
    where StartDate < '2023-01-01'
		and (ExitDate is null or ExitDate>= '2023-01-01')) as start_emp,

-- 3. active employee at the end of 2023
	(select count(*)
    from employee_datas
    where StartDate<'2024-01-01'
		and (ExitDate is null or ExitDate>='2023-12-31')) as end_emp
) as a;

-- Turnover
select 
	t.left_emp,
    t.start_emp,
    t.end_emp,
    round(t.left_emp / ((t.start_emp+t.end_emp) /2),2) as turnover

from(
	select
    #1. left voluntary employee
    (select count(*)
    from employee_datas
    where (Exitdate between ' 2023-01-01' and ' 2023-12-31')
    and lower (TerminationType) in ('resignation', 'voluntary', 'retirement')
    ) as left_emp,
    #2.active employee before 2023
    (select count(*)
    from employee_datas
    where Startdate < '2023-01-01' 
		and (Exitdate is null or Exitdate>= ' 2023-01-01')
    )as start_emp,
    #3.active employee at the end of 2023
    (select count(*)
    from employee_datas
    where Startdate < '2024-01-01' 
		and (Exitdate is null or Exitdate>= '2023-12-31')
    )as end_emp

)as t;


-- Retention
select 
    r.start_emp,
    r.end_emp,
    round(r.start_emp/r.end_emp,2) as retention

from(
	select
    #1.active employee before 2023
    (select count(*)
    from employee_datas
    where Startdate < '2023-01-01' 
		and (Exitdate is null or Exitdate>= ' 2023-01-01')
    )as start_emp,
    #2.active employee at the end of 2023
    (select count(*)
    from employee_datas
    where Startdate < '2024-01-01' 
		and (Exitdate is null or Exitdate>= '2023-12-31')
    )as end_emp

)as r;

select*from employee_datas;
select distinct(Status) from recruitment_data;
select*from training_and_development_data;
-- New hires
select count(*) as new_hire
from recruitment_data
where `Status` = 'Offered'
	and ApplicationDate between '2023-01-01' and '2023-12-31';
	
-- Tenure
#1. tenure for each employee (in days)
select 
	empId,
    Startdate,
    datediff('2023-12-31', Startdate) tenure_days
from employee_datas
where Exitdate is null;

#2. avg tenure days for all employee
select
    round(avg(datediff('2023-12-31', Startdate))/365,2) as avg_tenure
from employee_datas
where Exitdate is null;

-- active employee by gender
select GenderCode, count(*) 
from employee_datas
where Exitdate is null
group by GenderCode;

-- active employee by department
select DepartmentType, count(*)
from employee_datas
where Exitdate is null
group by DepartmentType;

-- turnover by department
select `Performance Score`, count(*) as emp_perf
from employee_datas
where Exitdate is null
group by `Performance Score`;
