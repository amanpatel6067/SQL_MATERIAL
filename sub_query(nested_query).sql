use joins;

create table customers1 (
c_id int primary key,
c_name varchar(100)
);

create table orders1 (
o_id int primary key,
c_id int,
p_id int,
foreign key (c_id) references customers1(c_id)
);

create table products (
p_id int primary key,
product_name varchar(100)
);

insert into customers1 values
(1,'Rohit'),
(2,'Rohan'),
(3,'Om'),
(4,'Omkar');
select * from customers1;

insert into products values
(10,'Laptop'),
(20,'Tablet');
select * from products;

insert into orders1 values
(100,1,10),
(101,2,20);
select * from orders1;

select customers1.c_name, orders1.o_id, products.product_name
from customers1
inner join orders1 on customers1.c_id = orders1.c_id
inner join products on orders1._id = products.p_id;

-- sub-query / nested query

select c_name 
from customers1
where c_id in (
 select c_id from orders1
); 

-- create category table
create table categories (
category_id int primary key auto_increment,
category_name varchar(100) not null
);

insert into categories (category_name) values
('Electronics'),
('Books'),
('Clothing'),
('Home Goods');

-- create the products table
create table products1 (
p_id int primary key auto_increment,
p_name varchar(100) not null,
price decimal(10,2) not null,
category_id int,
foreign key (category_id) references categories(category_id)
);

--  Insert sample data into Products
INSERT INTO Products1 (p_name, price, category_id) VALUES
('Laptop', 1200.00, 1),
('Smartphone', 800.00, 1),
('Headphones', 150.00, 1),
('The Great Gatsby', 15.99, 2),
('1984', 12.50, 2),
('T-Shirt', 25.00, 3),
('Jeans', 60.00, 3),
('Coffee Maker', 75.00, 4),
('Blender', 90.00, 4),
('Mystery Novel', 10.00, 2),
('Smartwatch', 300.00, 1);

select * from products1;

select p_name, price from products1 order by price desc limit 1;

select p_name, price from products1
where price = (select max(price) from products1);