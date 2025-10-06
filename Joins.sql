-- Joins in SQL
create database joins;
use joins;

create table branch1_employees (
emp_id int,
name varchar(100)
);

create table branch2_employees (
emp_id int,
name varchar(100)
);

insert into branch1_employees values
(1, 'Amit'),
(2, 'Priya'),
(3, 'Rauhl');

insert into branch2_employees values
(4, 'Sneha'),
(5, 'Amit'),
(6, 'Kiran');


select name from branch1_employees
union
select name from branch2_employees;

select name from branch1_employees
union all
select name from branch2_employees;

create table departments (
dept_id int,
dept_name varchar(100)
);

create table employees (
emp_id int,
emp_name varchar(100),
dept_id int
);

insert into departments (dept_id, Dept_name) values
(1,"HR"),
(2,"Engineering"),
(3,"Marketing"),
(4,"Finance");
select * from departments;

insert into employees (emp_id, emp_name, dept_id) values
(101,"Amit",1),
(102,"Priya",2),
(103,"Rahul",1),
(104,"Sneha",3),
(105,"Kiran",Null);
select * from employees;

select employees.emp_name, departments.dept_name from departments
inner join employees on employees.dept_id = departments.dept_id;

select e.emp_name, d.dept_name from departments as d
inner join employees as e on e.dept_id = d.dept_id;

select * from departments
inner join employees on employees.dept_id = departments.dept_id;

-- left join
select * from departments as d
left join employees as e on e.dept_id = d.dept_id;

select * from employees as e
left join departments as d on d.dept_id = e.dept_id;

-- right join
select * from departments as d
right join employees as e on e.dept_id = d.dept_id;

select * from employees as e
right join departments as d on d.dept_id = e.dept_id;

-- full join
select * from departments as d
left join employees as e on e.dept_id = d.dept_id
union
select * from departments as d
right join employees as e on e.dept_id = d.dept_id;

--  self join
create table employee_self (
emp_id int,
name varchar(100),
manager_id int
);

insert into employee_self values
(1,'Amit',null),
(2,'Priya',1),
(3,'Rahul',1),
(4,'Sneha',2),
(5,'Kiran',2);

select e.name as employee_name, m.name as manager
from employee_self as e
left join employee_self as m on e.manager_id = m.emp_id;