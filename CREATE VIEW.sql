USE BANKINGDB;
CREATE VIEW High_Balance_Account  as 
SELECT
      AccountID,
      AccountType,
      Balance,
      CustomerID
FROM Accounts
WHERE Balance > 30000;

select* from High_Balance_Account;

CREATE OR REPLACE VIEW High_Balance_Account AS
SELECT
      a.AccountID,
      a.AccountType,
      a.Balance,
      a.CustomerID,
      t.TransactionID,
      t.TransactionDate,
      t.TransactionType,
      t.Amount
FROM Accounts a
INNER JOIN Transactions t 
ON a.AccountID = t.AccountID
WHERE a.Balance >= 30000;

SELECT* FROM High_Balance_Account;

-- GENERATING BANKING REPORTS USING THE VIEW

SELECT
    AccountID,
    AccountType,
    Balance,
    CustomerID,
    TransactionID,
    TransactionDate,
    TransactionType,
    Amount
FROM High_Balance_Account
ORDER BY Balance DESC;





