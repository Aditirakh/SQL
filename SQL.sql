create database BankingDB;
use BankingDB;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    AccountCreationDate DATE
);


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

CREATE TABLE Loans (
    LoanID INT,
    LoanAmount DECIMAL(10,2),
    InterestRate DECIMAL(5,2),
    StartDate DATE,
    EndDate DATE
);

ALTER TABLE Customers
ADD DateOfBirth DATE;

ALTER TABLE Customers
MODIFY Phone VARCHAR(20);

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
ADD CONSTRAINT uq_Email UNIQUE (Email);

select * from Accounts;
select * from Customers;

alter table Accounts
add foreign key (customerID) references customers (customerID);

select* from Transactions;
select* from Loans;

Alter table Accounts
add  BranchID int;

Alter table Transactions
Add  AccountID INT;

Alter table Loans
Add customerID int;

ALTER TABLE Accounts
ADD PRIMARY KEY (AccountID);

ALTER TABLE Branches
ADD PRIMARY KEY (BranchID);

ALTER TABLE Transactions
ADD PRIMARY KEY (TransactionID);

ALTER TABLE Loans
ADD PRIMARY KEY (LoanID);

ALTER TABLE Accounts
ADD FOREIGN KEY (BranchID)
REFERENCES Branches(BranchID);

ALTER TABLE Transactions
ADD FOREIGN KEY (AccountID)
REFERENCES Accounts(AccountID);

ALTER TABLE Loans
ADD FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);

INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, Phone, DateOfBirth)
VALUES
(101,'Rahul','Sharma','rahul@gmail.com','9876543210','1998-04-15');


select* from customers;

INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(201,101,'Savings',25000);


select * from Accounts;

insert into customers
(CustomerID, FirstName, LastName, Email, Phone, DateOfBirth) 
values
(102,"Bhakti","biradar","bhakti@gmail.com",989347348,"2008-04-25"),
(103,"punam","hajare","punam@gmail.com",887983642,"2007-11-14"),
(104,"sharvari","patil","sharvari@gmail.com",468327865,"2009-05-12"),
(105,"shreya","bhosale","shreya@gmail.com",876453219,"2007-09-08");

select* from customers;

INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(202,102,"current",27000),
(203,103,"saving",30000),
(204,104,"saving",70000),
(205,105,"current",20000);

select*from Accounts;

select*from Transactions;

insert into Transactions 
(TransactionID,TransactionDate,Amount,TransactionType)
Values
(1101,"2026-07-09",23000,"UPI"),
(1102,"2026-09-03",50000,"credit"),
(1103,"2026-09-06",80000,"UPI"),
(1104,"2026-10-07",9000,"UPI"),
(1105,"2026-11-11",26700,"UPI");

select*from Branches;

insert into Branches
(BranchID, BranchName,BranchAddress)
values
(301,"nojunk1","sadashivpeth pune"),
(302,"nojunk2","katraj pune"),
(303,"nojunk3","hadapser pune"),
(304,"nojunk4","pimpri pune"),
(305,"nojunk5","kasbapeth pune");

select*from Loans;

insert into Loans
(LoanID,LoanAmount,InterestRate,StartDate,EndDate)
values
(1111,100000,2.3,"2009-09-08","2014-09-08"),
(1112,900000,1.3,"2008-08-08","2017-08-08"),
(1113,800000,3.3,"2006-08-06","2000-06-06"),
(1114,1000000,1.7,"2019-09-09","2026-09-09"),
(1115,200000,1.2,"2020-06-06","2025-04-04");

SET SQL_SAFE_UPDATES=0;

UPDATE Customers
SET Phone='9999999999'
WHERE CustomerID=101;

select*from customers;

SELECT * FROM Customers
WHERE CustomerID = 101;

UPDATE Customers
SET Email='rahul.sharma@gmail.com'
WHERE CustomerID=101;

SELECT * FROM Customers
WHERE CustomerID = 101;

SELECT * FROM Accounts
WHERE AccountID = 201;

UPDATE Accounts
SET Balance = 30000
WHERE AccountID = 201;

SELECT * FROM Accounts
WHERE AccountID = 201;

SELECT * FROM Accounts;

SET SQL_SAFE_UPDATES = 0;

DELETE FROM Transactions
WHERE TransactionID = 1103;

SELECT * FROM Transactions;

DELETE FROM Accounts
WHERE AccountID = 202;

SELECT * FROM Accounts;

