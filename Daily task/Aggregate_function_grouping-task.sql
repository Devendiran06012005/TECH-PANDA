use practice;

create table Employees
(S_no int auto_increment primary key, 
E_name varchar(20),
Reg_no varchar(20),
E_mob bigint,
E_salary decimal(10.2),
E_dept varchar(20),
E_city varchar(20) default'Chennai');
insert into Employees (E_name,Reg_no,E_mob,E_salary,E_dept) values
('Deva', 'AB001',9658741254,54000.00,'HR'),('Akshaya', 'AB002',9394865798,84000.00,'Accounts'),
('Mani', 'AB003',7485962314,38000.00,'Marketing'),('Exaline', 'AB004',9647851236,50000.00,'Accounts'),
('Ragul', 'AB005',7394862541,45000.00,'HR'),('Indhumathi', 'AB006',7481924368,42000.00,'Production'),
('Mythily', 'AB007',9185763248,30000.00,'Marketing'),('Sathish', 'AB008',9782468156,35500.00,'Production'),
('Peppin', 'AB009',7185964523,30000.00,'Production'),('Karthik', 'AB010',9684637851,20000.00,'Production');
select*from Employees;
update Employees set E_city='Vellore' where Reg_no='AB003';
update Employees set E_city='Vellore' where Reg_no='AB008';
update Employees set E_city='Selam' where Reg_no='AB005';
#Aggregate function
select count(*) as Table_count from employees;
select min(E_salary) as Min_salary from employees;
select max(E_salary) as Max_salary from employees;
select avg(E_salary) as Avg_salary from employees;
select sum(E_salary) as Sum_salary from employees where E_city='Vellore';
#Group by
select E_dept, Max(E_Salary) as Max_salary from employees group by E_dept;
select E_city, count(E_dept) as Department from employees group by E_city;
select E_dept, min(E_salary) as min_salary from employees group by E_dept;
select E_dept, sum(E_salary) as Sum_salary from employees group by E_dept;
select E_dept, avg(E_salary) as Avg_salary from employees group by E_dept;
#Having
select E_city, max(E_salary) as Max_salary from employees group by E_city having max(E_salary)>40000;
select E_dept, count(*) as Employee_count from employees group by E_dept having count(E_dept)>1;
select E_dept, min(E_salary) as Min_salary from employees group by E_dept having min(E_salary)>35000;
select E_city, sum(E_salary) as Sum_Salary from employees group by E_city having sum(E_salary)<>35500;
select E_dept, avg(E_salary) as Employee_salary from employees group by E_dept having avg(E_salary)>1;