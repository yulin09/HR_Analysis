-- turnover by department
select 
	a.DepartmentType,
	a.start_emp, 
	b.end_emp, 
    c.left_emp,
    round(c.left_emp/(a.start_emp+b.end_emp)/2,2) as turnover_bydepartment
from 
    #1. start_emp before 2023
    (select DepartmentType,count(*) as start_emp
    from employee_datas
    where Startdate<'2023-01-01'
    and (Exitdate is null or Exitdate>= '2023-12-31')
    group by DepartmentType
    ) a
join 
    #2. emp after 2023
    (select DepartmentType, count(*) as end_emp
    from employee_datas
    where Startdate<'2023-12-31'
    and (Exitdate is null or exitdate >='2023-12-31')
    group by DepartmentType
    )b
    on a.DepartmentType=b.DepartmentType
left join
    #left employee during 2023
    (select DepartmentType, count(*) as left_emp
    from employee_datas
    where Exitdate between '2023-01-01' and '2023-12-31'
    and lower (TerminationType) in ('resignation', 'voluntary', 'retirement')
    group by DepartmentType
    ) c
    on a.DepartmentType=c.DepartmentType;

-- trurnover by gender
select
	a.GenderCode,
    a.start_emp,
    b.end_emp,
    c.left_emp,
    round(c.left_emp / ((start_emp+end_emp)/2),2) as turnover_gender

from
	#1. employee before 2023
	(select GenderCode, count(*) as start_emp
    from employee_datas
    where Startdate < '2023-01-01'
    and Exitdate is null
    group by GenderCode) a
join
	#2. employee after 2023
    (select GenderCode, count(*) as end_emp
    from employee_datas
    where Startdate < '2023-12-31'
    and Exitdate is null
    group by GenderCode) b
    on a.GenderCode = b.GenderCode
cross join
	#3. employee left ebtween 2023-2024
    (select GenderCode, count(*) as left_emp
    from employee_datas
    where Exitdate  between '2023-01-01'and '2023-12-31'
	and lower (TerminationType) in ('resignation', 'voluntary', 'retirement')
    group by GenderCode)c
    on a.GenderCode = c.GenderCode;

-- Turnover by Types
select
	c.TerminationType,
    active_emp.start_emp,
    active_emp.end_emp,
    c.left_emp,
    round(c.left_emp /  ((active_emp.start_emp+active_emp.end_emp)/2),2)as turnover_termtype
from 
	#3. employee left in 2023
    (select TerminationType, count(*) as left_emp
    from employee_datas
    where Exitdate between '2023-01-01'and '2023-12-31'
    and lower (TerminationType) in ('resignation', 'voluntary', 'retirement')
    group by TerminationType) c,
    
    (select
    (select count(*)
    from employee_datas
    where Startdate<'2023-01-01'
    and Exitdate is null
    )as start_emp,
    (select count(*)
    from employee_datas
    where Startdate<'2023-12-31'
    and Exitdate is null) as end_emp
    ) active_emp;
	