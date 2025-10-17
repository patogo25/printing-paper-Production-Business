create database paperProduction;
CREATE TABLE Customers (
  CustomerID INT PRIMARY KEY,
  CompanyName VARCHAR(255),
  ContactPerson VARCHAR(255),
  Address VARCHAR(255),
  PhoneNumber VARCHAR(20),
  Email VARCHAR(255)
);

CREATE TABLE Products (
  ProductID INT PRIMARY KEY,
  ProductName VARCHAR(255),
  Description TEXT,
  Price DECIMAL(10, 2),
  Quantity INT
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
  FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

CREATE TABLE Suppliers (
  SupplierID INT PRIMARY KEY,
  CompanyName VARCHAR(255),
  ContactPerson VARCHAR(255),
  Address VARCHAR(255),
  PhoneNumber VARCHAR(20),
  Email VARCHAR(255)
);

CREATE TABLE RawMaterials (
  RawMaterialID INT PRIMARY KEY,
  MaterialName VARCHAR(255),
  Quantity INT,
  UnitPrice DECIMAL(10, 2),
  SupplierID INT,
  FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID)
);

CREATE TABLE Machinery (
  MachineryID INT PRIMARY KEY,
  MachineryType VARCHAR(255),
  ModelNumber VARCHAR(255),
  SerialNumber VARCHAR(255),
  MaintenanceSchedule VARCHAR(255)
);

CREATE TABLE Production (
  ProductionID INT PRIMARY KEY,
  ProductID INT,
  MachineryID INT,
  QuantityProduced INT,
  ProductionDate DATE,
  FOREIGN KEY (ProductID) REFERENCES Products(ProductID),
  FOREIGN KEY (MachineryID) REFERENCES Machinery(MachineryID)
);

CREATE TABLE Employees (
  EmployeeID INT PRIMARY KEY,
  Name VARCHAR(255),
  Role VARCHAR(50),
  ContactInformation VARCHAR(255)
);

CREATE TABLE MaintenanceRecords (
  MaintenanceRecordID INT PRIMARY KEY,
  MachineryID INT,
  MaintenanceDate DATE,
  Description TEXT,
  EmployeeID INT,
  FOREIGN KEY (MachineryID) REFERENCES Machinery(MachineryID),
  FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);
