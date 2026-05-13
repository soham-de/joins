use company;

create table customers (
Customer_id int primary key,
Customer_name varchar(50),
city varchar(50)
);

insert into customers values
(1, 'Jhon Smith', 'New york'),
(2, 'Mary Jhonson', 'Chicago'),
(3, 'Peter Adams', 'Los Angeles'),
(4, 'Nancy Miller', 'Houston'),
(5, 'Robert White', 'Miami');

create table orders (
Order_id int primary key,
Customer_id int,
Order_date date,
Amount int);

insert into orders values 
(101, 1, '2024-10-01', 250),
(102, 2, '2024-10-05', 300),
(103, 1, '2024-10-07', 150),
(104, 3, '2024-10-10', 450),
(105, 6, '2024-10-12', 400);


CREATE TABLE Payments (
    PaymentID VARCHAR(10) PRIMARY KEY,
    CustomerID INT,
    PaymentDate DATE,
    Amount INT
);

INSERT INTO Payments VALUES
('P001', 1, '2024-10-02', 250),
('P002', 2, '2024-10-06', 300),
('P003', 3, '2024-10-11', 450),
('P004', 4, '2024-10-15', 200);


CREATE TABLE Employees1 (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    ManagerID INT
);


INSERT INTO Employees1 VALUES
(1, 'Alex Green', NULL),
(2, 'Brian Lee', 1),
(3, 'Carol Ray', 1),
(4, 'David Kim', 2),
(5, 'Eva Smith', 2);

-- Q1 = . Retrieve all customers who have placed at least one order

SELECT DISTINCT c.*
FROM Customers c
INNER JOIN Orders o
ON c.Customer_id = o.Customer_id;

-- Q2 =  Retrieve all customers and their orders, including customers who have not placed any orders.

SELECT
    c.Customer_id,
    c.Customer_name,
    c.City,
    o.Order_id,
    o.Order_Date,
    o.Amount
FROM Customers c
LEFT JOIN Orders o
ON c.Customer_id = o.Customer_id;

-- Q3 = Retrieve all orders and their corresponding customers, including orders placed by unknown customers.

SELECT
    c.Customer_id,
    c.Customer_name,
    c.City,
    o.Order_id,
    o.Order_date,
    o.Amount
FROM Orders o
LEFT JOIN Customers c
ON c.Customer_id = o.Customer_id;

-- Q4 = Display all customers and orders, whether matched or not.

SELECT
    c.Customer_id,
    c.Customer_name,
    c.City,
    o.Order_id,
    o.Order_date,
    o.Amount
FROM Customers c
LEFT JOIN Orders o
ON c.Customer_id = o.Customer_id

UNION

SELECT
    c.Customer_id,
    c.Customer_name,
    c.City,
    o.Order_id,
    o.Order_date,
    o.Amount
FROM Customers c
RIGHT JOIN Orders o
ON c.Customer_id = o.Customer_id;

-- Q5 =  Find customers who have not placed any orders

SELECT
    c.Customer_id,
    c.Customer_name,
    c.City
FROM Customers c
LEFT JOIN Orders o
ON c.Customer_id = o.Customer_id
WHERE o.Order_id IS NULL;

-- Q6 = Retrieve customers who made payments but did not place any orders.

SELECT DISTINCT c.Customer_id, c.Customer_name, c.City
FROM Customers c
JOIN Payments p
ON c.Customer_id = p.CustomerID
WHERE NOT EXISTS (
    SELECT 1
    FROM Orders o
    WHERE o.Customer_id = c.Customer_id
);


-- Q7 = Generate a list of all possible combinations between Customers and Orders.

SELECT
    c.Customer_id,
    c.Customer_name,
    c.City,
    o.Order_id,
    o.Order_date,
    o.Amount
FROM Customers c
CROSS JOIN Orders o;

-- Q8 =  Show all customers along with order and payment amounts in one table

SELECT
    c.Customer_id,
    c.Customer_name,
    c.City,
    o.Order_id,
    o.Amount AS Order_Amount,
    p.PaymentID,
    p.Amount AS Payment_Amount
FROM Customers c
LEFT JOIN Orders o
    ON c.Customer_id = o.Customer_id
LEFT JOIN Payments p
    ON c.Customer_id = p.CustomerID;

-- Q9 =  Retrieve all customers who have both placed orders and made payments.

SELECT DISTINCT
    c.Customer_id,
    c.Customer_name,
    c.City
FROM Customers c
INNER JOIN Orders o
    ON c.Customer_id = o.Customer_id
INNER JOIN Payments p
    ON c.Customer_id = p.CustomerID;

















