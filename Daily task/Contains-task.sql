create database Constains_1;
use Constains_1;

# Primary key
create table Management ( Student_id int primary key , Std_name varchar(50), department varchar(50));
insert into Management values( 101, "Deva", "BCA"),(102, "Akshaya", "B.com");
select*from Management;

# Forigen key
create table Student (Std_id int primary key, Std_name varchar(50),department varchar(50));
create table marks (Std_id int, sub varchar(50), marks int, foreign key (std_id) references Student(Std_id));
drop table marks;
drop table Student;


#unique 
create table Unique_1 (id int primary key, St_name char (15),mark int unique);
insert into Unique_1 values( 101, "Deva", "55"),(102, "Akshaya", "65"),(103, "Mani", null);
select*from Unique_1;

#NOT NULL
create table Not_null_1 (id int primary key, St_name char (15),mark int unique, ph_no int not null);
insert into Not_null_1 values( 101, "Deva", "55",1234),(102, "Akshaya", "65",8547),(103, "Mani", 98,7896);
select*from Not_null_1;

# check 
create table check_1 (id int primary key, St_name char (15),mark int unique, ph_no int not null, age int check (age>=18));
insert into check_1 values( 101, "Deva", "55",1234,18),(102, "Akshaya", "65",8547,23),(103, "Mani", 98,7896,25);
select*from check_1;

#default
create table default_1 (id int primary key, St_name char (15),mark int unique, ph_no int not null, age int check (age>=18),
city varchar(50) default 'Chennai');
insert into default_1 (id,St_name,mark,ph_no,age) values( 101, "Deva", "55",1234,18),(102, "Akshaya", "65",8547,23),(103, "Mani", 98,7896,25);
select*from default_1;

# Auto increment 
create table Auto_increment_1 (id int auto_increment primary key, St_name char (15),mark int unique, ph_no int not null, age int check (age>=18),
city varchar(50) default 'Chennai');
insert into Auto_increment_1 (St_name,mark,ph_no,age) values("Deva", "55",1234,18),("Akshaya", "65",8547,23),("Mani", 98,7896,25);
select*from Auto_increment_1;





