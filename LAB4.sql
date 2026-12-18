Create Database SwayamSQL;

use SwayamSQL;



Create Table Customers (
CustomerID INT Primary Key,
Firstname VARCHAR(50),
Lastname VARCHAR(50),
Email VARCHAR(100),
Phone VARCHAR(15),
Accountcreationdate date
);

describe Customers;

select * FROM Customers;

ALTER TABLE Customers
ADD column DateOfBirth DATE;

select * FROM Customers;

ALTER TABLE Customers
MODIFY column Phone VARCHAR(20);

ALTER TABLE Accounts
ADD CONSTRAINT chk_MinBalance
CHECK (Balance >= 1000);

DROP TABLE AccountBranches; 

ALTER TABLE Customers
ADD PRIMARY KEY (CustomerID);

ALTER TABLE Accounts
ADD CustomerID INT;

ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);

ALTER TABLE Customers
MODIFY FirstName VARCHAR(50) NOT NULL;

ALTER TABLE Customers
ADD constraint uq_Email UNIQUE (Email);

describe Customers;
describe Accounts;

INSERT INTO Customers 
(CustomerID, FirstName, LastName, Email, Phone, DateOfBirth)
VALUES
(101,'Rahul','Sharma','rahul@gmail.com','976543210','1998-04-15');

select*FROM Customers;

insert into Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES 
(201,101,'Savings',25000);

--updating records

select*from Accounts;

SET SQL_SAFE_UPDATES=0;

update Accounts set Balance=50000 where AccountID=201;



UPDATE Customers
SET Phone='9999999999'
WHERE CustomerID=101;

SELECT * FROM Customers
WHERE CustomerID = 101;

UPDATE Customers
SET Email='rahul.sharma@gmail.com'
WHERE CustomerID=101;

SELECT * FROM Customers
WHERE CustomerID = 101;
