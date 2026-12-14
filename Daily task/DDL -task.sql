create database Trip_plan;
use trip_plan;
#DDL

create table trip_plan(plas char(20), bud bigint,num_o_days varchar(25),way_o_tran varchar(25), food char(10));
select*from Team_out_plass;
desc Team_out_plass;
alter table placess add num_o_per bigint;
alter table Team_out_plass add num_o bigint;
alter table placess modify plas char(25);
alter table placess rename column plas to place;
alter table placess drop food;
rename table placess to Team_out_plass;
drop table Trip_plan;
show tables;
insert into Team_out_plass (place, bud, num_o_days, way_o_tran, num_o_per) 
values ('Ooty', 10000, 3, 'car', 2);
