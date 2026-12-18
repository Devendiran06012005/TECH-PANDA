create database company_db;
use company_db;

create table employees (emp_id int, 
emp_name varchar(50),
departmrnt varchar(50),
salary decimal(10.2),
city varchar(20),
joinong_date date);
INSERT INTO employees VALUES 
(1, 'Arun', 'IT', 45000, 'Chennai', '2023-01-15'), 
(2, 'Priya', 'HR', 35000, 'Bangalore', '2022-06-20'), 
(3, 'Kumar', 'IT', 60000, 'Chennai', '2021-03-10'), 
(4, 'Divya', 'Finance', 50000, 'Mumbai', '2023-08-12'), 
(5, 'Ravi', 'HR', 30000, 'Chennai', '2024-02-18'), 
(6, 'Meena', 'Finance', 55000, 'Bangalore', '2022-11-25'),
(7, 'Sanjay', 'IT', 70000, 'Mumbai', '2020-05-14'), 
(8, 'Kavya', 'Sales', 40000, 'Chennai', '2024-01-05');
select*from employees;
select emp_name as 'E_name', salary as 'E_salary' from employees;
select distinct departmrnt as Emp_dept from employees;
select salary from employees where salary>40000;
select*from employees where departmrnt='IT' and salary>45000;
select*from employees where city in ('Chennai', 'Banglore', 'Mumbai');
select*from employees where emp_name like 'A%';
select*from employees where salary between 30000 and 60000;
select*from employees where salary order by salary desc;
select count(*) as Total_emp from employees;
select sum(salary) as Total_salary from employees;
select max(salary) as Max_salary from employees;
select Min(salary) as Min_salary from employees;
select Avg(salary) as Avg_salary from employees;
select departmrnt, count(*) as Tot_emp from employees group by departmrnt;
select departmrnt, avg(salary) as Avg_salary from employees group by departmrnt having avg(salary)>40000;
select upper(emp_name) as E_name from employees;
select emp_name, length(emp_name) as E_name from employees group by emp_name;
select current_date() as Cur_date, current_timestamp() as Cur_time;
select emp_name, datediff(current_date(),joinong_date) as Emp_workingday from employees;