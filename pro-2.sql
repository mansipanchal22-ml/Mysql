USE project_2;

CREATE TABLE Customer(
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    RegistrationDate DATE
);

INSERT INTO Customer VALUES
(1, 'John','Doe','john.doe@email.com', '2022-03-15'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '2021-11-02');

SELECT * FROM Customer;

CREATE TABLE Orders(
    OrdersID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES customer(CustomerID) 
);

INSERT INTO Orders VALUES
(101,1,'2023-07-01',150.50),
(102,2,'2023-07-03',200.75);

SELECT * FROM Orders;


CREATE TABLE Employees(
    Employees INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    HireDate DATE,
    salary DECIMAL(10,2)
);

INSERT INTO Employees VALUES
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000.00);

SELECT * FROM Employees;

-- 1.INNER JOIN: Retrieve all orders and customer details where orders exist.
SELECT 
o.OrdersID,
o.OrderDate,
o.TotalAmount,
c.CustomerID,
c.FirstName,
c.LastName,
c.Email,
c.RegistrationDate 
FROM Orders o 
INNER JOIN Customer c 
ON o.CustomerID = c.CustomerID;

-- 2.LEFT JOIN: Retrieve all customers and their corresponding orders.

SELECT
c.CustomerID,
    c.FirstName,
    c.LastName,
    c.Email,
    o.OrdersID,
    o.OrderDate,
    o.TotalAmount
FROM Customer c
LEFT JOIN Orders o
    ON c.CustomerID = o.CustomerID;

-- 3. RIGHT JOIN: Retrieve all orders and their corresponding customers (if any)

SELECT
    o.OrdersID,
    o.OrderDate,
    o.TotalAmount,
    c.CustomerID,
    c.FirstName,
    c.LastName,
    c.Email
FROM Customer c
RIGHT JOIN Orders o
    ON c.CustomerID = o.CustomerID;

-- 4. FULL OUTER JOIN (MySQL mate LEFT JOIN + RIGHT JOIN UNION)
SELECT
c.CustomerID,
    c.FirstName,
    c.LastName,
    c.Email,
    o.OrdersID,
    o.OrderDate,
    o.TotalAmount
FROM Customer c
LEFT JOIN Orders o
    ON c.CustomerID = o.CustomerID
UNION
SELECT
c.CustomerID,
    c.FirstName,
    c.LastName,
    c.Email,
    o.OrdersID,
    o.OrderDate,
    o.TotalAmount
FROM Customer c
LEFT JOIN Orders o
    ON c.CustomerID = o.CustomerID;

-- SUB QUERIES

 -- 5. Subquery to find customers who have placed orders worth more than the average amount.
 select * from customer where CustomerID in(select CustomerID from orders where TotalAmount > (select avg(TotalAmount) from orders));

 -- 6.Subquery to find employees with salaries above the average salary.
SELECT * FROM employees WHERE salary > (select avg(salary) FROM employees);

 -- 7.Extract the year and month from the OrderDate.
SELECT OrdersID,OrderDate,year(OrderDate) as order_year,month(OrderDate) as order_month from orders;

 -- 8.Calculate the difference in days between two dates (order date and current date)
SELECT OrdersID, OrderDate, CURDATE() AS currentdate, DATEDIFF(CURDATE(), OrderDate) AS days_elapsed
FROM `Orders`;

 -- 9.Format the OrderDate to a more readable format (e.g., 'DD-MMM-YYYY')
 select OrdersID,date_format(OrderDate,'%d-%b-%y') as formatted_order_date from Orders;

 -- 10. Concatenate FirstName and LastName to form a full name
select CustomerID,concat(FirstName,' ',LastName) as full_name from Customer;

-- 11. Replace part of a string (e.g., replace 'John' with 'Jonathan')
 select CustomerId,replace(FirstName,'John','Jonathan') as updated_first_name from Customer;

-- 12. Convert FirstName to uppercase and LastName to lowercase
 select CustomerID,upper(FirstName) as upper_first_name,lower(LastName) as lower_last_name from Customer;

-- 13. Trim extra spaces from the Email field
 select CustomerID, trim(Email) as trimed_email from Customer;
 
 -- 14. Calculate the running total of TotalAmount for each order
 select OrdersID, OrderDate,TotalAmount,sum(TotalAmount) over(order by OrderDate,OrdersID) as running_total from Orders;
 
 -- 15. Rank orders based on TotalAmount using the RANK() function
 select OrdersID ,TotalAmount, rank() over(order by TotalAmount desc) as amount_rank from Orders;
 
 -- 16. Assign a discount based on TotalAmount in orders (> 1000: 10% off, > 500: 5% off)
 select OrdersID,TotalAmount,
 case
 when TotalAmount > 1000 then '10% off'
 when TotalAmount > 500 then '5% off'
 else 'No discount'
 end as dicount_eligible
 from Orders;
 
 -- 17. Categorize employees' salaries as high, medium, or low
 select Employees,FirstName,LastName,salary,
 case 
 when salary >= 60000 then 'High'
 when salary >= 52000 then 'Midium'
 else 'Low'
 end as Salary_Category
 from employees;