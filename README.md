# Retail Store Sales Analysis — SQL Project

A multi-table MySQL project that builds a small retail store database from scratch and answers business questions about employees, customers, products and sales.

## Overview
- Designed a **4-table relational database** (Employees, Customers, Products, Orders) with primary and foreign keys
- Wrote **20+ SQL queries**, from basic filtering to multi-table JOINs, subqueries and CASE WHEN logic
- Included real-world data problems on purpose (missing salaries, missing prices, orders with no customer or employee) and handled them in the queries

## Database Design

| Table | What it holds | Key |
|---|---|---|
| Employees | Name, department, salary, hire date | `Emp_ID` |
| Customers | Name, city, email | `Cust_ID` |
| Products | Name, category, price | `Product_ID` |
| Orders | Customer, employee, product, quantity, order date | `Order_ID` (foreign keys to the other 3 tables) |

## Business Questions Answered
1. Which products bring in the most revenue?
2. Which customers spend more than 50,000?
3. How many orders does each employee handle?
4. Which departments pay above 50,000 on average?
5. What is the most expensive product in each category?
6. How long has each employee been working (in days)?
7. How do salaries split into High / Medium / Low bands?

## Key Findings
- **Total revenue:** about **35.2M** across all orders
- **Tables** are the top product at **30.48M**, about **87%** of all revenue, so sales depend heavily on one product
- **Hania** is the top customer at **30M**, driven by one large order of 500 tables
- **5 customers** spend more than 50,000
- **Data quality:** one employee has no salary (shown as *Not Assigned*), one product has no price, and 3 orders have no employee assigned. LEFT and RIGHT JOINs keep these rows visible instead of silently dropping them

## Skills Used
- JOINs (LEFT, RIGHT, multi-table)
- Aggregate functions (SUM, AVG, MAX, MIN, COUNT)
- GROUP BY and HAVING
- Subqueries
- CASE WHEN
- String and date functions (UPPER, LENGTH, CONCAT, DATEDIFF)
- NULL handling

## Tools
MySQL Workbench

## Results

### Employees Table
![Employees](screenshots/SQL-Employees%20Table.PNG)

### Salary Category
![Salary Category](screenshots/SQL-Salary%20Category.PNG)

### Total Revenue by Product
![Total Revenue](screenshots/SQL-Total%20Revenue.PNG)

### Customer Spending
![Customer Spending](screenshots/SQL-Customer%20Spending.PNG)

## Files
- `Retail_Store Sales Analysis SQL.sql` — full script: creates the database, inserts the data and runs all queries
- `screenshots/` — query results

## How to Run
1. Open MySQL Workbench.
2. Open `Retail_Store Sales Analysis SQL.sql`.
3. Run the whole script. It creates the `Retail_Store` database, fills the tables and runs every query.

## Connect
Built by **Hadia Ahad** | Data Analyst
- LinkedIn: [linkedin.com/in/hadia-ahad](https://www.linkedin.com/in/hadia-ahad)
- GitHub: [github.com/Hadia3112](https://github.com/Hadia3112)
