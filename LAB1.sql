show databases;

create database banking_db;

use banking_db;

Create Table Customers (
CustomerID INT Primary Key,
Firstname VARCHAR(50),
Lastname VARCHAR(50),
Email VARCHAR(100),
Phone VARCHAR(15),
Accountcreationdate date
);

describe Customers;

select * FROM Customers