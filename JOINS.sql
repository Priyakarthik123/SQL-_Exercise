USE Bankingdb;
SELECT
   a.AccountID,
   a.AccountType,
   a.Balance,
   t.TransactionID,
   t.TransactionType,
   t.Amount
FROM Accounts a
INNER JOIN Transactions t
ON a.AccountID = t.AccountID;
SELECT
    a.AccountID, a.AccountType, a.Balance,
    t.TransactionID,
    t.TransactionDate,
    t.TransactionType,
    t.Amount
FROM Accounts a
LEFT JOIN Transactions t
ON a.AccountID = t.AccountID;

SELECT
 a.AccountID,
 a.AccountType,
 a.Balance,
 t.TransactionID,
 t.TransactionType
FROM Accounts a
INNER JOIN Transactions t
ON a.AccountID = t.AccountID
WHERE t.TransactionType = 'Deposit';

SELECT a.AccountID,
       a.AccountType,
       a.Balance,
       t.TransactionID,
       t.TransactionType,
       t.Amount
FROM Accounts a
INNER JOIN Transactions t
ON a.AccountID = t.AccountID
WHERE a.Balance > 20000 
ORDER BY a.Balance DESC;
       






