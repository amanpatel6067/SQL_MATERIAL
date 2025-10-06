show databases;

use itvedant;
create table test(id int, name varchar(50));
insert into test values (1,"manasi"),(2,"sayali");
select * from test;

 create table test1(id int, name varchar(50));
 insert into test1 select * from test where id=1;
 select * from test1;
 insert into test1 select * from test;
 
 drop table test1;
 
 