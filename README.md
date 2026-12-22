<div align="center">

# 🗄️ DataTransformer

### Transform raw tables into meaningful insights with SQL

![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-F29111?style=for-the-badge&logo=databricks&logoColor=white)
![Queries](https://img.shields.io/badge/Queries-17-success?style=for-the-badge)
![Tables](https://img.shields.io/badge/Tables-3-blueviolet?style=for-the-badge)
![Level](https://img.shields.io/badge/Level-Beginner→Intermediate-ff69b4?style=for-the-badge)

*A hands-on MySQL practice project covering joins, subqueries, date & string functions, window functions and conditional logic.*

</div>

---

## 📑 Table of Contents

- [✨ Overview](#-overview)
- [🧰 Tech Stack](#-tech-stack)
- [📁 Project Structure](#-project-structure)
- [🗺️ Database Design](#️-database-design)
- [📊 Sample Data](#-sample-data)
- [🔍 Queries Covered](#-queries-covered)
- [📤 Sample Output](#-sample-output)
- [🚀 Getting Started](#-getting-started)
- [🎯 Key Learnings](#-key-learnings)
- [👩‍💻 Author](#-author)

---

## ✨ Overview

**DataTransformer** is a single SQL script that:

1. 🧹 Drops and recreates the `DataTransformer` database
2. 🏗️ Creates the `Customers`, `Orders` and `Employees` tables
3. 📥 Inserts ready-to-use sample data
4. 🔎 Runs **17 queries**, each demonstrating one SQL concept

> 💡 Perfect for revising SQL basics, interview preparation, or as a portfolio project.

---

## 🧰 Tech Stack

| Tool | Purpose |
|:---:|:---|
| 🐬 **MySQL 8.0+** | Database engine (window functions need 8.0+) |
| 📝 **SQL** | Query language |
| 🖥️ **MySQL Workbench / CLI** | Running the script |

---

## 📁 Project Structure

```
DataTransformer/
│
├── 📄 main.sql     # Main script: database, tables, sample data & 17 queries
├── 📄 Output.txt   # Output / results of the queries
└── 📘 README.md    # Project documentation
```

### 🧱 Inside the SQL Script

```
main.sql
│
├── 🏗️ Setup
│   ├── DROP / CREATE DATABASE DataTransformer
│   └── USE DataTransformer
│
├── 📦 Tables & Data
│   ├── Customers   (7 rows)
│   ├── Orders      (10 rows)
│   └── Employees   (6 rows)
│
└── 🔍 Queries
    ├── 1–4    Joins
    ├── 5–6    Subqueries
    ├── 7–9    Date functions
    ├── 10–13  String functions
    ├── 14–15  Window functions
    └── 16–17  CASE statements
```

---

## 🗺️ Database Design

The database is drawn as a **metro map**: every table is a metro line and every column is a station.
The **Customers** and **Orders** lines meet at the `CustomerID` interchange (one customer can place many orders), while the **Employees** line runs on its own.

```text
🟣 CUSTOMERS LINE                             🟢 ORDERS LINE
┃                                             ┃
┃                                             🟡 OrderID       INT     PK
┃                                             ┃
🟡 CustomerID       INT     PK ═══ 1 : N ═══► 🔗 CustomerID    INT     FK
┃                                             ┃
🟣 FirstName        VARCHAR                   🟢 OrderDate     DATE
┃                                             ┃
🟣 LastName         VARCHAR                   🟢 TotalAmount   DECIMAL
┃
🟣 Email            VARCHAR
┃
🟣 RegistrationDate DATE

🟠 EMPLOYEES LINE   (standalone, no connection)
┃
🟡 EmployeeID       INT     PK
┃
🟠 FirstName        VARCHAR
┃
🟠 LastName         VARCHAR
┃
🟠 Department       VARCHAR
┃
🟠 HireDate         DATE
┃
🟠 Salary           DECIMAL

🟡 primary key   🔗 foreign key (interchange)   ┃ = line   one row = one column
```

<details>
<summary><b>📋 View table details</b></summary>

<br>

**👥 Customers**

| Column | Type | Key |
|---|---|:---:|
| CustomerID | INT | 🔑 PK |
| FirstName | VARCHAR(50) | |
| LastName | VARCHAR(50) | |
| Email | VARCHAR(100) | |
| RegistrationDate | DATE | |

**🛒 Orders**

| Column | Type | Key |
|---|---|:---:|
| OrderID | INT | 🔑 PK |
| CustomerID | INT | 🔗 FK → Customers |
| OrderDate | DATE | |
| TotalAmount | DECIMAL(10,2) | |

**💼 Employees**

| Column | Type | Key |
|---|---|:---:|
| EmployeeID | INT | 🔑 PK |
| FirstName | VARCHAR(50) | |
| LastName | VARCHAR(50) | |
| Department | VARCHAR(50) | |
| HireDate | DATE | |
| Salary | DECIMAL(10,2) | |

</details>

---

## 📊 Sample Data

| 👥 Customers | 🛒 Orders | 💼 Employees |
|:---:|:---:|:---:|
| **7** rows | **10** rows | **6** rows |

**Practice-friendly details:**

- 🙋 **Kevin Patel (ID 7)** has no orders, which makes the `LEFT JOIN` result interesting
- ✂️ **Robert Brown (ID 3)** has extra spaces in his email, perfect for `TRIM()`

---

## 🔍 Queries Covered

| # | 🏷️ Topic | 🧠 Concept |
|:---:|---|---|
| 1 | Inner Join | Customers with their orders |
| 2 | Left Join | All customers, even without orders |
| 3 | Right Join | All orders with matching customers |
| 4 | Full Outer Join | `LEFT JOIN` + `UNION` + `RIGHT JOIN` |
| 5 | Subquery | Customers with above-average orders |
| 6 | Subquery | Employees earning above average |
| 7 | `YEAR()` / `MONTH()` | Extract date parts |
| 8 | `DATEDIFF()` | Days between order and today |
| 9 | `DATE_FORMAT()` | Format like `01-Jul-2023` |
| 10 | `CONCAT()` | Build full names |
| 11 | `REPLACE()` | Replace text in strings |
| 12 | `UPPER()` / `LOWER()` | Change text case |
| 13 | `TRIM()` | Clean extra spaces |
| 14 | Window Function | Running total with `SUM() OVER()` |
| 15 | Window Function | Ranking with `RANK() OVER()` |
| 16 | `CASE` | Order discount categories |
| 17 | `CASE` | Salary categories |

<details>
<summary><b>🔗 Joins (Queries 1–4)</b></summary>

```sql
-- Query 1: INNER JOIN
SELECT c.CustomerID, c.FirstName, c.LastName,
       o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID;

-- Query 4: FULL OUTER JOIN (simulated in MySQL)
SELECT c.CustomerID, c.FirstName, o.OrderID, o.TotalAmount
FROM Customers c LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
UNION
SELECT c.CustomerID, c.FirstName, o.OrderID, o.TotalAmount
FROM Customers c RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;
```

</details>

<details>
<summary><b>🧩 Subqueries (Queries 5–6)</b></summary>

```sql
-- Query 5: Customers with orders above the average amount
SELECT * FROM Customers WHERE CustomerID IN (
    SELECT CustomerID FROM Orders
    WHERE TotalAmount > (SELECT AVG(TotalAmount) FROM Orders)
);

-- Query 6: Employees earning above average salary
SELECT * FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees);
```

</details>

<details>
<summary><b>📅 Date & String Functions (Queries 7–13)</b></summary>

```sql
-- Query 8: Date difference
SELECT OrderID, OrderDate, CURDATE() AS CurrentDate,
       DATEDIFF(CURDATE(), OrderDate) AS DaysDifference
FROM Orders;

-- Query 9: Date format
SELECT OrderID, DATE_FORMAT(OrderDate, '%d-%b-%Y') AS FormatDate
FROM Orders;

-- Query 13: Remove extra spaces
SELECT CustomerID, Email, TRIM(Email) AS CleanEmail
FROM Customers;
```

</details>

<details>
<summary><b>🪟 Window Functions (Queries 14–15)</b></summary>

```sql
-- Query 14: Running total
SELECT OrderID, OrderDate, TotalAmount,
       SUM(TotalAmount) OVER (ORDER BY OrderDate, OrderID) AS RunningTotal
FROM Orders;

-- Query 15: Ranking orders by amount
SELECT OrderID, TotalAmount,
       RANK() OVER (ORDER BY TotalAmount DESC) AS OrderRank
FROM Orders;
```

> ⚠️ **Tip:** `RANK` is a reserved word in MySQL 8, so use an alias like `OrderRank`.

</details>

<details>
<summary><b>🎛️ CASE Logic (Queries 16–17)</b></summary>

```sql
-- Query 16: Discount categories
SELECT OrderID, TotalAmount,
  CASE
    WHEN TotalAmount > 1000 THEN '10% Discount'
    WHEN TotalAmount > 500  THEN '5% Discount'
    ELSE 'No Discount'
  END AS Discount
FROM Orders;

-- Query 17: Salary categories
SELECT EmployeeID, FirstName, Salary,
  CASE
    WHEN Salary > 55000  THEN 'High'
    WHEN Salary >= 45000 THEN 'Medium'
    ELSE 'Low'
  END AS SalaryCategory
FROM Employees;
```

</details>

### 🏷️ Business Rules

| 🛒 Order Amount | 🎁 Discount | | 💼 Salary | 📈 Category |
|:---:|:---:|:---:|:---:|:---:|
| Above 1000 | 🟢 10% | | Above 55000 | 🟢 High |
| Above 500 | 🟡 5% | | 45000 – 55000 | 🟡 Medium |
| 500 or less | ⚪ None | | Below 45000 | 🔴 Low |

---

## 📤 Sample Output

Here are a few results from the script. The full output is saved in `Output.txt`.

<details open>
<summary><b>🧩 Query 5: Customers with above-average orders</b></summary>

<br>

The average order amount is **845.125**, so only orders above that qualify.

| CustomerID | FirstName | LastName | Email | RegistrationDate |
|:---:|---|---|---|:---:|
| 2 | Jane | Smith | jane.smith@gmail.com | 2021-11-02 |
| 3 | Robert | Brown | robert@email.com | 2022-05-10 |
| 5 | David | Miller | david@email.com | 2023-06-15 |

</details>

<details>
<summary><b>📈 Query 14: Running total of orders</b></summary>

<br>

| OrderID | OrderDate | TotalAmount | RunningTotal |
|:---:|:---:|---:|---:|
| 101 | 2023-07-01 | 150.50 | 150.50 |
| 102 | 2023-07-03 | 200.75 | 351.25 |
| 103 | 2023-07-05 | 600.00 | 951.25 |
| 104 | 2023-07-10 | 1200.00 | 2151.25 |
| 105 | 2023-08-01 | 450.00 | 2601.25 |
| 106 | 2023-08-15 | 1500.00 | 4101.25 |
| 107 | 2023-09-01 | 750.00 | 4851.25 |
| 108 | 2023-09-10 | 2500.00 | 7351.25 |
| 109 | 2023-10-01 | 300.00 | 7651.25 |
| 110 | 2023-10-15 | 800.00 | 8451.25 |

</details>

<details>
<summary><b>🏅 Query 15: Ranking orders by amount</b></summary>

<br>

| OrderID | TotalAmount | OrderRank |
|:---:|---:|:---:|
| 108 | 2500.00 | 🥇 1 |
| 106 | 1500.00 | 🥈 2 |
| 104 | 1200.00 | 🥉 3 |
| 110 | 800.00 | 4 |
| 107 | 750.00 | 5 |
| 103 | 600.00 | 6 |
| 105 | 450.00 | 7 |
| 109 | 300.00 | 8 |
| 102 | 200.75 | 9 |
| 101 | 150.50 | 10 |

</details>

<details>
<summary><b>💼 Query 17: Employee salary categories</b></summary>

<br>

| EmployeeID | FirstName | Salary | SalaryCategory |
|:---:|---|---:|:---:|
| 1 | Mark | 50000.00 | 🟡 Medium |
| 2 | Susan | 55000.00 | 🟡 Medium |
| 3 | John | 70000.00 | 🟢 High |
| 4 | Alice | 40000.00 | 🔴 Low |
| 5 | David | 60000.00 | 🟢 High |
| 6 | Emma | 30000.00 | 🔴 Low |

</details>

---

## 🚀 Getting Started

**1️⃣ Install** MySQL 8.0 or later and MySQL Workbench

**2️⃣ Clone** the repository

```bash
git clone <your-repo-url>
cd DataTransformer
```

**3️⃣ Run** the script

```bash
mysql -u root -p < main.sql
```

Or open the file in MySQL Workbench and press ⚡ **Execute**.

**4️⃣ Explore** the result grids for each query, or check `Output.txt` for the saved output 🎉

> ⚠️ **Warning:** The script begins with `DROP DATABASE IF EXISTS DataTransformer;`. Any existing database with this name will be deleted.

---

## 🎯 Key Learnings

- ✅ Primary keys, foreign keys and table relationships
- ✅ INNER, LEFT, RIGHT and simulated FULL OUTER joins
- ✅ Nested subqueries with aggregate functions
- ✅ Date manipulation: `YEAR`, `MONTH`, `DATEDIFF`, `DATE_FORMAT`
- ✅ String cleaning: `CONCAT`, `REPLACE`, `UPPER`, `LOWER`, `TRIM`
- ✅ Window functions: running totals and ranking
- ✅ Conditional logic with `CASE`

---

## 👩‍💻 Author

<div align="center">

**Asti Sojitra**

⭐ If you found this project helpful, give it a star! ⭐

*Happy Querying! 🚀*

</div>