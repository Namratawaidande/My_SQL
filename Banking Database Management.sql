Create database BankingDB;
Use BankingDB;

Show Databases;

Create table Customers(
Customer_id int primary key,
FirstName Varchar(50),
LastName Varchar(50),
Email Varchar(50),
PhoneNo Varchar(50),
AccountCreationDate date
);

describe Customer;
CREATE TABLE Accounts (
AccountID INT,
AccountType VARCHAR(20),
Balance DECIMAL(10,2)
);

Create Table Transactions(
TransactionID INT,
TransactionDate date,
Amount decimal(10,2),
TransactinType Varchar(20)
);

Create table branches(
BranchID int,
BranchNmae Varchar(50),
BranchAddress Varchar(200),
BranchPhone Varchar(15)
);

Create table AccountBranches (
AssignmentDate date
);

CREATE TABLE Loans (
LoanID INT,
LoanAmount DECIMAL(10,2),
InterestRate DECIMAL(5,2),
StartDate DATE,
EndDate DATE
);

Alter table Customers
Add DateOfBirth date;

Alter table Customers
Modify PhoneNo Varchar(20);

Alter table Accounts
Add Constraint chk_MinBalance
Check (Balance >= 1000)

SELECT * from Customers;

DROP TABLE AccountBranches;

Alter table Accounts
add Customer_id int;

alter table Accounts
add constraint FK_Accounts_Customers
Foreign key (Customer_id)
References Customers (Customer_id);

ALTER TABLE Customers
MODIFY FirstName VARCHAR(50) NOT NULL;

ALTER TABLE Customers
ADD CONSTRAINT uq_Email UNIQUE (Email);

ALTER TABLE Branches
ADD PRIMARY KEY (BranchID);

Alter table Accounts
add column BranchID int;

alter table Accounts
add constraint FK_Accounts_Branches
Foreign key (BranchID)
References Branches(BranchID);

Alter table Accounts
add Primary key (AccountID);

Alter table Transactions
add column AccountID Int;

alter table Transactions
add constraint FK_Accounts_Transactions
Foreign key (AccountID)
References Accounts(AccountID);

Alter table Loans
add column Customer_id int;

alter table Loans
add constraint FK_Customer_Loans
Foreign key (Customer_id)
References Customers(Customer_id);









 












