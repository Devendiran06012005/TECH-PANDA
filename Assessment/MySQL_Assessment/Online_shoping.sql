create database Online_Shopping;
use Online_shopping;
create table Products(product_id varchar(20), product_name varchar(20), category varchar(20), price decimal (10.2), stock int);
insert into products values ("AB001", "Washing machine", "home appliances", 30000.00, 8),
("AB002", "Nonstick pan", "home appliances", 800.00, 15),
("AB003", "Air conditioner", "home appliances", 42000.00, 10),
("AB004", "Cricekt Bat", "Sports", 5000.00, 20),
("AB005", "Food ball", "Sports", 600.00, 35);
select*from Products;
select price from Products where price>1000.00;
update Products set price=32000.00 where product_id="AB001";
update Products set price=999.00 where product_id="AB004";
update Products set stock=18 where Product_id="AB005";
delete from Products where product_id="AB002";
select distinct category from Products;
select product_name as Product_Name from Products;