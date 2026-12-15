create database Filtering_data_shorting;
use Filtering_data_shorting;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    salary DECIMAL(10,2),
    city VARCHAR(30),
    joining_date DATE,
    email VARCHAR(100),
    mark int
);

insert into employees values(1,"Deva","Accounts",50000.00,"Chennai",'2026-10-01',null,55),
(2,"Mani","Marketing",45000.00,"Chennai",null,"mani@gmail.com",85),
(3,"Akshaya","HR",62500.00,"Vellore",'2025-10-01',"akshaya@gmail.com",98),
(4,"Exaline",null,68000.00,"Selam",'2025-06-01',"exaline@gmail.com",90),
(5,"Ragul","Production",28000.00,null,'2026-10-06',"ragul@gmail.com",52);

#where clause
select*from employees where salary=50000.00;
select*from employees where salary<50000.00;
select*from employees where salary>50000.00;
select*from employees where salary<=50000.00;
select*from employees where salary>=50000.00;
select*from employees where salary<>50000.00;
select*from employees where salary!=50000.00;

#Logical operator
select*from employees where salary=50000.00 and city='Chennai';
select*from employees where salary=50000.00 or city='Chennai';
select*from employees where not salary=50000.00;

#Between operator
select*from employees where mark between 55 and 90;

#in & notin
select*from employees where department in ('Accounts','Marketing');
select*from employees where department not in ('Accounts','Marketing');

#like, wild card
select*from employees where emp_name like "%a";
select*from employees where emp_name like "a%";
select*from employees where emp_name like "%de%";
select*from employees where emp_name like "____";
select*from employees where emp_name like "_e%";

#is null
select*from employees where joining_date is null;
select*from employees where joining_date is not null;

#sorting data # order by
select*from employees order by  emp_name asc;
select*from employees order by  emp_name desc;
select*from employees where city='Chennai' order by mark desc;