-- Q1
CREATE DATABASE BankingDB;

-- Q2
CREATE TABLE branches (
Branch_ID VARCHAR(50) PRIMARY KEY,
    Branch_Name VARCHAR(50),
    Region VARCHAR(50),
    CITY VARCHAR(50),
    Manager_Name VARCHAR(50));
   
-- Q3
CREATE TABLE customers (
Customer_ID VARCHAR(50) PRIMARY KEY,
    First_Name VARCHAR(50),
    Last_Name VARCHAR(50),
    Gender VARCHAR(50),
    Date_of_Birth DATE,
    Location VARCHAR(50),
    Occupation VARCHAR(50),
    Registration_Date DATE,
    Customer_Segment VARCHAR(50)
    );
   
-- Q4
CREATE TABLE accounts (
Account_ID VARCHAR(50) PRIMARY KEY,
    Customer_ID VARCHAR(50),
    Account_Type VARCHAR(50),
    Account_Balance DECIMAL(10,2),
    Account_Status VARCHAR(50),
    Date_Opened DATE,
    Branch_ID VARCHAR(50)
    );
    
-- Q5
CREATE TABLE loans (
Loan_ID VARCHAR(50) PRIMARY KEY,
    Customer_ID VARCHAR(50),
    Loan_Type VARCHAR(50),
    Loan_Amount DECIMAL(10,2),
    Interest_Rate DECIMAL(10,2),
    Loan_Term VARCHAR(50),
    Loan_Satus VARCHAR(50),
    Loan_Date DATE
    );


-- Q6
CREATE TABLE transactions (
Transaction_ID VARCHAR(50) PRIMARY KEY,
    Account_ID VARCHAR(50),
    Transaction_Date DATE,
    Transaction_Type VARCHAR(50),
    Transaction_Amount DECIMAL(10,2),
    Transaction_Channel VARCHAR(50),
    Transaction_Status VARCHAR(50),
    Merchant_Category VARCHAR(50)
    );
    
    -- Altering the Tables 
    ALTER TABLE Accounts
    ADD CONSTRAINT fk_accounts_customer
        FOREIGN KEY (Customer_ID) REFERENCES Customers (Customer_ID),
    ADD CONSTRAINT fk_accounts_branch
        FOREIGN KEY (Branch_ID) REFERENCES Branches (Branch_ID);
        
       ALTER TABLE Loans
    ADD CONSTRAINT pk_loans PRIMARY KEY (Loan_ID),
    ADD CONSTRAINT fk_loans_customer
        FOREIGN KEY (Customer_ID) REFERENCES Customers (Customer_ID);
        
        ALTER TABLE Loans MODIFY Loan_Term INT;
        
        ALTER TABLE Loans
    ADD CONSTRAINT fk_loans_customer
        FOREIGN KEY (Customer_ID) REFERENCES Customers (Customer_ID);
        
        ALTER TABLE Transactions
    ADD CONSTRAINT fk_transactions_account
        FOREIGN KEY (Account_ID) REFERENCES Accounts (Account_ID);
        
-- Filtering and Sorting with WHERE and ORDER BY 
-- Q8 
SELECT 
    accounts.Account_ID,
    accounts.Customer_ID,
    accounts.Account_Type,
    accounts.Account_Balance,
    accounts.Date_Opened
FROM accounts
WHERE accounts.Account_Status>100000 = 'active savings';

-- Q9
SELECT Customer_ID, First_Name, Last_Name, Customer_Segment, Registration_Date
FROM Customers
WHERE Customer_Segment IN ('Premium', 'Corporate')
  AND Registration_Date BETWEEN '2020-01-01' AND '2022-12-31'
ORDER BY Registration_Date DESC, Last_Name ASC;

-- Q10
SELECT Customer_ID, First_Name, Last_Name, Location, Customer_Segment
FROM Customers
WHERE Location IN ('Kumasi', 'Dormaa', 'Yendi')
  AND First_Name LIKE 'K%'
ORDER BY Location ASC, First_Name ASC;

-- Q11
SELECT Customer_ID, First_Name, Last_Name, Customer_Segment, Registration_Date
FROM Customers
WHERE Occupation IS NULL
ORDER BY Customer_ID;

-- Q12
SELECT Transaction_ID, Account_ID, Transaction_Date, Transaction_Channel, Transaction_Status, Transaction_Amount
FROM Transactions
WHERE Transaction_Status IN ('Failed', 'Pending')
  AND Transaction_Channel IN ('ATM', 'USSD')
  AND Transaction_Amount > 20000
ORDER BY Transaction_Amount DESC
LIMIT 10;

-- Q13
SELECT *
FROM loans
WHERE Loan_Date >= '2025-01-01' AND Loan_Date < '2025-12-31'
  AND Loan_Term >= 60
  AND Interest_Rate BETWEEN 15 AND 25
  AND Loan_Status <> 'Not Paid'
ORDER BY Loan_Amount DESC;

-- Aggregation with GROUP BY and HAVING
-- Q14
SELECT Account_Type,
       COUNT(Account_ID) AS Number_of_Accounts,
       SUM(Account_Balance) AS Total_Balance,
       ROUND(AVG(Account_Balance), 2) AS Average_Balance
FROM Accounts
WHERE Account_Status = 'Active'
GROUP BY Account_Type
ORDER BY Total_Balance DESC;

-- Q15
SELECT Loan_Type,
       COUNT(Loan_ID) AS Number_of_Loans,
       SUM(Loan_Amount) AS Total_Loan_Amount,
       ROUND(AVG(Interest_Rate), 2) AS Average_Interest_Rate
FROM Loans
WHERE Loan_Status IN ('Active', 'Restructured')
GROUP BY Loan_Type
ORDER BY Total_Loan_Amount DESC;

-- Q16
SELECT Transaction_Channel,
       COUNT(Transaction_ID) AS Number_of_Transactions,
       SUM(Transaction_Amount) AS Total_Value,
       ROUND(AVG(Transaction_Amount), 2) AS Average_Value
FROM Transactions
WHERE Transaction_Status = 'Successful'
GROUP BY Transaction_Channel
ORDER BY Total_Value DESC;

-- Q17
SELECT Branch_ID,
       COUNT(Account_ID) AS Number_of_Accounts,
       SUM(Account_Balance) AS Total_Balance
FROM Accounts
GROUP BY Branch_ID
HAVING COUNT(Account_ID) >= 4
   AND SUM(Account_Balance) > 400000
ORDER BY Total_Balance DESC;

-- Q18
SELECT Customer_ID,
       COUNT(Loan_ID) AS Number_of_Loans,
       SUM(Loan_Amount) AS Total_Borrowed
FROM Loans
GROUP BY Customer_ID
HAVING COUNT(Loan_ID) >= 2
   AND SUM(Loan_Amount) > 500000
ORDER BY Total_Borrowed DESC;

-- Q19
SELECT Merchant_Category,
       COUNT(Transaction_ID) AS Total_Payments,
       SUM(Transaction_Amount) AS Total_Spend
FROM Transactions
WHERE Transaction_Status = 'Successful'
  AND Transaction_Type = 'Payment'
  AND Merchant_Category IS NOT NULL
GROUP BY Merchant_Category
HAVING SUM(Transaction_Amount) > 250000
ORDER BY Total_Spend DESC;

-- JOINS
-- Q20
SELECT a.Account_ID,
       CONCAT(c.First_Name, ' ', c.Last_Name) AS Customer_Name,
       a.Account_Type,
       a.Account_Balance,
       b.Branch_Name,
       b.Region
FROM Accounts a
JOIN Customers c ON a.Customer_ID = c.Customer_ID
JOIN Branches b ON a.Branch_ID = b.Branch_ID
WHERE a.Account_Status = 'Active'
  AND c.Customer_Segment = 'Premium'
ORDER BY a.Account_Balance DESC;

-- Q21
SELECT c.Customer_ID,
       CONCAT(c.First_Name, ' ', c.Last_Name) AS Customer_Name,
       c.Customer_Segment,
       c.Registration_Date
FROM Customers c
LEFT JOIN Accounts a ON c.Customer_ID = a.Customer_ID
WHERE a.Account_ID IS NULL
ORDER BY c.Registration_Date ASC;

-- Q22
SELECT UPPER(b.Region) AS Region,
       COUNT(t.Transaction_ID) AS Number_of_Deposits,
       SUM(t.Transaction_Amount) AS Total_Deposited
FROM Transactions t
JOIN Accounts a ON t.Account_ID = a.Account_ID
JOIN Branches b ON a.Branch_ID = b.Branch_ID
WHERE t.Transaction_Status = 'Successful'
  AND t.Transaction_Type = 'Deposit'
GROUP BY UPPER(b.Region)
ORDER BY Total_Deposited DESC;

-- Q23
SELECT c.Customer_ID,
       CONCAT(c.First_Name, ' ', c.Last_Name) AS Customer_Name,
       c.Customer_Segment,
       c.Location
FROM Customers c
LEFT JOIN Loans l ON c.Customer_ID = l.Customer_ID
WHERE c.Customer_Segment IN ('Premium', 'Corporate')
  AND l.Loan_ID IS NULL
ORDER BY c.Customer_Segment ASC, c.Last_Name ASC;

-- Q24
SELECT t.Transaction_ID,
       t.Transaction_Date,
       t.Transaction_Amount,
       t.Transaction_Channel,
       a.Account_Type,
       CONCAT(c.First_Name, ' ', c.Last_Name) AS Customer_Name,
       b.City AS Branch_City
FROM Transactions t
JOIN Accounts a ON t.Account_ID = a.Account_ID
JOIN Customers c ON a.Customer_ID = c.Customer_ID
JOIN Branches b ON a.Branch_ID = b.Branch_ID
WHERE t.Transaction_Status = 'Failed'
  AND t.Transaction_Amount > 10000
ORDER BY t.Transaction_Amount DESC;


-- SUBQUERIES 
-- Q25
SELECT Account_ID, Customer_ID, Account_Type, Account_Balance
FROM Accounts
WHERE Account_Status = 'Active'
  AND Account_Balance > (SELECT AVG(Account_Balance) FROM Accounts)
ORDER BY Account_Balance DESC;

-- Q26
SELECT Customer_ID, First_Name, Last_Name, Location, Customer_Segment
FROM Customers
WHERE Customer_ID IN (SELECT Customer_ID
    FROM Loans
    WHERE Loan_Status = 'Defaulted')
ORDER BY Last_Name ASC;

-- Q27
SELECT c.Customer_ID, c.First_Name, c.Last_Name, c.Customer_Segment
FROM Customers c
WHERE EXISTS (SELECT 1
    FROM Loans l
    WHERE l.Customer_ID = c.Customer_ID)
AND NOT EXISTS (SELECT 1
    FROM Accounts a
    WHERE a.Customer_ID = c.Customer_ID)
ORDER BY c.Customer_ID ASC;

-- Q29
SELECT c.Customer_ID,
       CONCAT(c.First_Name, ' ', c.Last_Name) AS Customer_Name,
       t.Total_Loans
FROM Customers c
JOIN (SELECT Customer_ID, SUM(Loan_Amount) AS Total_Loans
    FROM Loans
    GROUP BY Customer_ID) t ON c.Customer_ID = t.Customer_ID
WHERE t.Total_Loans > (SELECT AVG(Total_Loans)
                       FROM (SELECT SUM(Loan_Amount) AS Total_Loans
                             FROM Loans
                             GROUP BY Customer_ID) x)
ORDER BY t.Total_Loans DESC;


-- Q29
SELECT a.Account_Type,
       a.Account_ID,
       CONCAT(c.First_Name, ' ', c.Last_Name) AS Customer_Name,
       a.Account_Balance
FROM Accounts a
JOIN Customers c ON a.Customer_ID = c.Customer_ID
WHERE a.Account_Balance = (SELECT MAX(a2.Account_Balance)
    FROM Accounts a2
    WHERE a2.Account_Type = a.Account_Type)
ORDER BY a.Account_Type ASC;
