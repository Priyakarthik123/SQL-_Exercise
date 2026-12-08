USE BANKINGDB;
SELECT* FROM Transactions 
WHERE Amount >(SELECT AVG(Amount) FROM Transactions);

SELECT AccountID,AccountType,Balance,CustomerID
FROM Accounts
WHERE Balance > (SELECT AVG(Balance) FROM Accounts)
ORDER BY Balance DESC;

SELECT 
AccountID,AccountType,
Balance,
CustomerID
FROM Accounts
WHERE AccountID IN (SELECT AccountID FROM Transactions 
     WHERE TransactionType = 'Deposit');
     
SELECT 
 AccountID,AccountType,
 Balance,
 CustomerID
FROM Accounts
WHERE Balance = (SELECT MAX(Balance) FROM Accounts);

