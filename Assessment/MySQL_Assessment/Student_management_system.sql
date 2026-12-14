create database CollegeDB;
use CollegeDB;
create table Students (student_id int primary key, student_name varchar (20), age int, department varchar(20), city varchar (20));
insert into Students values (1, "Deva", 22, "B.com", "Chennai");
insert into Students values (2, "Mani", 23, "BCA", "Selam"), (3, "Akshya", 25, "BSE", "Thirupur"), (4, "Exaline", 21, "CSE", "Kallakurichi"),
(5, "Sathish", 28, "MBA", "Namakal");
select*from Students;
select student_name, department from Students;
select*from Students where department="CSE";
select distinct department from Students;
select student_name as S_name from Students;