DROP DATABASE IF EXISTS DataTransformer;

CREATE DATABASE DataTransformer;

USE DataTransformer;

CREATE TABLE Customers(
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    RegistrationDate DATE
);

INSERT INTO Customers VALUES
(1,'John','Doe','john.doe@email.com','2022-03-15'),
(2,'Jane','Smith','jane.smith@gmail.com','2021-11-02'),
(3, 'Robert', 'Brown', ' robert@email.com ', '2022-05-10'),
(4, 'Alice', 'Wilson', 'alice@email.com', '2023-01-20'),
(5, 'David', 'Miller', 'david@email.com', '2023-06-15'),
(6, 'Emma', 'Davis', 'emma@email.com', '2024-02-12'),
(7, 'Kevin', 'Patel', 'kevin@email.com', '2024-05-10');

SELECT * FROM Customers;



CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Orders VALUES
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75),
(103, 1, '2023-07-05', 600.00),
(104, 2, '2023-07-10', 1200.00),
(105, 3, '2023-08-01', 450.00),
(106, 3, '2023-08-15', 1500.00),
(107, 4, '2023-09-01', 750.00),
(108, 5, '2023-09-10', 2500.00),
(109, 5, '2023-10-01', 300.00),
(110, 6, '2023-10-15', 800.00);

SELECT * FROM Orders;

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10,2)
);

INSERT INTO Employees VALUES
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000.00),
(3, 'John', 'Smith', 'IT', '2019-06-10', 70000.00),
(4, 'Alice', 'Brown', 'Finance', '2022-04-15', 40000.00),
(5, 'David', 'Wilson', 'Marketing', '2023-02-20', 60000.00),
(6, 'Emma', 'Taylor', 'HR', '2024-01-10', 30000.00);

SELECT * FROM Employees;

-- query 1 INNER JOIN

SELECT 
    c.CustomerID,
    c.FirstName,
    c.LastName,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM Customers c 
INNER JOIN Orders o 
ON c.CustomerID = o.CustomerID;

-- Query 2 LEFT JOIN

SELECT 
    c.CustomerID,
    c.FirstName,
    c.LastName,
    o.OrderID,
    o.TotalAmount
FROM Customers c 
LEFT JOIN Orders o 
ON c.CustomerID = o.CustomerID;

-- Query 3 RIGHT JOIN

SELECT 
    c.CustomerID,
    c.FirstName,
    c.LastName,
    o.OrderID,
    o.TotalAmount
FROM Customers c 
RIGHT JOIN Orders o 
ON c.CustomerID = o.CustomerID;

-- Query 4 FULL OUTER JOIN 

SELECT 
    c.CustomerID,
    c.FirstName,
    o.OrderID,
    o.TotalAmount
FROM Customers c 
LEFT JOIN Orders o 
ON c.CustomerID = o.CustomerID

UNION

SELECT 
    c.CustomerID,
    c.FirstName,
    o.OrderID,
    o.TotalAmount
FROM Customers c 
RIGHT JOIN Orders o 
ON c.CustomerID = o.CustomerID;

-- Query 5 SubQuery

SELECT * FROM Customers where CustomerID IN(
    SELECT CustomerID FROM Orders WHERE TotalAmount > (SELECT AVG(TotalAmount) FROM Orders));

-- Query 6 average salary 

SELECT * FROM Employees WHERE Salary > (SELECT AVG(Salary) FROM Employees);

-- Query 7 Year and Month in Date

SELECT OrderID,OrderDate,
    year(OrderDate) as OrderYear,
    month(OrderDate) as OrderMonth 
FROM Orders;

-- Query 8 Date Difference

SELECT OrderID,OrderDate,
    CURDATE() as CurrentDate,
    DATEDIFF(CURDATE(), OrderDate) AS DaysDifference
FROM Orders;

-- Query 9 Date Format

SELECT OrderID,OrderDate,
    DATE_FORMAT(OrderDate,'%d-%b-%Y') as FormatDate
FROM Orders;

-- Query 10 Firstname and Lastname with concat function

SELECT EmployeeID,FirstName,LastName,
    CONCAT(FirstName,' ',LastName) AS FullName
FROM Employees;

SELECT CustomerID,FirstName,LastName,
    CONCAT(FirstName,' ',LastName) AS FullName
FROM Customers;

-- Query 11 replace string name 

SELECT CustomerID,
    REPLACE(FirstName,'John', 'Jonathan') as UpdateName
FROM Customers;

-- Query 12 uppercase and lowercase

SELECT EmployeeID,FirstName,LastName,
    UPPER(FirstName) as UpperName,
    LOWER(LastName) as LowerName
FROM Employees;

SELECT CustomerID,FirstName,LastName,
    UPPER(FirstName) as UpperName,
    LOWER(LastName) as LowerName
FROM Customers;

-- Query 13 removes extra spaces

SELECT CustomerID,email,
    TRIM(email) as CleanEmail
FROM Customers;

-- Query 14  Running total of orders

SELECT OrderID,OrderDate,TotalAmount,
    SUM(TotalAmount) OVER( ORDER BY OrderDate,OrderID) as RunningTotal
    from Orders;

-- Query 15 Rank function

SELECT OrderID,TotalAmount,
    RANK() OVER(ORDER BY TotalAmount DESC) as OrderRank
    from Orders;

-- Query 16 Discount totalamount of orders

SELECT
    OrderID,
    TotalAmount,
    CASE
        WHEN TotalAmount > 1000 THEN '10% Discount'
        WHEN TotalAmount > 500 THEN '5% Discount'
        ELSE 'No Discount'
    END AS Discount
FROM Orders;

-- Query 17 employees salary

SELECT
    EmployeeID,
    FirstName,
    Salary,
    CASE
        WHEN Salary > 55000 THEN 'High'
        WHEN Salary >= 45000 THEN 'Medium'
        ELSE 'Low'
    END AS SalaryCategory
FROM Employees;