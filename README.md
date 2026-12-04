# Fintech Transaction Analysis using SQL & Power BI

## Project Overview
This project analyzes fintech transaction data to understand transaction patterns, payment success rates, failed transactions, customer behavior, and financial performance.

The objective is to convert raw financial transaction records into actionable business insights using SQL queries and an interactive Power BI dashboard.

## Business Objectives
- Monitor total transaction volume and value.
- Analyze successful and failed transactions.
- Identify transaction failure patterns.
- Understand customer transaction behavior.
- Analyze payment methods and transaction trends.
- Monitor financial KPIs.

## Tools & Technologies
- SQL
- MySQL
- Power BI
- Excel
- DAX

## Project Workflow

### 1. Data Preparation
Import transaction data containing:
- Transaction ID
- Customer ID
- Transaction Date
- Transaction Amount
- Payment Method
- Transaction Status
- Merchant Category
- Transaction Type

### 2. Data Cleaning using SQL
- Identify and remove duplicate records.
- Handle NULL values.
- Validate transaction IDs.
- Standardize transaction statuses.
- Check inconsistent transaction amounts.
- Convert date fields into appropriate formats.

### 3. SQL Analysis

Perform business analysis using SQL concepts:

- SELECT, WHERE, ORDER BY
- GROUP BY and HAVING
- Aggregate functions
- CASE WHEN
- Joins
- Subqueries
- CTEs
- Window Functions

### 4. Business Questions

1. What is the total transaction value?
2. What percentage of transactions are successful?
3. What is the transaction failure rate?
4. Which payment method has the highest transaction volume?
5. Which month has the highest transaction value?
6. Which customers perform the most transactions?
7. What are the most common transaction failure patterns?
8. What is the average transaction amount?

## Key KPIs

| KPI | Description |
|---|---|
| Total Transactions | Total number of transactions |
| Total Transaction Value | Sum of transaction amounts |
| Success Rate | Successful transactions / Total transactions × 100 |
| Failure Rate | Failed transactions / Total transactions × 100 |
| Average Transaction Value | Total transaction value / Total transactions |
| Active Customers | Customers who made transactions |
| Failed Transaction Value | Total value of failed transactions |

## Power BI Dashboard

Create an interactive dashboard containing:

### Page 1: Executive Overview
- Total Transactions
- Total Transaction Value
- Success Rate
- Failure Rate
- Monthly Transaction Trends

### Page 2: Transaction Analysis
- Transactions by Payment Method
- Successful vs Failed Transactions
- Transaction Value by Month
- Transaction Type Analysis

### Page 3: Customer Analysis
- Top Customers by Transaction Value
- Customer Transaction Frequency
- Average Transaction Value per Customer

## Repository Structure

```text
Fintech-Transaction-Analysis/
│
├── data/
│   └── fintech_transactions.csv
│
├── sql/
│   └── analysis_queries.sql
│
├── powerbi/
│   └── fintech_dashboard.pbix
│
├── screenshots/
│
├── README.md
└── data_dictionary.md
```

## How to Run the Project

1. Download or clone the repository.
2. Import the dataset into MySQL.
3. Execute the SQL queries from `analysis_queries.sql`.
4. Connect Power BI to the MySQL database or prepared dataset.
5. Create dashboard visuals and measures.
6. Save the dashboard as a `.pbix` file.

## Business Value
This project helps fintech businesses monitor payment performance, identify transaction failures, understand customer activity, and improve payment reliability through data-driven decision-making.

## Future Improvements
- Develop transaction anomaly detection using machine learning.
- Build automated reporting.
- Create customer segmentation.
- Develop predictive models for transaction failure risk.

**Author:** Riya Jain  
**Project Type:** Data Analytics  
**Domain:** Fintech
