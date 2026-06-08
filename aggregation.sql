create database inward;
use inward;
create table shopping(product_id int auto_increment  primary key,product_name varchar(20),price float);
insert into shopping (product_name,price) values ('laptop',15000),
('mobile',12000),('printer',20000),('pc',28000);
select*from shopping;
select max(price) as HIGHEST_PRICE from shopping;
select min(price) as lowest_price from shopping;
select product_name,count(*) as total_product from shopping group by product_name;
select product_name,price from shopping WHERE price = (select max(price)from shopping) or price = (select min(price)from shopping); 