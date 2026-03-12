CREATE DATABASE OrderManagementDB;
GO

USE OrderManagementDB;
GO
CREATE SEQUENCE Seq_Clients START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE Seq_Managers START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE Seq_Products START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE Seq_Orders START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE Seq_OrderItems START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE Seq_Payments START WITH 1 INCREMENT BY 1;
GO

CREATE TABLE Clients (
    ClientID INT PRIMARY KEY 
        DEFAULT NEXT VALUE FOR Seq_Clients,
    
    ClientInfo NVARCHAR(255) NOT NULL,
    
    Rating INT NOT NULL 
        CHECK (Rating BETWEEN 0 AND 100)
);

CREATE TABLE Managers (
    ManagerID INT PRIMARY KEY 
        DEFAULT NEXT VALUE FOR Seq_Managers,
    
    ManagerName NVARCHAR(150) NOT NULL,
    
    ManagerInfo NVARCHAR(255) NULL
);
CREATE TABLE Products (
    ProductID INT PRIMARY KEY 
        DEFAULT NEXT VALUE FOR Seq_Products,
    
    ProductName NVARCHAR(200) NOT NULL,
    
    Price DECIMAL(10,2) NOT NULL 
        CHECK (Price > 0),
    
    CONSTRAINT UQ_ProductName UNIQUE (ProductName)
);
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY 
        DEFAULT NEXT VALUE FOR Seq_Orders,
    
    OrderDate DATE NOT NULL 
        DEFAULT GETDATE(),
    
    Status NVARCHAR(20) NOT NULL 
        CHECK (Status IN ('Active', 'Completed', 'Cancelled')),
    
    ClientID INT NOT NULL,
    ManagerID INT NOT NULL,
    
    CONSTRAINT FK_Orders_Clients 
        FOREIGN KEY (ClientID) REFERENCES Clients(ClientID),
    
    CONSTRAINT FK_Orders_Managers 
        FOREIGN KEY (ManagerID) REFERENCES Managers(ManagerID)
);
CREATE TABLE OrderItems (
    OrderItemID INT PRIMARY KEY 
        DEFAULT NEXT VALUE FOR Seq_OrderItems,
    
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    
    Quantity INT NOT NULL 
        CHECK (Quantity > 0),
    
    OrderPrice DECIMAL(10,2) NOT NULL 
        CHECK (OrderPrice > 0),
    
    CONSTRAINT FK_OrderItems_Orders 
        FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    
    CONSTRAINT FK_OrderItems_Products 
        FOREIGN KEY (ProductID) REFERENCES Products(ProductID),
    
    CONSTRAINT UQ_Order_Product UNIQUE (OrderID, ProductID)
);
CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY 
        DEFAULT NEXT VALUE FOR Seq_Payments,
    
    PaymentDate DATE NOT NULL DEFAULT GETDATE(),
    
    Amount DECIMAL(10,2) NOT NULL 
        CHECK (Amount > 0),
    
    OrderID INT NOT NULL UNIQUE,
    
    CONSTRAINT FK_Payments_Orders 
        FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);


--записи
USE OrderManagementDB
GO

INSERT INTO Managers (ManagerID, ManagerName, ManagerInfo)
VALUES 
(NEXT VALUE FOR Seq_Managers, 'Іван Петренко', 'ivan.petrenko@company.ua'),
(NEXT VALUE FOR Seq_Managers, 'Олена Коваль', 'olena.koval@company.ua');


INSERT INTO Clients (ClientID, ClientInfo, Rating)
VALUES
(NEXT VALUE FOR Seq_Clients, 'client1@gmail.com', 85),
(NEXT VALUE FOR Seq_Clients, 'client2@gmail.com', 60),
(NEXT VALUE FOR Seq_Clients, 'client3@gmail.com', 40);


INSERT INTO Products (ProductID, ProductName, Price)
VALUES
(NEXT VALUE FOR Seq_Products, 'Ополіскувач Biorepair', 370),
(NEXT VALUE FOR Seq_Products, 'Зубна паста Curaprox', 545),
(NEXT VALUE FOR Seq_Products, 'Електрична зубна щітка Oral-B', 1299),
(NEXT VALUE FOR Seq_Products, 'Зубна щітка Curaprox 1560', 280);


INSERT INTO Orders (OrderID, OrderDate, Status, ManagerID, ClientID)
VALUES
(NEXT VALUE FOR Seq_Orders, DEFAULT, 'Active', 1, 1),
(NEXT VALUE FOR Seq_Orders, DEFAULT, 'Completed', 2, 2),
(NEXT VALUE FOR Seq_Orders, DEFAULT, 'Active', 1, 3);


INSERT INTO OrderItems (OrderItemID, OrderID, ProductID, Quantity, OrderPrice)
VALUES
(NEXT VALUE FOR Seq_OrderItems, 1, 1, 1, 370),  
(NEXT VALUE FOR Seq_OrderItems, 1, 2, 2, 545),  
(NEXT VALUE FOR Seq_OrderItems, 2, 3, 1, 1299),
(NEXT VALUE FOR Seq_OrderItems, 3, 4, 2, 280);


INSERT INTO Payments (PaymentID, PaymentDate, Amount, OrderID)
VALUES
(NEXT VALUE FOR Seq_Payments, DEFAULT, 1460, 1),
(NEXT VALUE FOR Seq_Payments, DEFAULT, 1299, 2),
(NEXT VALUE FOR Seq_Payments, DEFAULT, 560, 3);