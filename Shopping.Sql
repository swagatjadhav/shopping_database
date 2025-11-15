create database shop;
use shop;
show tables;
CREATE TABLE Customers (
  Customer_ID INT AUTO_INCREMENT PRIMARY KEY,
  Full_Name VARCHAR(100),
  Email VARCHAR(100) UNIQUE,
  Phone VARCHAR(15),
  Address VARCHAR(255)
);

CREATE TABLE Categories (
  Category_ID INT AUTO_INCREMENT PRIMARY KEY,
  Category_Name VARCHAR(100)
);

CREATE TABLE Products (
  Product_ID INT AUTO_INCREMENT PRIMARY KEY,
  Product_Name VARCHAR(100),
  Category_ID INT,
  Price DECIMAL(10,2),
  Stock INT,
  FOREIGN KEY (Category_ID) REFERENCES Categories(Category_ID)
);

CREATE TABLE Orders (
  Order_ID INT AUTO_INCREMENT PRIMARY KEY,
  Customer_ID INT,
  Order_Date DATE,
  Total_Amount DECIMAL(10,2),
  Status VARCHAR(50),
  FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID)
);

CREATE TABLE Order_Items (
  OrderItem_ID INT AUTO_INCREMENT PRIMARY KEY,
  Order_ID INT,
  Product_ID INT,
  Quantity INT,
  Price DECIMAL(10,2),
  FOREIGN KEY (Order_ID) REFERENCES Orders(Order_ID),
  FOREIGN KEY (Product_ID) REFERENCES Products(Product_ID)
);

CREATE TABLE Payments (
  Payment_ID INT AUTO_INCREMENT PRIMARY KEY,
  Order_ID INT,
  Payment_Method VARCHAR(50),
  Payment_Status VARCHAR(50),
  Amount DECIMAL(10,2),
  FOREIGN KEY (Order_ID) REFERENCES Orders(Order_ID)
);

CREATE TABLE Shipping (
  Shipping_ID INT AUTO_INCREMENT PRIMARY KEY,
  Order_ID INT,
  Courier_Name VARCHAR(100),
  Tracking_Number VARCHAR(100),
  Delivery_Date DATE,
  FOREIGN KEY (Order_ID) REFERENCES Orders(Order_ID)
);

-----insert queries-----------------------------

INSERT INTO Customers (Full_Name, Email, Phone, Address)
VALUES
('Rahul Patil', 'rahul@gmail.com', '9876543210', 'Pune, Maharashtra'),
('Sneha Joshi', 'sneha@gmail.com', '9001234567', 'Mumbai, Maharashtra'),
('Amit Desai', 'amit@gmail.com', '9822334455', 'Nashik, Maharashtra');

INSERT INTO Categories (Category_Name)
VALUES
('Electronics'),
('Clothing'),
('Home Appliances');


INSERT INTO Products (Product_Name, Category_ID, Price, Stock)
VALUES
('Smartphone', 1, 14999.00, 50),
('Bluetooth Speaker', 1, 1999.00, 100),
('Men Shirt', 2, 899.00, 70),
('Washing Machine', 3, 18999.00, 20);


INSERT INTO Orders (Customer_ID, Order_Date, Total_Amount, Status)
VALUES
(1, '2025-01-05', 16998.00, 'Delivered'),
(2, '2025-01-06', 899.00, 'Shipped'),
(3, '2025-01-07', 18999.00, 'Processing');


INSERT INTO Order_Items (Order_ID, Product_ID, Quantity, Price)
VALUES
(1, 1, 1, 14999.00),
(1, 2, 1, 1999.00),
(2, 3, 1, 899.00),
(3, 4, 1, 18999.00);


INSERT INTO Payments (Order_ID, Payment_Method, Payment_Status, Amount)
VALUES
(1, 'UPI', 'Paid', 16998.00),
(2, 'COD', 'Pending', 899.00),
(3, 'Credit Card', 'Paid', 18999.00);

INSERT INTO Shipping (Order_ID, Courier_Name, Tracking_Number, Delivery_Date)
VALUES
(1, 'BlueDart', 'BD12547896', '2025-01-08'),
(2, 'DTDC', 'DT78945612', '2025-01-10'),
(3, 'Ecom Express', 'EE45967812', NULL);


select*from customers;
select*from categories;
select*from order_items;
select*from payments;
select*from orders;
select*from products;


------Query questions--------
Q.1 Write a query to fetch the full names and email addresses of all customers.
      SELECT Full_Name, Email FROM Customers;

Q.2 Write a query to list all products belonging to the 'Electronics' category. The result should display the product name and price.
     SELECT P.Product_Name, P.Price
     FROM Products P
     JOIN Categories C ON P.Category_ID = C.Category_ID
	 WHERE C.Category_Name = 'Electronics';
      
Q.3 Calculate the total number of orders placed by 'Rahul Patil'?
   SELECT COUNT(O.Order_ID) AS TotalOrders
   FROM Orders O
   JOIN Customers C ON O.Customer_ID = C.Customer_ID
   WHERE C.Full_Name = 'Rahul Patil';
   
Q.4 Write a query to display the Order ID, Order Date, and Total Amount for all orders currently in 'Processing' status?
    SELECT Order_ID, Order_Date, Total_Amount
    FROM Orders
    WHERE Status = 'Processing';

Q.5 Write a query to calculate the sum of the amounts for all payments that have a status of 'Paid'?
    SELECT SUM(Amount) AS TotalRevenue
    FROM Payments
	WHERE Payment_Status = 'Paid';

Q.6 Write a query to list each Order ID, its status, the Courier Name, and the Tracking Number from the Shipping table. Include orders where shipping information might be missing (use a LEFT JOIN).?
   SELECT O.Order_ID, O.Status, S.Courier_Name, S.Tracking_Number
   FROM Orders O
   LEFT JOIN Shipping S ON O.Order_ID = S.Order_ID;

Q.7 List products that have less than 50 units in stock?
   SELECT Product_Name, Stock
   FROM Products
   WHERE Stock < 50;
   
Q.8 Find the names of customers who have a pending payment status?
   SELECT DISTINCT C.Full_Name
   FROM Customers C
   JOIN Orders O ON C.Customer_ID = O.Customer_ID
   JOIN Payments P ON O.Order_ID = P.Order_ID
   WHERE P.Payment_Status = 'Pending';
   
Q.9 Calculate the total quantity of each product sold across all orders?
  SELECT P.Product_Name, SUM(OI.Quantity) AS TotalQuantitySold
  FROM Products P
  JOIN Order_Items OI ON P.Product_ID = OI.Product_ID
  GROUP BY P.Product_Name
  ORDER BY TotalQuantitySold DESC;
  
Q.10 Find the customer who has spent the highest total amount across all their orders?
  SELECT C.Full_Name, SUM(O.Total_Amount) AS TotalSpent
  FROM Customers C
  JOIN Orders O ON C.Customer_ID = O.Customer_ID
  GROUP BY C.Full_Name
  ORDER BY TotalSpent DESC
  LIMIT 1;
  



