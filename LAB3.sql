Create Database SwayamSQL;

use SwayamSQL;

CREATE TABLE Accounts (
    AccountID INT,
    AccountType VARCHAR(20),
    Balance DECIMAL(10,2)
);

CREATE TABLE Transactions (
    TransactionID INT,
    TransactionDate DATE,
    Amount DECIMAL(10,2),
    TransactionType VARCHAR(20)
);

CREATE TABLE Branches (
    BranchID INT,
    BranchName VARCHAR(100),
    BranchAddress VARCHAR(200),
    BranchPhone VARCHAR(15)
);

CREATE TABLE AccountBranches ( 
		AssignmentDate DATE
);

select * FROM AccountBranches;

describe AccountBranches;

CREATE TABLE Loans (
    LoanID INT,
    LoanAmount DECIMAL(10,2),
    InterestRate DECIMAL(5,2),
    StartDate DATE,
    EndDate DATE
);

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