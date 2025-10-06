create database functions;
use functions;

create table employees (
id int auto_increment primary key,
name varchar(50),
department varchar(50),
email varchar(100)
);

insert into employees (name, department, email) values
('Alice Johnson', 'Sales', 'aliice.johnson@example.com'),
('Bob Smith', 'Marketing', 'bob.smith@example.com'),
('Charlie Brown', 'IT', 'charlie.brown@example.com'),
('David Willians', 'HR', 'david.willians@example.com');

insert into employees (name, department, email) values
('Soham', 'Ito', 'soham@example.com');

select * from employees;

select name, LENGTH(name) AS name_length FROM employees;

select name, UPPER(name) AS name_uppercase, LOWER(name) AS name_lowecase FROM employees;


-- first and last characters
select name, LEFT(name, 6) AS first_six_letters from employees;
 
select department, RIGHT(department, 3) AS last_three_letters from employees;

select email, SUBSTRING_INDEX(email, '@',1) as domain_name from employees;
select email, SUBSTRING_INDEX(email, '@',-1) as domain_name from employees;

select email, INSTR(email, '.') AS dot_position from employees;

select name, department, REPLACE(department, 'Marketing', 'Digitial Marketing') AS updated_department from employees;

select name, TRIM(name) AS trimmed_name from employees; -- removes starting and ending spaces
select trim(" om");

select CONCAT(name, " ", department) AS employee_info from employees;
select CONCAT(name, " ","Yadav") AS employee_info from employees;

select name, REVERSE(name) AS reversed_name from employees;

select * from employees;



--  math function

create table product (
	id int auto_increment primary key,
    name varchar(50),
    price decimal(10,2),
    quantity int
);

desc product;

insert into product (name, price, quantity) values
('Laptop', 750.50, 5),
('Smartphone', 499.99, 10),
('Table', 299.49, 8),
('Smartwatch', 199.99, 15);

insert into product (name, price, quantity) values
('Smartphone', 499.99, 10),
('Table', 299.49, 8),
('Smartwatch', 199.99, 15);

select * from product;

select name, price, (price + 500) AS sum_with_500 from product;

select name, price, ABS(price-500) AS price_difference from product;

select name, price, CEIL(price) AS ceil_price, FLOOR(price) AS floor_price from product;

select name, price, ROUND(price) AS round_price, CEIL(price) AS ceil_price from product;

select name, price, SQRT(price) AS sqrt_price from product;

select name, price, POWER(price,2) AS square_of_price from product;
select power(10,2);

select RAND() AS random_number; -- give random number from the range of 0 to 1

select mod(10,3) as reminder;
select name, price, MOD(10,3) AS remainder from product;
select name, price, MOD(price,3) AS remainder from product; 


-- date function

create table orders (
	id int auto_increment primary key,
    customer_name varchar(50),
    order_date DATE,
    delivery_date DATE
);

insert into orders (customer_name, order_date, delivery_date) values
('Alice', '2024-02-01', '2024-02-07'),
('Bob', '2024-02-03', '2024-02-10'),
('Charlie', '2024-02-07', '2024-02-12'),
('David', '2024-02-07', '2024-02-15');

select * from orders;

select now() as current_datetime;  -- select current date as currect_date 

-- asked in exam/interview
select order_date, YEAR(order_date) as year, MONTH(order_date) AS month, DAY(order_date) AS day from orders;

select order_date, year(order_date) as year from orders;
select order_date, dayname(order_date) as day_name from orders;
select order_date, dayofyear(order_date) as day_of_year from orders;
select order_date, date_add(order_date, interval 7 day) as new_date from orders;
select order_date, date_add(order_date, interval 1 month) as new_date from orders;
select order_date, date_sub(order_date, interval 3 day) as new_date from orders;
select order_date, date_format(order_date, '%M %D %Y') as formatted_date from orders;
select order_date, last_day(order_date) as last_day_of_month from orders;

