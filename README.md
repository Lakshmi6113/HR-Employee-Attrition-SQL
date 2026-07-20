# HR Employee Attrition Analysis using MySQL

## 📌 Project Overview

This project analyzes the IBM HR Employee Attrition dataset using MySQL to uncover employee attrition patterns, salary trends, and workforce insights. It demonstrates SQL skills ranging from basic queries to advanced analytical techniques through real-world business scenarios.

---

## 📂 Dataset

- **Dataset:** IBM HR Analytics Employee Attrition
- **Source:** Kaggle
- **Records:** 1,470 Employees
- **Columns:** 35

The dataset contains employee information including:

- Age
- Department
- Job Role
- Gender
- Monthly Income
- Attrition
- Business Travel
- Education
- Job Satisfaction
- Performance Rating
- Work-Life Balance
- Years at Company
- Overtime
- And more...

---

## 🛠️ Technologies Used

- MySQL 8
- MySQL Workbench
- SQL
- Git & GitHub

---

## 📁 Project Structure

```
HR-Employee-Attrition-SQL/
│
├── dataset/
│   └── HR-Employee-Attrition.csv
│
├── 01_import.sql
├── 02_data_cleaning.sql
├── 03_data_exploration.sql
├── 04_business_analysis.sql
├── 05_window_functions.sql
├── 06_ctes.sql
├── 07_views.sql
├── 08_stored_procedures.sql
├── 09_triggers.sql
│
├── screenshots/
│   ├── employees_table.png
│   ├── department_analysis.png
│   ├── attrition_analysis.png
│   ├── salary_analysis.png
│   ├── window_function.png
│   ├── stored_procedure.png
│   └── trigger_output.png
│
├── README.md
└── LICENSE
```

---

## 📖 SQL Concepts Covered

### Basic SQL
- SELECT
- WHERE
- ORDER BY
- LIMIT
- DISTINCT

### Aggregate Functions
- COUNT()
- SUM()
- AVG()
- MIN()
- MAX()

### Grouping & Filtering
- GROUP BY
- HAVING
- CASE
- IF()

### Joins
- INNER JOIN
- LEFT JOIN
- SELF JOIN

### Subqueries
- Scalar Subqueries
- Correlated Subqueries
- EXISTS

### Window Functions
- ROW_NUMBER()
- RANK()
- DENSE_RANK()
- LAG()
- LEAD()
- AVG() OVER()
- SUM() OVER()

### Common Table Expressions (CTEs)
- Simple CTE
- Recursive CTE

### Database Objects
- Views
- Stored Procedures
- Triggers
- Indexes

---

## 📊 Business Questions Solved

- Count total employees
- Analyze employee distribution by department
- Analyze employee distribution by gender
- Calculate employee attrition
- Identify the department with the highest attrition
- Identify the job role with the highest attrition
- Calculate average salary by department
- Find the highest-paid employees
- Find employees earning above the company average salary
- Find employees earning above their department average salary
- Analyze overtime vs employee attrition
- Calculate average years at the company
- Analyze department-wise job satisfaction
- Create age group analysis
- Rank employee salaries using window functions

---

## 📸 Sample Queries

### Total Employees

```sql
SELECT COUNT(*) AS TotalEmployees
FROM employees;
```

### Department-wise Employees

```sql
SELECT Department,
       COUNT(*) AS TotalEmployees
FROM employees
GROUP BY Department;
```

### Attrition Analysis

```sql
SELECT Attrition,
       COUNT(*) AS TotalEmployees
FROM employees
GROUP BY Attrition;
```

### Average Salary by Department

```sql
SELECT Department,
       ROUND(AVG(MonthlyIncome),2) AS AverageSalary
FROM employees
GROUP BY Department;
```

### Employees Earning Above Department Average

```sql
SELECT EmployeeNumber,
       Department,
       MonthlyIncome
FROM employees e1
WHERE MonthlyIncome >
(
    SELECT AVG(MonthlyIncome)
    FROM employees e2
    WHERE e1.Department = e2.Department
);
```

### Window Function Example

```sql
SELECT EmployeeNumber,
       Department,
       MonthlyIncome,
       AVG(MonthlyIncome)
       OVER(PARTITION BY Department) AS DepartmentAverage
FROM employees;
```

---

## ▶️ How to Run

1. Clone this repository.
2. Open MySQL Workbench.
3. Create a new database.

```sql
CREATE DATABASE hr_employee_attrition;
USE hr_employee_attrition;
```

4. Import the **HR-Employee-Attrition.csv** dataset using the **Table Data Import Wizard**.
5. Execute the SQL files in the following order:

```
01_import.sql
02_data_cleaning.sql
03_data_exploration.sql
04_business_analysis.sql
05_window_functions.sql
06_ctes.sql
07_views.sql
08_stored_procedures.sql
09_triggers.sql
```

---

## 📷 Project Screenshots

The `screenshots` folder contains:

- Employee Table Preview
- Department-wise Analysis
- Attrition Analysis
- Salary Analysis
- Window Function Output
- Stored Procedure Output
- Trigger Output

---

## 🎯 Learning Outcomes

Through this project, I gained hands-on experience with:

- Database creation and management
- Data cleaning using SQL
- Exploratory Data Analysis (EDA)
- Business analysis using SQL
- Window Functions
- Common Table Expressions (CTEs)
- Views
- Stored Procedures
- Triggers
- Query optimization
- Organizing a professional SQL project on GitHub

---

## 🚀 Future Enhancements

- Normalize the database into multiple related tables
- Build an interactive Power BI dashboard
- Create Tableau visualizations
- Perform predictive attrition analysis using Python
- Develop a complete HR Analytics Dashboard

---

## 📚 Dataset Credit

This project uses the **IBM HR Analytics Employee Attrition** dataset available on Kaggle for educational and learning purposes.

---

## 👩‍💻 Author

**Lakshmi k**

---

### ⭐ If you found this project helpful, consider giving it a star on GitHub!# HR-Employee-Attrition-SQL
HR Employee Attrition Analysis using MySQL
