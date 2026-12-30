# Joins
use learning;

create table departments(
dept_id int primary key,
dept_name varchar(50)
);
create table employees1(
emp_id int primary key,
emp_name varchar(50),
dept_id int
);
insert into departments values 
(1,'HR'),
(2,'Finance'),
(3,'IT'),
(4,'Marketing'),
(5,'Sales');
insert into employees1 values
(101,'Deva',1),
(102,'Akshu',2),
(103,'Exaline',3),
(104,'Mani',4),
(105,'Ragul',5),
(106,'Indhumathi',null),
(107,'Sathish',1);
select*from employees1;
select*from departments;

#INNER JOIN  -- inner join used to join both table using one same column Ex(dept_id)
select d.dept_name, e.emp_name from employees1 as e inner join departments as d on e.dept_id=d.dept_id;

#LEFT JOIN   -- left join used to print the left table and check the condition with right table
select d.dept_name, e.emp_name from departments as d left join employees1 as e on e.dept_id=d.dept_id;

#RIGHT JOIN  -- Right join used to print right table and check the condition with right table
select d.dept_name, e.emp_name from departments as d Right join employees1 as e on e.dept_id=d.dept_id;

#FULL JOIN  -- Full join used to show full table of both mysql can't use full join so we will use UNION for full join 
select d.dept_name, e.emp_name from departments as d left join employees1 as e on e.dept_id=d.dept_id union
select d.dept_name, e.emp_name from departments as d Right join employees1 as e on e.dept_id=d.dept_id;

#SELF JOIN   --Self join is used to check same table like emp_id with manager_id
create table staff(
staff_id int primary key,
staff_name varchar(20),
manager_id int
);
insert into staff values
(101,'Deva',null),
(102,'Akshu',101),
(103,'Mani',104),
(104,'Exaline',101),
(105,'Ragul',102),
(106,'Sathish',104);
select*from staff;

#SELF JOIN
select e.staff_name as Employee, m.staff_name as Manager from staff as e  left join staff as m on e.Manager_id=m.staff_id;

#Cross join  -- cross join returns every possible combination of rows from two tables
create table colors(
color_id int primary key,
color_name varchar(20)
);
insert into colors values
(1,'RED'),
(2,'Blue'),
(3,'white'),
(4,'Black');
create table size(
size_id int primary key,
size_name varchar(20)
);
insert into size values
(1,'S'),
(2,'L'),
(3,'XL'),
(4,'XXL');
select*from colors;
select*from size;
#CROSS JOIN
select c.color_name as Color, s.size_name as Size from colors as c cross join size as s;