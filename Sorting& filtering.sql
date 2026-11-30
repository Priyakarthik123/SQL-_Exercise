
use BankingDB;

select * from customers;

SELECT FirstName, LastName, Email, Phone
FROM Customers;

SELECT *
FROM Accounts
WHERE AccountType = 'Savings';

SELECT *
FROM Accounts
WHERE Balance > 25000;

SELECT *
FROM Transactions
WHERE Amount BETWEEN 5000 AND 20000;

SELECT *
FROM Customers
WHERE CustomerID IN (101,102,103);

SELECT *
FROM Customers
WHERE FirstName LIKE 'R%';

SELECT *
FROM Customers
ORDER BY FirstName ASC;

SELECT *
FROM Accounts
ORDER BY Balance DESC;

SELECT DISTINCT AccountType
FROM Accounts;

SELECT *
FROM Accounts
ORDER BY Balance DESC
LIMIT 3;

SELECT *
FROM Transactions
LIMIT 5 OFFSET 2;

SELECT *
FROM Customers
WHERE Phone IS NULL;

SELECT *
FROM Customers
WHERE Email IS NOT NULL;

SELECT AccountID,
       Balance,
       CASE
           WHEN Balance >= 50000 THEN 'Premium Account'
           WHEN Balance >= 25000 THEN 'Standard Account'
           ELSE 'Basic Account'
       END AS AccountCategory
FROM Accounts;
SELECT * 
FROM Customers
WHERE Email LIKE '%gmail%' ;

SELECT *  FROM Customers
WHERE LastName LIKE '%vin';

SELECT * FROM Accounts
WHERE AccountType IN ('Savings','current');

SELECT* FROM Transactions
WHERE TransactionType IN('Deposit','Withdrawal');

SELECT * FROM Customers
WHERE CustomerID IN (101,102,105);

SELECT * FROM Accounts
WHERE AccountType IN ('salary','Savings');

SELECT * FROM Transactions
WHERE TransactionType IN ('Payment','Deposit');

SELECT * FROM customers
WHERE CustomerID IN (103,104);

SELECT * FROM  Accounts
WHERE AccountID IN (201,202,204);

SELECT* FROM Accounts
ORDER BY Balance DESC;

SELECT * FROM Transactions
ORDER BY TransactionDate DESC;
SELECT* FROM Customers
ORDER BY Firstname ASC;

SELECT * FROM Accounts 
ORDER BY AccountType;

SELECT * FROM Transactions
ORDER BY Amount DESC;
SELECT* FROM Customers
ORDER BY DateOfBirth;

SELECT* FROM Accounts
ORDER BY Balance DESC
LIMIT 2;

SELECT* FROM Customers
LIMIT 3;

SELECT* FROM Transactions
ORDER BY Amount DESC
LIMIT 3;

SELECT * FROM Customers
LIMIT 4;

SELECT* FROM Accounts
LIMIT 3
OFFSET 2;

SELECT* FROM Transactions
ORDER BY TransactionDate ASC
LIMIT 5;

SELECT* FROM Accounts
WHERE AccountType ='savings'
ORDER BY Balance DESC;

SELECT* FROM customers
WHERE FirstName LIKE 'P%'
LIMIT 2;
















