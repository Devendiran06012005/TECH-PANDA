# Daily assessment 1
create database Employees;
use Employees;
create table employee 
(S_no int, 
E_name char(20),
E_salary decimal(10.0),
E_dept char(20));
insert into employee values (1,'Deva',35000.00,'HR'),
(2,'Akshaya',40000.00,'Accounts'),(3,'Mani',28000.00,'production'),
(4,'Exaline',39000.00,'Accounts'),(5,'Ragul',28000.00,'IT'),
(6,'Ragul',31000.00,'HR');
select*from employee where E_dept='Accounts' and E_salary>35000;
select*from employee where E_dept='HR' and E_salary>31000;
select*from employee where not E_dept='Accounts';
select*from employee where E_name like '%a';
select*from employee where E_name like '_k';
select*from employee where E_name like 'E%';
