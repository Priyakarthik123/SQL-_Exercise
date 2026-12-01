USE BankingDB;
SELECT* FROM Customers;
SELECT FirstName,LastName,Email,Phone
FROM Customers;

SELECT AccountID,AccountType,Balance
FROM Accounts;

SELECT * FROM Accounts
WHERE AccountType='Savings';

SELECT* FROM Accounts
WHERE Balance > 25000;

SELECT * FROM Accounts
WHERE Balance BETWEEN 20000 AND 40000;

SELECT * FROM Customers
WHERE CustomerID IN(101,103,104);

SELECT * FROM Accounts
WHERE AccountType ='current';
SELECT* FROM Accounts 
WHERE Balance <25000;
SELECT * FROM Transactions
Where Amount BETWEEN 1000 AND 5000;

SELECT * FROM Customers
WHERE CustomerID IN (104,105);

SELECT * FROM Customers
WHERE LastName LIKE 'S%';

SELECT* FROM Customers
ORDER BY FirstName ASC;
SELECT* FROM Accounts
ORDER BY Balance DESC;

SELECT DISTINCT AccountType
FROM Accounts;

SELECT* FROM Accounts
ORDER BY Balance DESC
LIMIT 3;

SELECT * FROM Transactions
LIMIT 5
OFFSET 2 ;

SELECT* FROM Customers
ORDER BY LastName ASC;

SELECT DISTINCT* FROM Transactions
ORDER BY 	Amount DESC
LIMIT 5;

SELECT* FROM Customers 
WHERE Phone is NULL;

SELECT* fROM Customers
WHERE Email IS NOT NULL;

SELECT* FROM Customers
WHERE Email IS NULL;

SELECT * FROM Accounts
WHERE Balance is NOT NULL;

SELECT AccountType,
Balance,
CASE
   WHEN Balance >=50000 THEN 'Premium Account'
   WHEN Balance >=25000 THEN 'Standard Account'
   ELSE 'Basic Account'
END AS AccountCategory
FROM Accounts;
USE BankingDB;
SELECT TransactionType,
Amount,
CASE
  WHEN Amount >= 10000 THEN 'High Transaction'
  WHEN Amount  >= 5000 THEN 'Medium Transaction'
  ELSE 'Low Transaction'
  END AS Transaction_Category
FROM Transactions;

SELECT AccountID,Balance,
RANK() OVER (ORDER BY Balance DESC)
FROM Accounts;

SELECT TransactionID, Amount,
AVG(Amount) OVER() AS Average_Salary
FROM Transactions;

SELECT AccountID,Balance,
rank() over(order by Balance DESC)
FROM Accounts;

SELECT AccountID,Balance,
SUM(Balance) over() as RunnnigTotal
FROM Accounts;

SELECT TransactionID,Amount,
MAX(Amount) over() as MaximumTransaction
FROM Transactions;
USE BANKINGDB;
select 
LoanID,CustomerID,LoanAmount,
RANK()OVER (ORDER BY LoanAmount DESC)
AS LoanRank
FROM loans;


SELECT
LoanID,CustomerID,LoanAmount,
DENSE_RANK()OVER(ORDER BY LoanAmount DESC)
AS DenseRank
FROM Loans;
SELECT
LoanID,CustomerID,LoanAmount,
ROW_NUMBER()OVER(ORDER BY LoanAmount DESC)
AS RowNumber
FROM Loans;
SELECT
LoanID,CustomerID,LoanAmount,
ROW_NUMBER()OVER(partition by CustomerID ORDER BY LoanAmount DESC)
AS RowNumber
FROM Loans;
SELECT* FROM Loans;

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    ROW_NUMBER() OVER(
        ORDER BY LoanAmount DESC
    ) AS RowNumber
FROM Loans;
SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    ROW_NUMBER() OVER(
        PARTITION BY CustomerID
        ORDER BY LoanAmount DESC
    ) AS RowNum
FROM Loans;
SELECT LoanID,CustomerID,LoanAmount,
SUM(LoanAmount) OVER (ORDER BY LoanAmount DESC) AS RunningTotal
FROM Loans;

SELECT LoanID,CustomerID,LoanAmount,
LAG(LoanAmount)OVER(ORDER BY LoanAmount DESC)
AS Previous_Amount
FROM Loans;

SELECT LoanID,CustomerID,LoanAmount,
LEAD(LoanAmount)OVER (ORDER BY LoanAmount DESC)
AS NextLoanAmount
FROM Loans;


















  


















