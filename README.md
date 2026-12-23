
# SQL Practical Assessment – Retail Banking Database

A timed MySQL 8 practical assessment completed as part of the Blossom Academy Data Analytics Programme. The assessment consisted of 30 questions to be completed within 2 hours, with a total score of 100 marks.

The project involved creating a retail banking database, importing supplied datasets and writing SQL queries to answer business-related questions about branches, customers, accounts, loans and transactions.

## Skills Demonstrated

| Section | Questions | SQL Concepts |
|---|---|---|
| Database Setup | Q1–Q6 | `CREATE DATABASE`, `CREATE TABLE`, Primary Keys, `NOT NULL` |
| Filtering | Q8–Q13 | `WHERE`, `IN`, `BETWEEN`, `LIKE`, `ORDER BY`, `LIMIT`, `YEAR()` |
| Aggregation | Q14–Q19 | `COUNT`, `SUM`, `AVG`, `ROUND`, `GROUP BY`, `HAVING` |
| Joins | Q20–Q24 | `JOIN`, `LEFT JOIN`, Multi-table Joins, `CONCAT`, `UPPER` |
| Subqueries & Derived Tables | Q25–Q29 | Scalar Subqueries, `IN`, `EXISTS`, `NOT EXISTS`, Derived Tables |

## Database Overview

The assessment uses a retail banking database named `BankingDB`, consisting of five tables containing synthetic banking data supplied with the assessment.

| Table | Rows | Description |
|---|---:|---|
| `Branches` | 120 | Branch names, locations, regions and managers |
| `Customers` | 180 | Customer details, demographics and registration information |
| `Accounts` | 220 | Account types, balances, statuses and branch information |
| `Loans` | 160 | Loan types, amounts, interest rates and repayment statuses |
| `Transactions` | 1,200 | Transaction dates, amounts, channels and merchant categories |

## Assessment Tasks

The practical covered the following areas:

- Creating the database schema and defining table structures.
- Importing CSV datasets into MySQL.
- Filtering records based on specific business conditions.
- Calculating totals, averages and record counts.
- Grouping data to identify trends and patterns.
- Combining information from multiple tables using joins.
- Using subqueries and derived tables to answer more complex questions.

## How to Run

1. Install and start MySQL 8.
2. Enable `local_infile` if using `LOAD DATA` to import CSV files, or use your MySQL client's import wizard.
3. Execute Q1–Q6 in `JOHNBELOVED_KESSIE_SQL_ASSESMENT.sql` to create the `BankingDB` database and its five tables.
4. Import the five CSV files into their corresponding tables.
5. Execute the remaining SQL queries. Each query is organised into labelled sections for easier navigation.

## Files

| File | Description |
|---|---|
| `obed_ahortor_SQL_ASSESMENT.sql` | SQL script containing the assessment solutions. |
| `banking_db connections.pdf` | PDF copy of models created. |
| `SQL Practical Assessment – Retail Banking Database.docx` | Original assessment brief. |
| `Branches.csv` | Branch information dataset. |
| `Customers.csv` | Customer information dataset. |
| `Accounts.csv` | Bank account dataset. |
| `Loans.csv` | Loan information dataset. |
| `Transactions.csv` | Banking transactions dataset. |

## Tools Used

- MySQL 8
- MySQL Workbench
- SQL
