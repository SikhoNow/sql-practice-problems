# SQL practice problems for data analysts

30 free SQL practice problems with real business scenarios from India: kirana stores, UPI payments, food delivery, e-commerce, HR and campus placements. Each one comes with sample tables, hints, a reference solution and interview follow-up questions.

Made for college students, freshers and anyone preparing for data analyst interviews. Every solution is tested in SQLite.

**Prefer the browser?** Run and check every problem online, no install needed: [sikhonow.in/sql-practice](https://sikhonow.in/sql-practice)

## How to use this repo

1. Pick a problem below and read its `README.md`.
2. Load the tables with SQLite:
   ```bash
   sqlite3 practice.db < problems/basics/01-top-3-costliest-kirana-orders/setup.sql
   sqlite3 practice.db
   ```
3. Write your query, then compare it with `solution.sql`.
4. Read the explanation and common mistakes on the linked problem page.

The SQL is standard enough to run in PostgreSQL or MySQL with small changes (mainly date functions).

## Problems

### Basics

| # | Problem | Difficulty | Browser |
|---|---|---|---|
| 1 | [Top 3 Costliest Kirana Orders](problems/basics/01-top-3-costliest-kirana-orders) | Easy | [Run online](https://sikhonow.in/sql-practice/top-3-costliest-kirana-orders) |
| 2 | [Clean List of Restaurant Cities](problems/basics/02-clean-distinct-restaurant-cities) | Easy | [Run online](https://sikhonow.in/sql-practice/clean-distinct-restaurant-cities) |

### Filtering

| # | Problem | Difficulty | Browser |
|---|---|---|---|
| 3 | [UPI Payments That Did Not Succeed](problems/filtering/03-upi-payments-not-successful) | Easy | [Run online](https://sikhonow.in/sql-practice/upi-payments-not-successful) |
| 4 | [CSE and ECE Students With 60 to 75 in DBMS](problems/filtering/04-dbms-marks-and-or-precedence) | Easy | [Run online](https://sikhonow.in/sql-practice/dbms-marks-and-or-precedence) |
| 5 | [Find Diwali Coupon Codes With LIKE](problems/filtering/05-diwali-coupon-codes-like-escape) | Easy | [Run online](https://sikhonow.in/sql-practice/diwali-coupon-codes-like-escape) |

### Aggregation

| # | Problem | Difficulty | Browser |
|---|---|---|---|
| 6 | [Kirana Revenue by Category](problems/aggregation/06-kirana-revenue-by-category) | Easy | [Run online](https://sikhonow.in/sql-practice/kirana-revenue-by-category) |
| 7 | [Rated Rides per City: COUNT(*) vs COUNT(column)](problems/aggregation/07-ride-ratings-count-star-vs-count-column) | Easy | [Run online](https://sikhonow.in/sql-practice/ride-ratings-count-star-vs-count-column) |
| 8 | [Duplicate Customer Sign-ups by Phone](problems/aggregation/08-duplicate-customer-signups-by-phone) | Easy | [Run online](https://sikhonow.in/sql-practice/duplicate-customer-signups-by-phone) |
| 9 | [Slow Restaurants: WHERE vs HAVING](problems/aggregation/09-restaurants-having-delivered-orders) | Medium | [Run online](https://sikhonow.in/sql-practice/restaurants-having-delivered-orders) |
| 10 | [UPI Success Rate by Bank](problems/aggregation/10-upi-success-rate-by-bank) | Medium | [Run online](https://sikhonow.in/sql-practice/upi-success-rate-by-bank) |
| 11 | [IPL Season Strike Rate (Ratio of Sums)](problems/aggregation/11-ipl-strike-rate-ratio-of-sums) | Medium | [Run online](https://sikhonow.in/sql-practice/ipl-strike-rate-ratio-of-sums) |

### Joins

| # | Problem | Difficulty | Browser |
|---|---|---|---|
| 12 | [Every Order With Its Customer (LEFT JOIN)](problems/joins/12-orders-with-unknown-customers-left-join) | Easy | [Run online](https://sikhonow.in/sql-practice/orders-with-unknown-customers-left-join) |
| 13 | [Customers Who Never Ordered (NOT IN Trap)](problems/joins/13-customers-who-never-ordered-not-in-null) | Medium | [Run online](https://sikhonow.in/sql-practice/customers-who-never-ordered-not-in-null) |
| 14 | [Headcount per Department, Including Empty Ones](problems/joins/14-department-headcount-including-empty) | Medium | [Run online](https://sikhonow.in/sql-practice/department-headcount-including-empty) |
| 15 | [November Returns per Product: ON vs WHERE](problems/joins/15-monthly-returns-left-join-where-vs-on) | Medium | [Run online](https://sikhonow.in/sql-practice/monthly-returns-left-join-where-vs-on) |
| 16 | [Employees Who Earn More Than Their Manager](problems/joins/16-employees-earning-more-than-manager) | Medium | [Run online](https://sikhonow.in/sql-practice/employees-earning-more-than-manager) |
| 17 | [Driver Fares and Tips Without Double Counting](problems/joins/17-driver-earnings-join-fanout) | Hard | [Run online](https://sikhonow.in/sql-practice/driver-earnings-join-fanout) |

### Subqueries & CTEs

| # | Problem | Difficulty | Browser |
|---|---|---|---|
| 18 | [Deliveries Slower Than Their City Average](problems/subqueries-ctes/18-slower-than-city-average-correlated-subquery) | Medium | [Run online](https://sikhonow.in/sql-practice/slower-than-city-average-correlated-subquery) |
| 19 | [Second Highest Salary (With Ties)](problems/subqueries-ctes/19-second-highest-salary-with-ties) | Medium | [Run online](https://sikhonow.in/sql-practice/second-highest-salary-with-ties) |
| 20 | [Customers Who Bought Every Staple Item](problems/subqueries-ctes/20-customers-who-bought-every-staple) | Hard | [Run online](https://sikhonow.in/sql-practice/customers-who-bought-every-staple) |
| 21 | [Full Reporting Chain With a Recursive CTE](problems/subqueries-ctes/21-reporting-chain-recursive-cte) | Hard | [Run online](https://sikhonow.in/sql-practice/reporting-chain-recursive-cte) |

### Window Functions

| # | Problem | Difficulty | Browser |
|---|---|---|---|
| 22 | [Top 2 CGPAs per Branch (Ties Included)](problems/window-functions/22-top-2-cgpa-per-branch-dense-rank) | Medium | [Run online](https://sikhonow.in/sql-practice/top-2-cgpa-per-branch-dense-rank) |
| 23 | [Running Total of UPI Spend per User](problems/window-functions/23-running-total-upi-spend-per-user) | Medium | [Run online](https://sikhonow.in/sql-practice/running-total-upi-spend-per-user) |
| 24 | [Latest Status of Each Order (Deduplicate History)](problems/window-functions/24-latest-order-status-row-number) | Medium | [Run online](https://sikhonow.in/sql-practice/latest-order-status-row-number) |
| 25 | [Month-over-Month GMV Growth With Missing Months](problems/window-functions/25-monthly-gmv-mom-growth-with-gaps) | Hard | [Run online](https://sikhonow.in/sql-practice/monthly-gmv-mom-growth-with-gaps) |
| 26 | [7-Day Moving Average With Missing Days](problems/window-functions/26-seven-day-moving-average-rides) | Hard | [Run online](https://sikhonow.in/sql-practice/seven-day-moving-average-rides) |
| 27 | [Longest Daily Practice Streak (Gaps and Islands)](problems/window-functions/27-longest-practice-streak-gaps-and-islands) | Hard | [Run online](https://sikhonow.in/sql-practice/longest-practice-streak-gaps-and-islands) |

### Dates

| # | Problem | Difficulty | Browser |
|---|---|---|---|
| 28 | [Orders and Revenue per Month](problems/dates/28-orders-per-month-strftime) | Easy | [Run online](https://sikhonow.in/sql-practice/orders-per-month-strftime) |
| 29 | [Average Delivery Time in Minutes](problems/dates/29-average-delivery-time-minutes-julianday) | Medium | [Run online](https://sikhonow.in/sql-practice/average-delivery-time-minutes-julianday) |
| 30 | [Monthly Cohort Retention (Next-Month Repeat Rate)](problems/dates/30-monthly-cohort-retention) | Hard | [Run online](https://sikhonow.in/sql-practice/monthly-cohort-retention) |

## Topics covered

`SELECT`, `WHERE`, `ORDER BY`, `LIMIT`, `GROUP BY`, `HAVING`, `CASE WHEN`, `INNER JOIN`, `LEFT JOIN`, self joins, subqueries, CTEs, window functions (`ROW_NUMBER`, `RANK`, `LAG`, running totals), date functions and `NULL` handling.

## Contributing

Found a bug in a solution or a better approach? Open an issue with the problem name and your query.

## License

[CC BY 4.0](LICENSE). Use these problems in your classes, study groups or blog. Please credit: "SQL practice problems by SikhoNow (https://sikhonow.in/sql-practice)".

## About SikhoNow

[SikhoNow](https://sikhonow.in) teaches data analysis to Indian college students and freshers: Excel, SQL, Python, Power BI and using AI the smart way, in a live, small-batch program with real projects.

Free resources:
- [Free data analyst skill assessment](https://sikhonow.in/free-assessment): 10 minutes, AI-graded, with an honest report
- [SQL practice in the browser](https://sikhonow.in/sql-practice)
- [Portfolio projects with step-by-step guides](https://sikhonow.in/projects)
- [Free practice datasets](https://github.com/SikhoNow/datasets)
- [Data analytics glossary](https://sikhonow.in/glossary)
- [Free data tools](https://sikhonow.in/tools) and [blog](https://sikhonow.in/blog)
