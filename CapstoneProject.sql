create database cabbooking;

use cabbooking;
-- Customers Table
create table Customers (
 customer_id int primary key,
 name varchar(100),
 email varchar(100),
 registration_date date
);

-- Drivers Table
create table Drivers (
 driver_id int primary key,
 name varchar(100),
 phone varchar(15),
 licence_no varchar(20)
);

-- Cabs Table
create table Cabs (
 cab_id int primary key,
 vehicle_no varchar(20),
 cab_type varchar(20),
 driver_id int,
 foreign key (driver_id) references Drivers(driver_id)
);

-- Booking Table
create table Bookings (
 booking_id int primary key,
 customer_id int,
 cab_id int,
 driver_id int,
 booking_time datetime,
 pickup_location varchar(100),
 dropoff_location varchar(100),
 status varchar(20),   -- 'Completed', 'Cancelled', 'Ongoing'
 cancellation_reason varchar(100),
 foreign key (customer_id) references Customers(customer_id),
 foreign key (cab_id) references Cabs(cab_id),
 foreign key (driver_id) references Drivers(driver_id)
);

-- TripDetails table
create table TripDetails (
 trip_id int primary key,
 booking_id int,
 trip_start_time datetime,
 trip_end_time datetime,
 distance_km decimal(6,2),
 fare decimal(10,2),
 foreign key (booking_id) references Bookings(booking_id)
);

-- Feedback Table

create table Feedback (
 feedback_id int primary key,
 booking_id int,
 rating decimal(2,1),
 comments varchar(255),
 feedback_time datetime,
 foreign key (booking_id) references Bookings(booking_id)
);

INSERT INTO Customers VALUES
  (1, 'Anjali Sharma', 'anjali.sharma@email.com', '2024-01-10'),
  (2, 'Rohit Verma', 'rohit.verma@email.com', '2024-01-15'),
  (3, 'Priya Singh', 'priya.singh@email.com', '2024-02-02'),
  (4, 'Amit Patel', 'amit.patel@email.com', '2024-02-12'),
  (5, 'Sneha Iyer', 'sneha.iyer@email.com', '2024-03-01');
 
  INSERT INTO Drivers VALUES
  (101, 'Sunil Kumar', '9000000001', 'DL202001'),
  (102, 'Seema Reddy', '9000000002', 'DL202002'),
  (103, 'Rajesh Yadav', '9000000003', 'DL202003'),
  (104, 'Rakesh Nair', '9000000004', 'DL202004'),
  (105, 'Meena Sharma', '9000000005', 'DL202005');
 
  INSERT INTO Cabs VALUES
  (201, 'MH01AB1234', 'Sedan', 101),
  (202, 'DL01BC2345', 'SUV', 102),
  (203, 'KA01DE3456', 'Sedan', 103),
  (204, 'GJ01FG4567', 'Hatchback', 104),
  (205, 'TN01HI5678', 'SUV', 105);
 
INSERT INTO Bookings VALUES
  (301, 1, 201, 101, '2025-07-28 09:00:00', 'Connaught Place', 'Airport', 'Completed', NULL),
  (302, 2, 202, 102, '2025-07-29 13:30:00', 'MG Road', 'Cyber City', 'Cancelled', 'Changed plans'),
  (303, 3, 202, 102, '2025-07-29 18:00:00', 'Home', 'Market', 'Completed', NULL),
  (304, 5, 203, 103, '2025-07-30 09:45:00', 'Powai', 'Thane', 'Completed', NULL),
  (305, 4, 204, 104, '2025-07-30 11:00:00', 'Gandhinagar', 'Ahmedabad', 'Completed', NULL);

INSERT INTO TripDetails VALUES
  (401, 301, '2025-07-28 09:10:00', '2025-07-28 09:50:00', 18.5, 450.00),
  (402, 303, '2025-07-29 18:05:00', '2025-07-29 18:20:00', 4.2, 120.00),
  (403, 304, '2025-07-30 09:55:00', '2025-07-30 10:45:00', 22.0, 500.00),
  (404, 305, '2025-07-30 11:05:00', '2025-07-30 11:55:00', 25.7, 630.00);


INSERT INTO Feedback VALUES
  (501, 301, 4.2, 'Smooth ride!', '2025-07-28 10:00:00'),
  (502, 303, 2.8, 'Driver was late', '2025-07-29 18:25:00'),
  (503, 304, 5.0, 'Excellent service', '2025-07-30 10:50:00'),
  (504, 305, 3.0, 'Cab was not clean', '2025-07-30 12:00:00');

select * from Bookings;
select * from Feedback;
select * from Customers;
select * from Drivers;
select * from Cabs;

-- Easy Questions
-- 1. List all customers who have at least one completed booking.
select distinct c.customer_id, c.name 
from customers  c
join bookings b on c.customer_id = b.customer_id
where b.status = 'completed';

-- 2. Show all feedback with a rating below 4.
select f.feedback_id, c.name as Customer, f.rating, f.comments
from feedback f
join bookings b on f.booking_id = b.booking_id
join customers c on b.customer_id = c.customer_id
where f.rating < 4;

-- 3. Find the total fare paid in completed bookings by each customer.
select c.customer_id, c.name, sum(t.fare) as Total_fare
from customers c
join bookings b on c.customer_id = b.customer_id
join tripdetails t on t.booking_id = t.booking_id
where b.status = 'completed'
group by c.customer_id, c.name;

-- 4. List all drivers' names and their assigned cab numbers.
select d.name as driver_names, c.cab_id, c.vehicle_no as cab_number from drivers as d
join cabs as c on d.driver_id = c.driver_id;

-- Medium Questions
-- 5. Which cab type has generated the highest revenue so far?
select c.cab_type, sum(t.fare) as total_revenue
from cabs c
join bookings b on c.cab_id = b.cab_id
join tripdetails t on b.booking_id = t.booking_id
where b.status = 'completed'
group by c.cab_type
order by total_revenue desc
limit 1;

-- 6. For each pickup location, what is the average trip distance?
select b.pickup_location, avg(t.distance_km) as Average_distance
from boookings b
join tripdetails t on b.booking_id = t.booking_id
where b.status = 'completed'
group by b.pickup_location;

-- 7. Which driver has received the lowest average feedback rating? 
select d.driver_id, d.name, avg(f.rating) as avg_rating
FROM Drivers d
JOIN Bookings b ON d.driver_id = b.driver_id
JOIN Feedback f ON b.booking_id = f.booking_id
GROUP BY d.driver_id, d.name
ORDER BY avg_rating ASC
LIMIT 1;

-- 8. Find all customers whose last booking was cancelled.
SELECT c.customer_id, c.name
FROM Customers c
JOIN Bookings b ON c.customer_id = b.customer_id
WHERE b.booking_time = (
   SELECT MAX(b2.booking_time)
   FROM Bookings b2
   WHERE b2.customer_id = c.customer_id
)
AND b.status = 'Cancelled';
