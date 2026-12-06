USE RetailDataWarehouse;


-- 1. Insert Customers
INSERT INTO Customers
(FirstName, LastName, Email, City, State)
VALUES
('Manjit', 'Bajaj', 'manjit@gmail.com', 'Kopargaon', 'Maharashtra'),
('Rahul', 'Sharma', 'rahul@gmail.com', 'Pune', 'Maharashtra'),
('Priya', 'Patil', 'priya@gmail.com', 'Mumbai', 'Maharashtra'),
('Amit', 'Verma', 'amit@gmail.com', 'Nashik', 'Maharashtra'),
('Sneha', 'Joshi', 'sneha@gmail.com', 'Nagpur', 'Maharashtra');

-- 2. Insert Categories
INSERT INTO Categories (CategoryName)
VALUES
('Electronics'),
('Clothing'),
('Books'),
('Home Appliances');

-- 3. Insert Products
INSERT INTO Products
(ProductName, CategoryID, Price)
VALUES
('Laptop', 1, 55000),
('Mobile Phone', 1, 25000),
('T-Shirt', 2, 799),
('Jeans', 2, 1499),
('Data Engineering Book', 3, 650),
('Mixer Grinder', 4, 3200);

-- 4. Insert Orders
INSERT INTO Orders
(CustomerID, OrderDate, OrderStatus)
VALUES
(1, '2026-11-01', 'Delivered'),
(2, '2026-11-02', 'Delivered'),
(3, '2026-11-03', 'Pending'),
(1, '2026-11-05', 'Delivered'),
(4, '2026-11-06', 'Shipped'),
(5, '2026-11-07', 'Delivered');

-- 5. Insert Order Items
INSERT INTO OrderItems
(OrderID, ProductID, Quantity, UnitPrice)
VALUES
(1, 1, 1, 55000),
(1, 5, 2, 650),
(2, 2, 1, 25000),
(2, 3, 2, 799),
(3, 4, 1, 1499),
(4, 5, 3, 650),
(4, 6, 1, 3200),
(5, 1, 1, 55000),
(6, 3, 3, 799),
(6, 4, 1, 1499);
