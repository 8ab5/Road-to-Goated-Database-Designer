CREATE TABLE [Orders] (
  [OrderId] integer PRIMARY KEY,
  [CustomerId] integer NOT NULL,
  [EmployeeId] integer,
  [OrderType] nvarchar(255),
  [OrderDate] datetime2,
  [ShippedDate] datetime2,
  [ShippedDetails] nvarchar(255)
)
GO

CREATE TABLE [OrderDetails] (
  [OrderId] integer NOT NULL,
  [ProductId] integer NOT NULL,
  [Quantity] integer NOT NULL,
  [UnitPrice] money NOT NULL,
  PRIMARY KEY ([OrderId], [ProductId])
)
GO

CREATE TABLE [Customers] (
  [CustomerId] integer PRIMARY KEY,
  [CustomerName] nvarchar(255),
  [CustomerType] nvarchar(255)
)
GO

CREATE TABLE [Payments] (
  [PaymentId] integer PRIMARY KEY,
  [OrderId] integer NOT NULL,
  [PaymentAmount] money,
  [PaymentDate] datetime2
)
GO

CREATE TABLE [Records] (
  [RecordId] integer PRIMARY KEY,
  [OrderId] integer NOT NULL,
  [RecordDate] datetime2
)
GO

CREATE TABLE [Products] (
  [ProductId] integer PRIMARY KEY,
  [SupplierId] integer NOT NULL,
  [ProductName] nvarchar(255),
  [CostPerUnit] money
)
GO

CREATE TABLE [Suppliers] (
  [SupplierId] integer PRIMARY KEY,
  [SupplierName] nvarchar(255)
)
GO

CREATE TABLE [Employees] (
  [EmployeeId] integer PRIMARY KEY,
  [EmployeeName] nvarchar(255),
  [Salary] money
)
GO

ALTER TABLE [Orders] ADD FOREIGN KEY ([CustomerId]) REFERENCES [Customers] ([CustomerId])
GO

ALTER TABLE [Orders] ADD FOREIGN KEY ([EmployeeId]) REFERENCES [Employees] ([EmployeeId])
GO

ALTER TABLE [OrderDetails] ADD FOREIGN KEY ([OrderId]) REFERENCES [Orders] ([OrderId])
GO

ALTER TABLE [OrderDetails] ADD FOREIGN KEY ([ProductId]) REFERENCES [Products] ([ProductId])
GO

ALTER TABLE [Products] ADD FOREIGN KEY ([SupplierId]) REFERENCES [Suppliers] ([SupplierId])
GO

ALTER TABLE [Payments] ADD FOREIGN KEY ([OrderId]) REFERENCES [Orders] ([OrderId])
GO

ALTER TABLE [Records] ADD FOREIGN KEY ([OrderId]) REFERENCES [Orders] ([OrderId])
GO
