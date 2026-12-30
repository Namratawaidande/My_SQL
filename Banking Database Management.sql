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

-- ======= Lab3 ========

Insert into customers(
Customer_id, FirstName, LastName, Email, PhoneNo, DateOfBirth)
values (
101, 'Rahul', 'Sharma', 'rahul@gmail.com', '5689324515', '2005-05-15');

Insert into customers(
Customer_id, FirstName, LastName, Email, PhoneNo, DateOfBirth)
values (
102, 'Namrata', 'Waidande', 'Namrata@gmail.com', '8888888888', '2005-06-22');

Insert into customers(
Customer_id, FirstName, LastName, Email, PhoneNo, DateOfBirth)
values (
103, 'Yogini', 'Bhamari', 'Yogini@gmail.com', '7777777777', '2005-08-09');

Insert into customers(
Customer_id, FirstName, LastName, Email, PhoneNo, DateOfBirth)
values (
104, 'Yashraj', 'Waidande', 'Yashraj@gmail.com', '6666666666', '2005-04-23');

Insert into customers(
Customer_id, FirstName, LastName, Email, PhoneNo, DateOfBirth)
values (
105, 'Ved', 'Galgate', 'Ved@gmail.com', '5555555555', '2005-03-11');

Insert into Accounts
( AccountID, Customer_id, AccountType, Balance)
values(201, 101, 'Savings', '25000'),
(202, 102, 'Savings', '55000'),
(203, 103, 'Savings', '66000'),
(204, 104, 'Savings', '7000'),
(205, 105, 'Savings', '44000');

update Accounts
Set BranchID= 301;

 
Select * from Accounts;

Insert into Branches
(BranchID, BranchNmae, BranchAddress, BranchPhone)
Values (301, 'Pune Branch', 'Katraj', '4444444444'),
(302, 'Pune Branch', 'FC road', '7777777777'),
(303,'Pune Branch','Laxmi Nagar', '5555555555'),
(304, 'Pune Branch','Pisoli','8888888888'),
(305, 'Pune Branch', 'Bhavani Peth', '9999999999');

Insert into Transactions
(TransactionID, TransactionDate ,Amount ,TransactinType, AccountID)
values(401, '2005-04-15', 56000, 'Deposit',201),
(402, '2005-04-15', 6000, 'Deposit',201),
(403, '2005-04-15', 5600, 'Withdraw',201),
(404, '2005-04-15', 56560, 'Withdraw',201),
(405, '2005-04-15', 564400, 'Deposit',201);

Select * from Loans;

Insert into Loans
(LoanID, LoanAmount, InterestRate, StartDate, EndDate, Customer_id)
Values(501, '1000000', 5, '2026-06-15', '2026-08-15',101),
(502, '1000000', 5, '2026-06-15', '2026-08-15',102),
(503, '6600000', 4, '2026-06-15', '2026-08-15',103),
(504, '500000', 3, '2026-06-15', '2026-08-15',103),
(505, '1000000', 5, '2026-06-15', '2026-08-15',105);


Set SQL_SAFE_UPDATES=0;

Update Customers
SET PhoneNO='9999999999'
Where Customer_id = 101;

Select * from Customers 
Where Customer_id = 101;

Update Customers
Set Email='rahul.sharma@gmail.com'
where Customer_id = 101;

Select * from Customers 
Where Customer_id = 101;

Update Accounts
SET Balance= 30000
where AccountID= 201;

Select * from Accounts;

Delete from Transactions
where TransactionID= 404;

SELECT * from Transactions;

Delete From Accounts
where AccountID = 202;

Select * from Accounts;

Delete from Transactions
where TransactionID= 402;

Select * from Transactions;

SELECT * from Customers;

Select FirstName, LastName, Email, PhoneNo from Customers;

Select AccountID, AccountType, Balance from Accounts;

Select * from Accounts
where AccountType = 'Savings';

Select * from Accounts
where Balance > 40000;

Select * from Transactions
where Amount between 25000 And 60000;

Select * from Customers
where Customer_id in (101,102,103);

Select * from Customers 
where FirstName like 'R%';

Select * from Accounts;

Select * from Accounts
where Balance > 15000;

Select * from Transactions
where Amount between 1000 And 10000;

Select * from Customers
where Customer_id in (104,105);

Select * from Customers 
where LastName like 'S%';

Select * from Customers
Order by FirstName Asc;

SELECT * from Accounts
ORDER BY Balance DESC;

SELECT distinct AccountType
from Accounts;

Select * from Accounts
Order by Balance DESC
LIMIT 3;

Select * from Transactions
LIMIT 5 offset 2;

Select * from Customers
Order by LastName Asc;

SELECT distinct TransactinType
from Transactions;

Select * from Transactions
LIMIT 5 offset 2;

SELECT * FROM Customers
WHERE PhoneNo IS NULL;

SELECT * FROM Customers
WHERE Email IS NOT NULL;

SELECT * FROM Customers
WHERE Email IS NULL;

SELECT * FROM Accounts
WHERE Balance IS NOT NULL;


Select AccountID, Balance,
Case when Balance >= 50000 then 'Premium Account'
when Balance >= 25000 then 'Standard Account'
else 'Basic Account'
end as AccountCategory
From Accounts;

Select TransactionID, Amount,
Case when Amount >= 50000 then 'Premium Account'
when Amount >= 25000 then 'Standard Account'
else 'Basic Account'
end as AmountCategory
From Transactions;

SELECT AccountID,
       Balance,
       RANK() OVER (ORDER BY Balance DESC) AS BalanceRank
FROM Accounts;

SELECT TransactionID,
       Amount,
       SUM(Amount) OVER (ORDER BY TransactionDate) AS RunningTotal
FROM Transactions;

SELECT TransactionID,
       Amount,
       AVG(Amount) OVER () AS AverageTransaction
FROM Transactions;
 
SELECT AccountID,
       Balance,
       SUM(Balance) OVER (ORDER BY AccountID) AS RunningTotal
FROM Accounts;

Select TransactionID, Amount,
Max(Amount) over () as Max_Amount from Transactions;

SELECT * FROM Customers WHERE FirstName LIKE 'A%';

SELECT *
FROM Customers
WHERE Email LIKE '%gmail%';

SELECT *
FROM Customers
WHERE LastName LIKE '%kar';

SELECT * FROM Customers WHERE FirstName LIKE 'R%';

SELECT *
FROM Customers
WHERE Email LIKE '%yhoo%';

SELECT *
FROM Customers
WHERE LastName LIKE 'P%';

SELECT *
FROM Customers
WHERE PhoneNo LIKE '99%';

SELECT *
FROM Accounts
WHERE AccountType IN ('Savings', 'Current');

SELECT *
FROM Transactions
WHERE TransactinType IN ('Deposit', 'Withdrawal');

SELECT *
FROM Customers
WHERE Customer_id IN (101,102,105);

SELECT *
FROM Accounts
WHERE AccountType IN ('Savings', 'Salary');

SELECT *
FROM Transactions
WHERE TransactinType IN ('Deposit', 'Payment');

SELECT *
FROM Customers
WHERE Customer_id IN (103,104);

SELECT *
FROM Accounts
WHERE AccountID IN (203,204,201);

SELECT *
FROM Customers
ORDER BY LastName ASC;

SELECT *
FROM Accounts
ORDER BY Balance DESC;

SELECT *
FROM Transactions
ORDER BY TransactionDate DESC;

SELECT *
FROM Customers
ORDER BY FirstName ASC;

SELECT *
FROM Accounts
ORDER BY AccountType DESC;

SELECT *
FROM Transactions
ORDER BY Amount DESC;

SELECT *
FROM Customers
ORDER BY DateOfBirth ASC;

SELECT *
FROM Accounts
ORDER BY Balance DESC
LIMIT 5;

SELECT *
FROM Customers
LIMIT 3;

SELECT *
FROM Transactions
LIMIT 5 OFFSET 3;

SELECT *
FROM Transactions
ORDER BY Amount DESC
LIMIT 3;

SELECT *
FROM Customers
LIMIT 4;

SELECT *
FROM Transactions
LIMIT 5 OFFSET 2;

SELECT *
FROM Transactions
LIMIT 5;

SELECT *
FROM Accounts
WHERE AccountType = 'Savings'
ORDER BY Balance DESC;

SELECT *
FROM Customers
WHERE FirstName LIKE 'S%'
LIMIT 5;

SELECT *
FROM Transactions
WHERE TransactinType IN ('Deposit','Withdrawal')
ORDER BY TransactionDate DESC;

SELECT
FirstName,
UPPER(FirstName) AS UpperCaseName
FROM customers;

SELECT
FirstName,
LOWER(FirstName) AS LowerCaseName
FROM customers;

SELECT
FirstName,
LENGTH(FirstName) AS NameLength
FROM customers;

SELECT
FirstName,
LEFT(FirstName,3) AS Initials
FROM customers;

SELECT
CONCAT(FirstName,' - ',LastName) AS FullName
FROM customers;

SELECT ROUND(1256.75) AS Rounded_Value;

SELECT CEIL(1256.25) AS Ceiling_Value;

SELECT FLOOR(1256.75) AS Floor_Value;

SELECT ABS(-2500) AS Absolute_Value;

SELECT MOD(25,4) AS Remainder;

SELECT CURDATE(); 

SELECT NOW();

SELECT
Customer_id,
YEAR(DateOfBirth) AS BirthYear
FROM customers;

SELECT
Customer_id,
MONTH(DateOfBirth) AS BirthMonth
FROM customers;

SELECT
Customer_id,
DATEDIFF(CURDATE(),DateOfBirth) AS Days
FROM customers;

SELECT
    FirstName,
    DateOfBirth,
    IF(YEAR(DateOfBirth) <= 1995,
       'Adult',
       'Young') AS Category
FROM Customers;

SELECT
FirstName,
IFNULL(PhoneNo, 'Not Available') AS PhoneNumber
FROM Customers;

SELECT GREATEST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25'
) AS LatestBirthDate;

SELECT LEAST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25'
) AS EarliestBirthDate;

SELECT
FirstName,
NULLIF(FirstName,'Priya') AS Result
FROM Customers;

SELECT SUM(Balance) as total_balance
FROM Accounts;

SELECT AVG(Balance) AS average_balance
FROM Accounts;

SELECT MAX(Balance) AS highest_balance
FROM Accounts;

SELECT MIN(Balance) AS lowest_balance
FROM Accounts;

SELECT COUNT(*) AS total_accounts
FROM Accounts;

SELECT 
AccountType,
SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType

SELECT 
AccountType,
SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType
HAVING SUM(Balance) > 25000;

Select
LoanID, Customer_id, LoanAmount, RANK() OVER(
ORDER BY LoanAmount DESC) AS LoanRank
FROM Loans;

SELECT
LoanID, Customer_id, LoanAmount,
DENSE_RANK() OVER(
ORDER BY LoanAmount DESC) AS DenseRank
FROM Loans;

SELECT
LoanID, Customer_id, LoanAmount,
ROW_NUMBER() OVER(
ORDER BY LoanAmount DESC) AS RowNumber
FROM Loans;

SELECT
LoanID, Customer_id, LoanAmount,
ROW_NUMBER() OVER( PARTITION BY Customer_id ORDER BY LoanAmount DESC) AS RowNum
FROM Loans;

SELECT
LoanID, Customer_id, LoanAmount,
SUM(LoanAmount) OVER( ORDER BY LoanAmount DESC) AS RunningTotal
FROM Loans;

SELECT
LoanID, Customer_id, LoanAmount,
LAG(LoanAmount) OVER(ORDER BY LoanAmount DESC) AS PreviousLoanAmount
FROM Loans;

SELECT
LoanID, Customer_id, LoanAmount,
LEAD(LoanAmount) OVER(ORDER BY LoanAmount DESC) AS NextLoanAmount
FROM Loans;

SELECT
a.AccountID, a.AccountType, a.Balance, t.TransactionID, t.TransactionDate, t.TransactinType, t.Amount
FROM Accounts a
INNER JOIN Transactions t
ON a.AccountID = t.AccountID;

SELECT
a.AccountID, a.AccountType, a.Balance, t.TransactionID, t.TransactionDate, t.TransactinType, t.Amount
FROM Accounts a
LEFT JOIN Transactions t
ON a.AccountID = t.AccountID;

SELECT
a.AccountID, a.AccountType, a.Balance, t.TransactionID, t.TransactionDate, t.TransactinType, t.Amount
FROM Accounts a
INNER JOIN Transactions t
ON a.AccountID = t.AccountID
WHERE t.TransactinType = 'Deposit';

SELECT
a.AccountID, a.AccountType, a.Balance, t.TransactionID, t.TransactionDate, t.TransactinType, t.Amount
FROM Accounts a
INNER JOIN Transactions t
ON a.AccountID = t.AccountID
WHERE a.Balance > 30000
ORDER BY a.Balance DESC;

SELECT AVG(Amount) FROM Transactions;

SELECT *
FROM Transactions
WHERE Amount >
(SELECT AVG(Amount) FROM Transactions);

SELECT
AccountID, AccountType, Balance, Customer_id
FROM Accounts
WHERE Balance >
(SELECT AVG(Balance) FROM Accounts)
ORDER BY Balance DESC;

SELECT
AccountID, AccountType, Balance, Customer_id
FROM Accounts
WHERE AccountID IN
(SELECT AccountID
FROM Transactions
WHERE TransactinType = 'Deposit');

SELECT
AccountID, AccountType, Balance, Customer_id
FROM Accounts
WHERE Balance =
(SELECT MAX(Balance) FROM Accounts);

CREATE VIEW High_Balance_Accounts AS
SELECT AccountID, AccountType, Balance, Customer_id
FROM Accounts
WHERE Balance > 30000;

SELECT *
FROM High_Balance_Accounts;

CREATE OR REPLACE VIEW High_Balance_Accounts AS
SELECT a.AccountID, a.AccountType, a.Balance, a.Customer_id, t.TransactionID, t.TransactionDate, t.TransactinType, t.Amount
FROM Accounts a
INNER JOIN Transactions t
ON a.AccountID = t.AccountID
WHERE a.Balance > 30000;

SELECT AccountID, AccountType, Balance, Customer_id, TransactionID, TransactionDate, TransactinType, Amount
FROM High_Balance_Accounts
ORDER BY Balance DESC;

