CREATE DATABASE Retail_Store;
USE Retail_Store;
                                          #TABLE 1 EMPLOYEES
CREATE TABLE Employees (
Emp_ID INT NOT NULL PRIMARY KEY,
Emp_NAME VARCHAR(50),
Emp_Department VARCHAR(50),
Emp_Salary INT ,
Hire_Date DATE 
);
INSERT INTO Employees(Emp_ID,Emp_NAME,Emp_Department,Emp_Salary,Hire_Date)
VALUES
(1, 'Hadia', 'IT', 50000, '2025-03-11'),
(2, 'Sana', 'Finance', 90000, '2025-07-12'),
(3, 'Huma', 'Marketing', 80000, '2025-09-22'),
(4, 'Hania', 'Sales',NULL, '2024-07-12'),
(5, 'Asad', 'HR', 40000, '2025-07-21'),
(6, 'Zain', 'Data Analysis', 10000, '2026-07-17');
SELECT* FROM Employees;
  
										#TABLE 2 CUSTOMERS
CREATE TABLE Customers (
Cust_ID INT PRIMARY KEY,
Cust_Name VARCHAR(50) NOT NULL,
Cust_City VARCHAR(50),
Email  VARCHAR(100)
);    
INSERT INTO Customers (Cust_ID ,Cust_Name ,Cust_City ,Email )     
VALUES 
(101,'Ahmed','Lahore','ahmed12@gmail.com'),   
(102,'Fizza','Karachi','fizza78@gmail.com'),  
(103,'Zaini','Balochistan','zaini23@gmail.com'),  
(104,'Hania','KPK','hani2@gmail.com'),  
(105,'Ameena','Islamabad','ameena20@gmail.com'),  
(106,'Sana','Sindh','sana45@gmail.com'),  
(107,'Ahmed','Lahore','ahmed12@gmail.com'),  
(108,'Ali','Peshawer','ali112@gmail.com');        

SELECT* FROM Customers;
           
									#TABLE 3 PRODUCTS
CREATE TABLE Products (
Product_ID INT PRIMARY KEY,
Product_Name VARCHAR(50) NOT NULL,
Category VARCHAR(50) NOT NULL,
Price Decimal(7,2)
);

INSERT INTO Products (Product_ID, Product_Name, Category, Price)
VALUES
(111, 'Biryani', 'Food', 720.77),
(112, 'Lipistics', 'Cosmetics', 5000),
(113, 'Chairs', 'Furniture', 1005.67),
(114, 'Tables', 'Furniture', 60000),
(115, 'Bulbs', 'Electronic', 40000),
(116, 'Eyeshades', 'Cosmetic', 50000),
(117, 'Fan', 'Electronic', 90000),
(118, 'Kahee', 'Clothing', NULL);

SELECT * FROM Products;

                                    #TABLE 4 ORDERS
CREATE TABLE Orders (
Order_ID INT PRIMARY KEY , 
Cust_ID INT ,
Emp_ID INT,
Product_ID INT , 
Quantity INT NOT NULL, 
Order_Date  DATE,
FOREIGN KEY (Cust_ID) REFERENCES Customers(Cust_ID),
FOREIGN KEY (Emp_ID) REFERENCES Employees(Emp_ID),
FOREIGN KEY (Product_ID) REFERENCES Products(Product_ID)
);        

Insert INTO Orders ( Order_ID  , Cust_ID  ,Emp_ID ,Product_ID  , Quantity , Order_Date)     
VALUES
(10,101,1,111,5,'2026-05-31'),
(20,102,2,112,70,'2023-05-29'),
(30,103,3,113,25,'2025-05-11'),
(40,104,4,114,500,'2026-05-10'),
(50,105,5,115,50,'2021-05-23'),
(60,106,6,116,24,'2022-05-19'),
(70,107,NULL,117,9,'2023-05-14'),
(80,108,NULL,118,4,NULL),
(90,NULL,NULL,114,8,'2024-05-20'),
(100,NULL,NULL,116,7,'2025-05-12');

SELECT * FROM Orders;

-- Display all employees' names and salaries in descending order of salary
SELECT Emp_NAME,Emp_Salary 
FROM Employees
ORDER BY Emp_Salary DESC;

-- Display all employees from IT and Finance departments
SELECT Emp_NAME,Emp_Department
FROM Employees
WHERE Emp_Department IN('IT' , 'Finance');#Jab ek column ki multiple values check karni hon — IN use karo! 😊

-- Display employees with salary greater than 50,000 and not from Marketing department
SELECT Emp_NAME ,Emp_Salary
FROM Employees
WHERE Emp_Salary > 50000 AND Emp_Department != 'Marketing';
SELECT * FROM Employees;
-- Display total, average, highest and lowest salary of all employees
SELECT
SUM(Emp_Salary) AS Total_Salary,
AVG(Emp_Salary)AS Average_Salary,
MAX(Emp_Salary)AS Highest_Salary,
MIN(Emp_Salary)AS Lowest_Salary
FROM Employees ;    

-- Display number of employees in each department
SELECT Emp_Department, COUNT(*) AS Total_Employees
FROM Employees
GROUP BY  Emp_Department;

-- Display departments where average salary is greater than 50,000
SELECT Emp_Department, AVG(Emp_Salary) AS Average_Salary
FROM Employees
GROUP BY Emp_Department
HAVING AVG(Emp_Salary)>50000;

-- Show all customers and their orders, including customers with no orders
SELECT Cust_Name, Cust_City, Order_ID, Order_Date
FROM Customers AS  c
LEFT JOIN Orders AS o
ON c.Cust_ID = o.Cust_ID;

-- Display each product name, category, and total quantity ordered, sorted by highest to lowest
SELECT p.Product_Name, p.Category, SUM(Q.Quantity) AS Total_Quantity
FROM Products AS p
RIGHT JOIN Orders AS Q
ON p.Product_ID = Q.Product_ID
GROUP BY p.Product_Name, p.Category
ORDER BY Total_Quantity DESC;

-- Show employee names and total orders handled, 
-- only including employees with less than 2 orders
SELECT Emp_NAME , COUNT(Order_ID) AS Total_Orders
FROM Employees AS E
RIGHT JOIN Orders AS Q
ON E.Emp_ID = Q.Emp_ID
GROUP BY Emp_NAME
HAVING COUNT(Order_ID)<2;

-- Show all products and their total revenue sorted by highest first
SELECT Product_Name ,SUM(Price*Quantity) AS Total_Revenue
FROM Products AS P
RIGHT JOIN Orders AS TQ
ON P.Product_ID=TQ.Product_ID
GROUP BY Product_Name
ORDER BY Total_Revenue DESC;

-- Show customer names and products they ordered, including customers with no orders
SELECT Cust_Name,Product_Name,Order_ID
FROM Customers AS C
LEFT JOIN Orders AS O ON C.Cust_ID = O.Cust_ID
LEFT JOIN Products AS P ON O.Product_ID = P.Product_ID;

-- Show employee names, customer names, and product names 
-- for all orders where quantity is greater than 10
SELECT Emp_NAME, Cust_Name,Product_Name ,Quantity
FROM Employees AS E
LEFT JOIN  Orders AS O ON E.Emp_ID= O.Emp_ID
LEFT JOIN  Customers AS  C ON O.Cust_ID= C.Cust_ID
LEFT JOIN  Products AS  P ON O.Product_ID= P.Product_ID
WHERE Quantity  > 10;

-- Show customers and their total spending, only where spending is more than 50,000
SELECT Cust_Name ,SUM(Price*Quantity) AS Total_Spending
FROM Customers AS C
LEFT JOIN Orders AS O ON C.Cust_ID=O.Cust_ID
LEFT JOIN Products AS P ON O.Product_ID=P.Product_ID
GROUP BY Cust_Name
HAVING Total_Spending > 50000;

-- Show the most expensive product in each category
SELECT Product_Name ,Category,Price
FROM Products 
WHERE Price IN(
     SELECT MAX(Price)
     FROM Products 
     GROUP BY Category
);  
   
-- Show all employees hired after January 1, 2025
SELECT Emp_NAME ,Hire_Date
FROM Employees
WHERE Hire_Date >'2025-01-01';

-- Show each employee's name and how many days they have been working
SELECT Emp_NAME, DATEDIFF(NOW(),Hire_Date) AS Working_Days
FROM Employees;

-- Show employee names, salary, and salary category (High/Medium/Low/Not Assigned)
SELECT Emp_NAME ,Emp_Salary,
CASE 
     WHEN Emp_Salary > 70000 THEN 'High'
	 WHEN Emp_Salary BETWEEN 40000 AND 70000 THEN 'Medium'
	 WHEN Emp_Salary < 40000 THEN 'Low'
     ELSE  'Not Assigned'
END AS Salary_Category
FROM Employees ;    

-- Show employee names in uppercase and their name length
SELECT  UPPER( Emp_NAME) AS UPPER_NAMES,
LENGTH(Emp_NAME) AS LENGTH_NAMES
FROM Employees ;

SELECT CONCAT(Cust_Name,' : ' ,Email) as Contact_Info
FROM Customers 
WHERE Email LIKE '%gmail% ' ;




