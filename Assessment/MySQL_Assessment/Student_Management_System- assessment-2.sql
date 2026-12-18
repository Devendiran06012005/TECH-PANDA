create database college_db;
use college_db;
create table students
(student_id int primary key,
student_name varchar(50) not null,
course varchar(30),
marks int,
city varchar(30),
email varchar(30) unique,
admission_date date
);
INSERT INTO students VALUES 
(1, 'Arun', 'Python', 85, 'Chennai', 'arun@gmail.com', '2023-06-10'), 
(2, 'Priya', 'Data Science', 92, 'Bangalore', 'priya@gmail.com', '2023-07-15'), 
(3, 'Kumar', 'Python', 65, 'Chennai', 'kumar@gmail.com', '2022-08-20'), 
(4, 'Divya', 'SQL', 78, 'Mumbai', 'divya@gmail.com', '2023-06-25'), 
(5, 'Ravi', 'Data Science', 55, 'Chennai', 'ravi@gmail.com', '2024-01-10'), 
(6, 'Meena', 'SQL', 88, 'Bangalore', 'meena@gmail.com', '2022-09-12'), 
(7, 'Sanjay', 'Python', 95, 'Mumbai', 'sanjay@gmail.com', '2024-02-18'),
(8, 'Kavya', 'Data Science', 72, 'Chennai', 'kavya@gmail.com', '2023-11-05');
select*from students;
select student_name as Std_name, marks as Std_mark from students;
select distinct course from students;
select*from students where marks>80;
select*from students where marks between 60 and 90;
select*from students where city='Chennai' and marks>70;
select*from students where student_name like '%a';
select*from students where course in ('Python','SQL');
select*from students where city Not in ('Chennai');