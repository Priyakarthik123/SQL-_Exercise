USE BANKINGDB;
SELECT* FROM Customers;

select firstname,
UPPER(FirstName) AS UpperCaseName
FROM Customers;

select firstname,
LOWER(Firstname) AS LowercaseName
FROM Customers;

SELECT Firstname,
length(firstname) AS Namelength
FROM Customers;

select firstname,
LEFT(FIRSTNAME,3) AS Initials
from Customers;
 
 SELECT firstName,lastname,
 CONCAT(FIRSTNAME,'-',LASTNAME) AS Fullname
 FROM Customers;
 
 SELECT ROUND(1265.75) AS Rounded_value;
 
 select ceil(1234.65) as ceiling_value;
 
 select floor(1345.98) as floor_value;
 
 SELECT ABS(-1023) AS ASbsolute_value;
 
 select mod(34,4) AS Remainder;
 
 SELECT CURDATE();
 SELECT NOW();
 SELECT
 CustomerID,YEAR(DateofBirth) as Birthyear
 from customers;
 
 SELECT CustomerID,MONTH(DATEOFBIRTH) AS BirthMonth
 from cUSTOMERS;
 
 SELECT Customerid,DATEDIFF(CURDATE(),Dateofbirth)AS DAYS
 FROM customers;
 
 select firstname,dateofbirth,
 IF(YEAR(dateofbirth)<=1995,'adult','young') as category
 FROM customers;
 
 SELECT Firstname,
 IFNULL(phone,'not abvailable') AS PhoneNumber
 FROM Customers;
 
 SELECT LEAST(
'2000-05-20',
'1999-16-18',
'1997-29-12',
'1991-10-25'
) AS EarliestBirthDate;
SELECT LEAST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25'
) AS EarliestBirthDate;

SELECT Firstname,
NULLIF(Firstname,'priya') as result
FROM Customers;

SELECT SUM(Balance) as total_balance
FROM Accounts;

SELECT AVG (balance) AS average_balance
from accounts;

SELECT MAX(Balance) AS highestBalanace
FROM Accounts;

SELECT MIN(Balance) AS LowestBalance 
FROM Accounts;
SELECT COUNT(AccountID) AS Totalacconts
FROM Accounts;
 SELECT AccountType,SUM(Balance) as totalAccountBalance
 FROM Accounts
 GROUP BY AccountType;
 
 SELECT AccountType,
 SUM(Balance) as total_balance
 FROM Accounts
 GROUP BY AccountType
 HAVING SUM(Balance) >25000;
 




 

 
 
 
 
 
 
 
 
 
 
 
 
 
 
 



