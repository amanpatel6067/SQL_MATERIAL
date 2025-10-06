use itvedant;
show tables;
create table student1 (id int Primary Key, name varchar(40), marks int);

insert into student1 (id,name,marks)
values(1,'om',92),
(2,'omkar',87),
(3,'rahul',67),
(4,'david',50),
(5,'rohit',30);

select id,name,marks,
	CASE
		WHEN marks>=90 THEN 'A'
        WHEN marks>=75 THEN 'B'
        WHEN marks>=60 THEN 'C'
        WHEN marks>=40 THEN 'D'
        ELSE 'F'
	END AS grade
from student1;

select * from student1;

alter table student1 add column status varchar(10);

set sql_safe_updates=0;


-- update with case statements 
update student1
set status = 
	case
		when marks>=90 then 'Topper'
        when marks>=75 then 'Excellent'
        when marks>=60 then 'Good'
        when marks>=40 then 'Average'
        else 'Fail'
	end;

select id,name,marks
from student1
order by
	case status
		when 'Topper' then 1
        when 'Excellent' then 2
        when 'Good' then 3
        when 'Average' then 4
        else 6
	end;


create table sales(
id int primary key,
employee varchar(50),
region varchar(20),
amount int
);

insert into sales
values(1,'Arav','East',1000),
(2,'Bhavan','East',800),
(3,'Chirag','West',1200),
(4,'Divya','West',900),
(5,'Isha','East',800),
(6,'Farhan','West',900),
(7,'Akash','East',600),
(8,'Akshay','West',1000)
;

select * from sales;

-- ROW_NUMBER - Rank employee per region by amount
select employee,region,amount,
ROW_NUMBER() OVER (partition by region order by amount desc) as row_num
from sales;

-- rank() vs dense_rank() - see ranking with and withount gaps
SELECT employee, region, amount,
	RANK() OVER (PARTITION BY region ORDER BY amount DESC) AS rank1,
	DENSE_RANK() OVER (PARTITION BY region ORDER BY amount DESC) AS dense_rank1
FROM sales;


-- sum() - Running total per region
select employee,region,amount,
SUM(amount) OVER (PARTITION BY region ORDER BY amount) AS running_total
from sales;
 
select employee,region,amount,
SUM(amount) OVER (ORDER BY amount) AS running_total
from sales;

--  LAG() - Shows previous employee's data
SELECT employee,region,amount,
LAG(amount) OVER (PARTITION BY region ORDER BY amount) AS previous_amount
FROM sales;