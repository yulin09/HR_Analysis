#exit safe mode
SET SQL_SAFE_UPDATES = 0;

##EmployeesDatas column EmpID is null, and EmployeesData column is null except EmpID
##Join column empID on Employees_data into empID on Employees_Datas

##create temp table and set rownumber where empID is null
SET @row := 0;
CREATE TEMPORARY TABLE t1 AS
SELECT empID, (@row := @row + 1) AS rn
FROM employee_datas
WHERE empID IS NULL;

##create temp table and set rownumber wherre empID is not null
SET @row := 0;
CREATE TEMPORARY TABLE t2 AS
SELECT empID, (@row := @row + 1) AS rn
FROM employee_data
WHERE empID IS NOT NULL;

#add temp row number column to employees_datas
ALTER TABLE employee_datas ADD COLUMN temp_rn INT;

SET @row := 0;
UPDATE employee_datas
SET temp_rn = (@row := @row + 1);

#perform update using join
UPDATE employee_datas d
JOIN t1 ON d.temp_rn = t1.rn
JOIN t2 ON t1.rn = t2.rn
SET d.empID = t2.empID
WHERE d.empID IS NULL;

##clean temp_rn
ALTER TABLE employee_datas DROP COLUMN temp_rn;


##CHANGE COLUMN STARTDATE AND EXITDATE FROM STRING TO DATE TABLE EMPLOYEE_DATAS
##add temp colum
alter table employee_datas
add column startdate_emp date,
add column exitdate_emp date;

#convert string to date
update employee_datas
set startdate_emp = str_to_date(Startdate, '%d-%b-%y'),
	exitdate_emp = str_to_date(Exitdate, '%d-%b-%y');
    
#drop original column
alter table employee_datas
drop column Startdate,
drop column Exitdate;

#rename column
alter table employee_datas
change column startdate_emp Startdate date,
change column exitdate_emp Exitdate date;

#reorder column
alter table employee_datas
modify column Startdate date after Lastname,
modify column Exitdate date after Startdate;

##CHANGE STRING TO DATE IN APPLICATION DATE FROM RECRUITMENT TABLE\
#1. add new table
alter table recruitment_data
add column ApplicationDate date;
#2. convert string to int
update recruitment_data
set ApplicationDate = str_to_date(`Application Date`, '%d-%b-%y');
#3.delete colum string
alter table recruitment_data
drop column `Application Date`;
#4.reorder column
alter table recruitment_data
modify column ApplicationDate date after `Applicant ID`



