create database ShopManager;
use ShopManager;

create table Categories(
category_id int primary key,
category_name varchar(50) not null

);
create table Products(
product_id int,
product_name varchar(50) not null,
price decimal(16,2),
stock int,
category_id int ,
 foreign key (category_id) references Categories(category_id)
);
insert into  Categories
values
(1,'điện tử'),
(2,'thời trang');

insert into Products
values
(1,'iPhone 15',  25000000, 10,  1),
(2,'Samsung S23', 20000000, 5 ,  1),
(3,'Áo sơ mi nam', 500000, 50 ,  2),
(4,'Giày thể thao', 1200000, 20,  2);

update Products
set price = 26000000
where product_name = 'iphone 15';

update Products
set stock = stock + 10
where Categories = 'điện tử';

delete from  Products
where product_id = 4;

delete from  Products
where price < 1000000;

select* from Products;

select * from Products 
where stock > 15;




