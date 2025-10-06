-- Case Study 7: Online Food Delivery System 

show databases;
create database fooddelivery;
use fooddelivery;

create table restaurant(
restaurant_id int Primary Key,
restaurant_name varchar(100),
cuisine_type varchar(100),
address varchar(100),
phone varchar(15)
);

create table MenuItems(
item_id int Primary Key,
restaurant_id int, 
item varchar(100),
description text,
price decimal(10,2),
Foreign Key (restaurant_id) references restaurant(restaurant_id)
);

create table Orders(
order_id int Primary Key,
item_id int,
customer_name varchar(100),
delivery_address varchar(100),
order_date  date,
Total_amount decimal(15,2),
Foreign Key (item_id) references MenuItems(item_id)
);

INSERT INTO restaurant (restaurant_id, restaurant_name, cuisine_type, address, phone) VALUES
(1, 'Ambika Food', 'Indian', '123 MG Road, Mumbai', '9876543210'),
(2, 'Sushi World', 'Japanese', '456 FC Road, Pune', '9123456780'),
(3, 'Pizza Planet', 'Italian', '789 JM Road, Delhi', '9988776655');


INSERT INTO MenuItems (item_id, restaurant_id, item, description, price) VALUES
(1, 1, 'Paneer Butter Masala', 'Rich and creamy tomato-based curry with paneer.', 250.00),
(2, 1, 'Veg Biryani', 'Aromatic rice dish with vegetables and spices.', 180.00),
(3, 2, 'California Roll', 'Sushi roll with crab meat, avocado, and cucumber.', 320.00),
(4, 2, 'Tempura Udon', 'Thick udon noodles in broth served with tempura.', 400.00),
(5, 3, 'Margherita Pizza', 'Classic pizza with cheese, tomato, and basil.', 299.00),
(6, 3, 'Garlic Bread', 'Toasted bread with garlic and butter.', 99.00);


INSERT INTO Orders (order_id, item_id, customer_name, delivery_address, order_date, Total_amount) VALUES
(1, 1, 'Ravi Kumar', 'A-101, Andheri East, Mumbai', '2025-08-05', 250.00),
(2, 3, 'Sneha Mehta', 'Flat 202, Kothrud, Pune', '2025-05-06', 320.00),
(3, 5, 'Amit Sharma', 'House 55, Connaught Place, Delhi', '2025-02-06', 299.00),
(4, 2, 'Priya Nair', 'B-12, Bandra West, Mumbai', '2025-08-04', 180.00),
(5, 6, 'Karan Joshi', 'C-77, Vashi, Navi Mumbai', '2025-03-03', 99.00);



-- 1. Retrieve all restaurants offering Italian cuisine. 
select restaurant_name from restaurant where cuisine_type = 'Indian';

-- 2. List all menu items with prices for a specific restaurant. 
select r.restaurant_name, m.item, m.price from MenuItems m
join restaurant r on m.restaurant_id=r.restaurant_id
where r.restaurant_name='Ambika Food';

-- 3. Calculate the total revenue generated from orders placed in the last month. 
select * from orders;

select monthname(order_date) as Month, sum(total_amount) as total_revenue
from orders
group by month(order_date)
order by month(order_date) desc limit 1;

-- 4. Update the description of a specific menu item. 
select * from menuitems;

update menuitems
set description='rich & creamy curry made with paneer, spices, onions, tomatoes, cashews and butter'
where item_id=1;


-- 5.Identify the top-selling menu items based on the number of orders. 
select m.item as Top_Selling_Menu_Item from menuitems m
join orders o on m.item_id = o.item_id
group by m.item
order by count(o.item_id) desc limit 1;

-- 6. Retrieve the list of orders delivered to a specific address. 
select * from orders;
select  order_id, customer_name, delivery_address  from orders
where delivery_address like '%Mumbai';

-- 7. Find the restaurant with the highest total revenue.
select * from orders;
select r.restaurant_name, sum(o.total_amount) as total_revenue
from restaurant r
join menuitems m on r.restaurant_id = m.restaurant_id
join orders o on m.item_id = o.item_id
group by r.restaurant_name
order by total_revenue desc limit 1;


-- 8. List the average order amount for each restaurant. 
select r.restaurant_name, avg(o.total_amount) as average_order_amount
from restaurant r
join menuitems m on r.restaurant_id = m.restaurant_id
join orders o on m.item_id = o.item_id
group by r.restaurant_name
order by average_order_amount desc;

-- 9. Retrieve the total number of orders placed by each customer.
select * from orders;
select customer_name, count(order_id) as number_of_orders
from orders
group by customer_name
order by number_of_orders;
