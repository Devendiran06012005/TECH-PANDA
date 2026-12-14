create database dml_dql;
use dml_dql;
create table dml_dql_class(Ename char (20), roll_num bigint, age bigint, salary decimal(10,2))
insert into dml_dql_class values("Deva",1,21,80000.00);
insert into dml_dql_class values("Akshu",2,22,80000.00), 
("Mani",3,25,25621.00), ("Lokesh",4,18,65423.00), ("sathish",5,23,85000.00);
select *from dml_dql_class;
update dml_dql_class set Ename="Manikandan" where roll_num=3;
