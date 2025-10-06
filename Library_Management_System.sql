show databases;
create database LibraryManagement;
use LibraryManagement;

-- Create Books Table
CREATE TABLE Books (
book_id INT PRIMARY KEY,
title VARCHAR(255),
author VARCHAR(255),
genre VARCHAR(100),
publication_year INT,
available_copies INT
);

-- Create Members Table
CREATE TABLE Members (
member_id INT PRIMARY KEY,
first_name VARCHAR(100),
last_name VARCHAR(100),
email VARCHAR(150),
phone VARCHAR(15)
);

-- Create Loans Table
CREATE TABLE Loans (
loan_id INT PRIMARY KEY,
member_id INT,
book_id INT,
loan_date DATE,
due_date DATE,
returned BOOLEAN,
FOREIGN KEY (member_id) REFERENCES Members(member_id),
FOREIGN KEY (book_id) REFERENCES Books(book_id)
);

-- Sample Data Insertion Queries
-- Books Table
INSERT INTO Books VALUES
(1, 'The Silent Patient', 'Alex Michaelides', 'Mystery', 2019, 3),
(2, 'Midnight’s Children', 'Salman Rushdie', 'Fiction', 1981, 10),
(3, 'The White Tiger', 'Aravind Adiga', 'Drama', 2008, 5),
(4, 'Gone Girl', 'Gillian Flynn', 'Mystery', 2012, 2),
(5, 'A Suitable Boy', 'Vikram Seth', 'Romance', 1993, 6);

-- Members Table
INSERT INTO Members VALUES
(101, 'Aarav', 'Sharma', 'aarav.sharma@example.com', '9876543210'),
(102, 'Isha', 'Patel', 'isha.patel@example.com', '9876543211'),
(103, 'Rahul', 'Mehta', 'rahul.mehta@example.com', '9876543212'),
(104, 'Sneha', 'Reddy', 'sneha.reddy@example.com', '9876543213'),
(105, 'Vikram', 'Singh', 'vikram.singh@example.com', '9876543214');
-- Loans Table
insert into loans values
(201, 101, 1, '2025-07-01', '2025-07-15', FALSE),
(202, 102, 2, '2025-07-03', '2025-07-17', TRUE),
(203, 103, 4, '2025-07-05', '2025-07-19', FALSE),
(204, 101, 3, '2025-07-10', '2025-07-24', TRUE),
(205, 104, 5, '2025-07-12', '2025-07-26', FALSE);


-- 1. Retrieve all books in the "Mystery" genre.
select title from books where genre = 'Mystery';

-- 2. List all members who have borrowed books currently overdue.
select * from loans;
select * from members;
select m.first_name, m.last_name 
from members m
join loans l on m.member_id=l.member_id
where l.returned = 0;

-- 3. Calculate the total number of books borrowed by each member.
select m.member_id, concat(m.first_name," ",m.last_name) as Name, count(l.book_id) as Number_of_books
from members m
join loans l on m.member_id = l.member_id
group by l.member_id, Name;

-- 4. Update the loan status for a specific book when it is returned.
select * from loans;
update loans
set returned = True
where loan_id = 201;

-- 5. Identify books with low availability (less than 5 copies left).
select * from books;
select title,available_copies from books
where available_copies < 5;

-- 6. Retrieve the names of members who have borrowed books authored by a specific author.
select distinct concat(m.first_name," ",m.last_name) as Name
from members m
join loans l on m.member_id = l.member_id
join books b on l.book_id = b.book_id
where b.author = 'Vikram Seth';

-- 7. List the most borrowed books along with the number of times they have been borrowed.
select * from loans;
select * from books;
select b.title, count(l.book_id) as Count_of_borrowed_books
from books b
join loans l on b.book_id = l.book_id
group by l.book_id
order by Count_of_borrowed_books desc
limit 5;


-- 8. Find the member who has the highest number of overdue books.
select * from loans;
select concat(m.first_name," ",m.last_name) as Name
from members m
join loans l on m.member_id = l.member_id
where l.due_date < CURDATE() AND l.returned = 0
group by l.member_id
order by count(m.member_id) desc limit 1;

-- 9. Retrieve the total number of active loans (books not yet returned).
select * from loans;
select loan_id, count(book_id) as active_loans
from loans
where returned = '0';
	
-- 10.Calculate the average loan duration (in days) for all returned books.
select book_id, avg(datediff(loan_date,due_date)) as avg_loan_duration from loans
where returned = '1';