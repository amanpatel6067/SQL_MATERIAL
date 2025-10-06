show databases;
use itvedant;


-- NOT NULL
create table Person(
id int NOT NULL,
name varchar(50) NOT NULL,
role varchar(50)
);

insert into Person(id,name,role)
values(1,"om","IT"),
(2,"rahul","HR");

select * from Person;
desc Person;

alter table Person modify role varchar(50) NOT NUll;



-- Unique contraint  
create table Person1(
id int unique,
email varchar(50) unique,
role varchar(50)
);

desc Person1;

insert into Person1
values(1,"test@gmail.com","IT"),
(2,"test1@gmail.com","HR");

insert into Person1(email,role)
values("test2@gmail.com","IT"),
("test3@gmail.com","HR");

select * from Person1;

delete from Person1 where id is NULL;

alter table Person1 modify id int NOT NULL;


-- Primary Key
create table Person2(
id int primary key,
email varchar(50),
role varchar(50)
);

alter table Person2 add name varchar(50) Not Null;
desc Person2;

insert into Person2 values
(1,"test@gmail.com","AL","Om"),
(2,"tes2t@gmail.com","DA","Rohan"),
(3,"test3@gmail.com","SE","Rahul"),
(4,"test3@gmail.com","HR","Pooja");

select * from Person2;


-- Foreign key
create table Orders(P_id int,
order_id int primary key,
amount float,
foreign key (P_id) references Person2(id)
);

desc orders;

insert into orders
values(1,1,130),
(1,2,100),
(2,3,150);

select * from orders;


-- Or composite key
CREATE TABLE StudentCourse (
    StudentID INT,
    CourseID INT,
    CONSTRAINT pk_StudentCourse PRIMARY KEY (StudentID, CourseID) 
);

create table Person3(
P_id int,
Order_id int,
constraint pk_Person3 Primary key (P_id,Order_id) -- or Primary key(P_id,Order_id)
);

desc Person3;

insert into Person3
values(1,1),
(2,3);

select * from Person3;



-- CHECK
create table Voters(
id int,
name varchar(50),
age int check (age>=18)
);

desc Voters;

insert into Voters
values(1,"Manasi",22),
(2,"Sayali",25);

select * from Voters;

insert into Voters
value(1,"Manasi",18);