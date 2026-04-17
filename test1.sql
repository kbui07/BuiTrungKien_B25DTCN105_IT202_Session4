create database ShopManager;
use ShopManager;

create table Categories (
	category_id int primary key auto_increment,
    category_name varchar(20) not null
);

create table Products (
	product_id int primary key auto_increment,
    product_name varchar(20) not null,
    price decimal(10,2) check (price>0),
    stock int check (stock >=0),
    category_id int,
    foreign key (category_id) references categories (category_id)
);

insert into categories (category_id, category_name)
values
(1, 'Điện tử'),
(2, 'Thời trang');

insert into products (product_id, product_name, price, stock, category_id)
values
(1, 'iPhone 15', 25000000, 10, 1),
(2, 'Samsung S23', 20000000, 5, 1),
(3, 'Áo sơ mi nam', 500000, 50, 2),
(4, 'Giày thể thao', 1200000, 20, 2);

update products
set price = 26000000
where product_id = 1;
update products
set stock = stock + 10
where category_id = 1;

delete from products
where product_id = 4;
delete from products
where price < 1000000;

select * from products;
select * from products
where stock > 15;
select * from products
where 1000000 < price < 25000000;
select * from products 
where stock > 0 and product_name != 'iPhone 15';
select * from products 
where price > 500000 and category_id != 1;
