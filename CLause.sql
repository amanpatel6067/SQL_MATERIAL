show databases;
use itvedant;
show tables;

select * from orders;
select amount*100 as multiplication from orders;
select amount+order_id from orders;
select amount%100 from orders;


use world;

select count(distinct(countrycode)) from city;
select * from city where countrycode="ind" order by population desc limit 1 offset 1;
select * from city where countrycode="ind" order by population desc limit 1,1;
select * from city where countrycode="ind" order by population desc limit 1,2;
select * from city where countrycode="ind" order by population desc limit 2,1;







select distinct countrycode from city;
select sum(population) from city;
select sum(population) from city where countrycode in ("ind","usa");
select sum(population) from country where continent in ("asia");
select sum(population) as total_population from country where continent in ("europe");
select distinct countrycode from city where population>5000000;

select name, min(population) as min_population from city;
select name, min(population) as min_population from country;
select name, max(population) as max_population from city;
select name, max(population) as max_population from country;


-- Group by clause
select countrycode, sum(population) as total from city group by countrycode order by total desc;

select continent, sum(population) as total from country group by continent order by total desc;
select continent, sum(population) as total from country group by continent order by total desc limit 1,1; 
select continent, sum(population) as total from country group by continent having total>500000000;
desc country;
select continent, count(name) as count_of_city from country group by continent order by count_of_city desc;

select countrycode, sum(population) as total from city group by countrycode;

select * from city limit 2;

select countrycode, avg(population) as total from city group by countrycode;
