#Create database
create database gst_filing_sheet;
use gst_filing_sheet;

#DDL
create table gst_filing_2026 (S_no int, filing_agent varchar(20),sales_agent varchar(20), Trade_Name varchar(50),Mob_num bigint,
E_mail varchar(30), F_date date, T_date date, Gst_num varchar(15));
alter table gst_filing_2026 add pan_num varchar(10);
alter table gst_filing_2026 add Mob_num_2 bigint;
alter table gst_filing_2026 drop column Mob_num_2;
alter table gst_filing_2026 rename column Trade_name to Bussiness_name;
alter table gst_filing_2026 rename column Bussiness_name to Business_name;
alter table gst_filing_2026 modify S_no bigint;
alter table gst_filing_2026 drop column pan_num;

#DML
insert into gst_filing_2026 values (1, 'Devendiran M', 'Yuvan', 'Machan_s spot', 9361849560, 'devandiranm8@gmail.com', '2026-12-31', '2027-11-30', '33ABCDE1234F1Z5'),
(2, 'Lokeshwaran M', 'Imman', 'Sri Lakshmi Stores', 1458796523, 'royal@gmail.com', '2026-01-31', '2026-12-31', '27CDEFG3456H1Z7'),
(3, 'Akshya M', 'Jeeva', 'see food stal', 7896541254, 'arun@gmail.com', '2026-10-31', '2027-09-30', '33ABCDE1234F1Z5'),
(4, 'Lokeshwaran M', 'Imman', 'Sri Lakshmi Stores', 1458796523, 'royal@gail.com', '2026-01-31', '2026-12-31', '27CDEFG3456H1Z7'),
(5, 'Exaline M', 'Janu', 'Chennai Mobiles', 4587962145, 'chennaimobiles@gmail.com', '2025-01-31', '2026-12-31', '07DEFGH4567J1Z8'),
(6, 'Indhumathi S', 'Thiru', 'Green Mart', 6541589745, 'greenmart@gmail.com', '2027-01-31', '2027-12-31', '09EFGHI5678K1Z9'),
(7, 'Sathish S', 'Jeeva', 'Star Electronics', 8621496785, 'star@gmail.com', '2025-07-20','2026-06-19', '36FGHIJ6789L1Z2'),
(8, 'Peppin T', 'Ganesh', 'Kumar Agencies', 9652148796, 'kumar@gmail.com', '2026-03-01', '2027-02-28', '32GHIJK7890M1Z3'),
(9, 'Arumugam A', 'Surya', 'Blue Sky Enterprises', 3641257894, 'bluesky@gmail.com', '2025-06-01', '2026-05-31', '24HIJKL8901N1Z4'),
(10, 'Mythily D', 'Madhu', 'Metro Hardware', 4578963214, 'metro@gmail.com', '2026-09-01', '2027-08-31', '19IJKLM9012P1Z5'),
(11, 'Ragul S', 'Sakthi', 'Sun Rise Exports', 9856214785, 'sunrise@gmail.com', '2026-02-01', '2027-01-31', '06JKLMN0123Q1Z6');
update gst_filing_2026 set filing_agent='Manikandan S', Sales_agent='Salma', Business_name='Manikandan & co', Mob_num=6345879658,
Gst_num='33ABCDE1234F1Z5' where S_no=2;
update gst_filing_2026 set filing_agent='Babu S' where S_no=3;

#DQL
select*from gst_filing_2026;
select filing_agent from gst_filing_2026;
desc gst_filing_2026;

#aliases
select filing_agent as fil_agent from gst_filing_2026; #with alias
select filing_agent FIL_AGENT from gst_filing_2026;  #without alias

#distinct
select distinct Business_name from gst_filing_2026;