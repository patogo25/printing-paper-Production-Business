create database printingBusiness;
CREATE TABLE Customers (
  CustomerID INT PRIMARY KEY,
  CompanyName VARCHAR(255),
  ContactPerson VARCHAR(255),
  Address VARCHAR(255),
  PhoneNumber VARCHAR(20),
  Email VARCHAR(255)
);

CREATE TABLE Suppliers (
  SupplierID INT PRIMARY KEY,
  CompanyName VARCHAR(255),
  ContactPerson VARCHAR(255),
  Address VARCHAR(255),
  PhoneNumber VARCHAR(20),
  Email VARCHAR(255)
);

CREATE TABLE PaperProducts (
  ProductID INT PRIMARY KEY,
  ProductName VARCHAR(255),
  Description TEXT,
  Quantity INT,
  UnitPrice DECIMAL(10, 2)
);

CREATE TABLE Orders (
  OrderID INT PRIMARY KEY,
  CustomerID INT,
  OrderDate DATE,
  TotalCost DECIMAL(10, 2),
  Status VARCHAR(50),
  FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE OrderItems (
  OrderItemID INT PRIMARY KEY,
  OrderID INT,
  ProductID INT,
  Quantity INT,
  UnitPrice DECIMAL(10, 2),
  FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
  FOREIGN KEY (ProductID) REFERENCES PaperProducts(ProductID)
);

CREATE TABLE Shipments (
  ShipmentID INT PRIMARY KEY,
  SupplierID INT,
  ShipmentDate DATE,
  Quantity INT,
  Status VARCHAR(50),
  FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID)
);

CREATE TABLE Payments (
  PaymentID INT PRIMARY KEY,
  OrderID INT,
  PaymentDate DATE,
  Amount DECIMAL(10, 2),
  PaymentMethod VARCHAR(50),
  FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

CREATE TABLE Employees (
 EmployeeID INT PRIMARY KEY,
  Name VARCHAR(255),
  Role VARCHAR(50),
  ContactInformation VARCHAR(255)
);


