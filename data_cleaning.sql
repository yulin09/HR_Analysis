
select * from employee_datas;
select * from employee_engagement_survey_data;
select * from recruitment_data;
select * from training_and_development_data;

select ExitDate from employee_datas
where ExitDate is null;
##check if the empy row is null or not
SELECT ExitDate, LENGTH(ExitDate) AS len
FROM employee_datas
WHERE EmployeeStatus = 'Active';

#change len 0 to null
update employee_datas
set ExitDate = null
where ExitDate = '' or trim(ExitDate) = '';


##turn employeestatus to terminated if exitdate is not null
update employee_datas
set EmployeeStatus = 'Terminated'
where ExitDate is null
	and EmployeeStatus = 'Active';
    

select * from employee_datas;

##find null
select * from employee_datas
where FirstName is null and LastName is null;

##delete null
delete from employee_datas
where FirstName is null and LastName is null;

##find duplicate
select FirstName, LastName, count(*)
from employee_datas
group by FirstName, LastName
having count(*) >1;
