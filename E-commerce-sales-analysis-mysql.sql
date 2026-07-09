create database ecommerce_db;
use ecommerce_db;
create table customer(customer_id int primary key,customer_name varchar(50),gender varchar(10),
email varchar(100),phone_number varchar(15),
city varchar(50),signup_date date);
create table products(product_id int primary key,product_name varchar(50),category varchar(50),price decimal);
create table orders(order_id int primary key,customer_id int,order_date date,order_status varchar(20),
foreign key (customer_id) references customer(customer_id));
create table order_items(order_item_id int primary key,
order_id int,product_id int,quantity int check(quantity>0) ,unit_price decimal(10,2) not null check(unit_price>0),
foreign key (order_id) references orders(order_id),
foreign key(product_id) references products(product_id));

insert into customer values(1, "rahul","male","rahul@gmail.com",12345,"chennai","2026-01-22");
insert into customer values(2,"kumar","male","kumar@gmail.com",123465,"selam","2025-04-23");
insert into customer values(3,"sai","male","sai@gmail.com",123465,"kottai","2025-04-22");
insert into customer values(4,"kumari","female","kumari@gmail.com",1234657,"palani","2025-04-26");
insert into customer values(5,"kumaran","male","kumaran@gmail.com",12346578,"thiruchy","2025-04-28");
insert into customer values(6,"pragthiya","female","pragthiya@gmail.com",12346598,"tirunallveli","2025-04-20");
insert into customer values(7,"lakshmi","female","lakshmi@gmail.com",12346005,"kumbakkonam","2025-04-22");
insert into customer values(8,"madhu","female","madhu@gmail.com",12346085,"chennai","2025-04-24");
insert into customer values(9,"kumar raja","male","kumar raja@gmail.com",12348065,"selam","2025-04-25");
insert into customer values(10,"raja","male","raja@gmail.com",12346765,"madurai","2025-04-27");


select * from customer;


INSERT INTO products VALUES
(101,'Laptop','Electronics',55000.00),
(102,'Mobile','Electronics',25000.00),
(103,'Headphones','Electronics',2000.00),
(104,'Keyboard','Electronics',1500.00),
(105,'Mouse','Electronics',800.00),
(106,'Smart Watch','Electronics',4500.00),
(107,'T-Shirt','Fashion',700.00),
(108,'Shoes','Fashion',2500.00),
(109,'Backpack','Accessories',1200.00),
(110,'Speaker','Electronics',3000.00);

INSERT INTO orders VALUES
(1001,1,'2026-01-22','Delivered'),
(1002,2,'2026-01-23','Pending'),
(1003,3,'2026-01-24','Delivered'),
(1004,4,'2026-01-25','Cancelled'),
(1005,5,'2026-01-26','Delivered'),
(1006,6,'2026-01-27','Pending'),
(1007,7,'2026-01-28','Delivered'),
(1008,8,'2026-01-29','Delivered'),
(1009,9,'2026-01-30','Cancelled'),
(1010,10,'2026-01-31','Delivered');


INSERT INTO order_items VALUES
(1,1001,101,1,55000.00),
(2,1001,103,2,2000.00),
(3,1002,102,1,25000.00),
(4,1002,105,1,800.00),
(5,1003,104,2,1500.00),
(6,1003,106,3,4500.00),
(7,1004,107,2,700.00),
(8,1005,108,1,2500.00),
(9,1006,109,1,1200.00),
(10,1007,110,2,3000.00),
(11,1008,101,1,55000.00),
(12,1008,104,1,1500.00),
(13,1009,105,3,800.00),
(14,1010,102,1,25000.00),
(15,1010,107,2,700.00);

SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;


-- 1. Display all customers
SELECT * FROM customer;

-- 2. Display all products
SELECT * FROM products;

-- 3. Display female customers
SELECT * FROM customer
WHERE gender='female';

-- 4. Products price greater than 5000
SELECT * FROM products
WHERE price > 5000;

-- 5. Total customers
SELECT COUNT(*) AS total_customers
FROM customer;

-- 6. Total orders
SELECT COUNT(*) AS total_orders
FROM orders;

-- 7. Highest product price
SELECT MAX(price) AS highest_price
FROM products;

-- 8. Lowest product price
SELECT MIN(price) AS lowest_price
FROM products;

-- 9. Average product price
SELECT AVG(price) AS average_price
FROM products;

-- 10. Total Revenue
SELECT SUM(quantity * unit_price) AS total_revenue
FROM order_items;

-- 11. Products between 1000 and 5000
SELECT * FROM products
WHERE price BETWEEN 1000 AND 5000;

-- 12. Products in ascending order
SELECT * FROM products
ORDER BY price ASC;

-- 13. Products in descending order
SELECT * FROM products
ORDER BY price DESC;

-- 14. Customers from Chennai
SELECT * FROM customer
WHERE city='chennai';

-- 15. Count customers by city
SELECT city, COUNT(*) AS total_customers
FROM customer
GROUP BY city;

-- 16. Orders with customer names (INNER JOIN)
SELECT o.order_id,
       c.customer_name,
       o.order_date,
       o.order_status
FROM orders o
INNER JOIN customer c
ON o.customer_id = c.customer_id;

-- 17. Product names with quantity ordered
SELECT p.product_name,
       oi.quantity
FROM products p
INNER JOIN order_items oi
ON p.product_id = oi.product_id;

-- 18. Revenue by product
SELECT p.product_name,
       SUM(oi.quantity * oi.unit_price) AS revenue
FROM products p
INNER JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_name;

-- 19. Delivered orders only
SELECT *
FROM orders
WHERE order_status='Delivered';

-- 20. Top 5 expensive products
SELECT *
FROM products
ORDER BY price DESC
LIMIT 5;




