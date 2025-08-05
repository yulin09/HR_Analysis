select count(distinct empID) as totalactiveemp from employee_datas 
where EmployeeStatus = 'Active';

select count(distinct empID) as totalterminatedemp from employee_datas
where ExitDate is not null;

select * from employee_datas;

##calculate the number of termination and their reason
select TerminationType, EmployeeStatus, count(*) as num_employee,
	sum(count(*)) over (order by TerminationType, EmployeeStatus desc) as running_total
from employee_datas
where TerminationType != 'Unk'
group by TerminationType, EmployeeStatus;

SELECT DISTINCT LOWER(TerminationType) AS emp_status FROM employee_datas;
SELECT DISTINCT LOWER(`Performance Score`) AS perf_score FROM employee_datas;

##the number of employee who voluntary resigned when they meet the performance score
select  DepartmentType, Supervisor, count(*) as numof_employee
from(
	select empID, Supervisor, DepartmentType
    from employee_datas
    where lower(TerminationType) in ('resignation', 'voluntary')
		and lower(`Performance Score`) in ('fully meets', 'exceeds')
) as fiiltered_data
group by  Supervisor, DepartmentType
order by numof_employee desc;

select x.GenderCode, total_emp, stayed_emp, left_emp, round(left_emp/(total_emp)*100,2) as turnover_rate
FROM (
    SELECT GenderCode, COUNT(*) AS total_emp
    FROM employee_datas
    GROUP BY GenderCode
) x
inner join(
	select GenderCode, count(*) as stayed_emp
    from employee_datas
    where ExitDate is null
    group by GenderCode
) y
on (x.GenderCode = y.GenderCode)
inner join(
	select GenderCode, count(*) as left_emp
    from employee_datas
    where lower(TerminationType) in ('resignation', 'voluntary','Retirement')
		and lower(`Performance Score`) in ('fully meets', 'exceeds')
	group by GenderCode
) z
on (x.GenderCode = z.GenderCode)
##voluntary turnover(overall turnover)
union 
	select 'ALL'as GenderCode, total_overall_emp, total_stayed_emp, total_left_emp, 
    round((total_left_emp/total_overall_emp)*100,2) as overall_turnover
    from(
		select  count(*) as total_overall_emp
        from employee_datas)a
	cross join(
		select count(*) as total_stayed_emp
        from employee_datas
        where ExitDate is null) b

    cross join (
		select  count(*) as total_left_emp
        from employee_datas
        where lower(TerminationType) in ('resignation', 'voluntary','Retirement')
		and lower(`Performance Score`) in ('fully meets', 'exceeds'))c;

##involuntary turnoveer rate
select total_emp, inv_term_emp, round((inv_term_emp/total_emp)*100,2) as inv_turnover
	from (
		select count(*) as total_emp
        from employee_datas)a
	cross join (
		select count(*) as inv_term_emp
        from employee_datas
        where lower(TerminationType) in ('Involuntary'))b;

##voluntary
	select total_emp, term_emp, round((term_emp/total_emp)*100,2) as turnover
	from (
		select count(*) as total_emp
        from employee_datas)a
	cross join (
		select count(*) as term_emp
        from employee_datas
        where lower(TerminationType) in ('resignation', 'voluntary','Retirement')
        and lower(`Performance Score`) in ('fully meets', 'exceeds'))c;

