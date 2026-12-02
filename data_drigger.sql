CREATE DATABASE PROJECT_1;
use PROJECT_1;

-- 1.Customers Table 

CREATE TABLE Customers (
    CustmerID int PRIMARY KEY,
    Name VARCHAR(20),
    Email VARCHAR(50),
    Address VARCHAR(30)
);

INSERT INTO Customers (CustmerID,Name,Email,Address) VALUES
(1,'joy','joy@gmail.com','vadodara'),
(2,'veer','veer@gmail.com','surat'),
(3,'mansi','mansi@gmail.com','rajkot'),
(4,'lalit','lalit@gmail.com','bhavnagar'),
(5,'radhika','veer@gmail.com','surat');

SELECT * from Customers;

update Customers set Address = "ahemdabad" where CustmerID = 2;

delete from Customers where CustmerID = 5;

SELECT * FROM Customers WHERE name = "Alice";

-- 2. Orders TABLE

CREATE TABLE orders (
    order_ID int PRIMARY KEY,
    customer_ID int,
    order_Date date,
    Total_Amount DECIMAL(10,2)
);

INSERT INTO orders (order_ID,customer_ID,order_date,Total_amount) VALUES
(101, 01, '2026-11-01', 1500),
(201, 02, '2026-11-05', 2000),
(301, 05, '2026-11-10', 3500),
(401, 03, '2026-11-15', 4000),
(501, 04, '2026-11-20', 2200);

SELECT * FROM orders
where customer_id = 01;	

update orders set Total_amount = 3000 
where order_ID = 201;

SELECT* FROM orders;

DELETE FROM orders WHERE order_ID = 501;
SELECT* FROM orders;

SELECT * FROM orders WHERE order_date >= CURDATE() - INTERVAL 30 DAY;

SELECT
    MAX(Total_amount) AS Highest_Amount,
    MIN(Total_amount) AS Lowest_Amount,
    AVG(Total_amount) AS Average_Amount
FROM orders;

-- 3. Products Table

create table products(
    product_id int PRIMARY KEY,
    product_name VARCHAR(30),
    price decimal(10,2),
    stock int
);

insert into products (product_id,product_name,price,stock)  VALUES
(1, 'Mouse', 499.00, 50),
(2, 'Keyboard', 2499.00, 25),
(3, 'USB-C Hub', 1299.00, 40),
(4, 'Laptop Stand', 799.00, 30),
(5, 'Moniter', 1899.00, 15);

select * from products order by price desc;

update products set price = 800 where product_id = 2;
select * from products;

set sql_safe_updates = 0;
DELETE from products where stock = 15;

select * from products;

SELECT * FROM products where price BETWEEN 500 and 2000;

SELECT MAX(price) as Maximumprice FROM products;
SELECT MIN(price) as Minimumprice FROM products;

-- 4. OrderDetails TABLE

CREATE TABLE orderdetails (
    orderdetail_id int primary key,
    order_id int,
    product_id int,
    quantity int,
    subtotal decimal(10,2)
);

INSERT INTO orderdetails (orderdetail_id, order_id, product_id, quantity, subtotal) VALUES
(6, 104, 1, 1, 499.00),
(7, 105, 2, 2, 4998.00),
(8, 106, 3, 3, 3897.00),
(9, 106, 4, 1, 799.00),
(10, 107, 5, 1, 1899.00);

SELECT * FROM orderdetails where order_id = 104;

select sum(subtotal) as totalrevenue from orderdetails;
 
select product_id, sum(quantity) as totalquantity from orderdetails group by product_id order by totalquantity desc  limit 3;

select count(*) as timessold from orderdetails where product_id = 2;

SELECT * FROM orderdetails;
