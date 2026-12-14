Create database employee_information;
use employee_information;
create table Employees (emp_id varchar(20), emp_name varchar(20), department varchar(15), Salary decimal (10.2), City varchar(20));
insert into Employees values("A001", "Manikandan S", "HR", 25000.00, "Vellore");
insert into Employees values("A002", "Ragul S", "Accounts", 21500.00, "Chennai"),("A003", "Peppin C", "Production", 30000.00, "Selam"),
("A004", "Indhumathi S", "HR", 26000.00, "Chennai"),("A005", "Sathish S", "Accounts", 35000.00, "Namakal");
select *from Employees;
select Salary from Employees where Salary>25000;
select department from Employees where department="HR";
update Employees set salary=45000 where emp_id="A001";
update Employees set City="Karur" where emp_id="A004";
select distinct department from Employees;
select emp_name as Employee_Name from Employees;