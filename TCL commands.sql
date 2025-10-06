create database tcl;

use tcl;

create table Products(
ID int auto_increment primary key,
Name varchar(100) Not null,
Category varchar(255),
Price decimal(10,2),
Stock int
);
show tables;

desc Products;

Insert into Products (Name, Category, Price, Stock) values
('Laptop','Electronics',799.99,50),
('Smartphone','Electronics',599.99,150),
('Shoes','Fashion',49.99,200),
('Headphones','Electronics',89.99,80),
('T-shirt','Fashion',19.99,300);

select * from Products;

set sql_safe_updates = 0;

delete from Products where Name = 'Laptop';

start transaction;
select * from Products;
delete from Products where Name = "Shoes";
rollback;  -- Undo the records, after rollback, this command will automatically commit the transaction; 
select * from Products;

start transaction;
update products set name = 'abc' where id = 4;
update products set stock = 90 where id = 4;
select * from products;

savepoint first_savepoint; -- partial changes 
insert into products (name, category, price, stock)
values ("Apple","Electronics",4567,25);

select * from products;
rollback to first_savepoint;
select * from products;
rollback;
select * from products;

