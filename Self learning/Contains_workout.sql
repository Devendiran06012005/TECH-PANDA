create database Election_commission_report;
use Election_commission_report;

#Primary key, Foreign Key, Unique, Check, default, Not null & Auto_increment

Create table New_registration ( S_no int primary key auto_increment, Apl_Name varchar(20), Apl_age int check (Apl_age>=18), Apl_Mob bigint not null,
 Apl_Aadhar bigint unique, State_name varchar(20) default 'Tamil Nadu');

insert into New_registration (Apl_name,Apl_age,Apl_mob,Apl_Aadhar) values("Deva",25,9361849561,451278957458),("Akshaya",23,4598745689,459687458212),
("Mani",22,9173586214,965412549632),("Lokesh",18,3578194856,638749521489),("Lakshmi",26,4596321478,783652494587),("Sathish",19,9183647982,967425634152),
("Ragul",22,7458963214,742563248954),("Peppin",30,5647895123,458796214536),("Arumugam",23,9674859652,417896523674),("Indhumathi",22,4625789631,415293824157),
("Mythily",20,7896458216,785641786352);
select*from New_registration;
update New_registration set State_name="Andhra pradesh" where S_no=7;

create table Id_issued (S_no int primary key auto_increment, Apl_name varchar(20), Apl_status bigint, foreign key (S_no) references New_registration (S_no));
insert into Id_issued (Apl_name,Apl_status) values ("Deva","Yes"),("Mani","Yes"),("Akshaya","Yes"),("Ragul","Yes"),("Mythily","Yes"),
("Peppin","Yes"),("Arumugam","Yes");
alter table Id_issued modify Apl_status varchar(20);
select*from Id_issued;
update New_registration set State_name="Karnataka" where S_no=10;
update New_registration set State_name="Bihar" where S_no=4;