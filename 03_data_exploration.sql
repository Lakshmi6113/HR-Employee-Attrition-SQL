CREATE DATABASE hr_employee_attrition;

USE hr_employee_attrition;
SELECT COUNT(*) AS TotalEmployees
FROM employees;

SELECT *
FROM employees
LIMIT 10;

SELECT DISTINCT Department
FROM employees;

SELECT DISTINCT JobRole
FROM employees;

SELECT Department,
       COUNT(*) AS TotalEmployees
FROM employees
GROUP BY Department;

SELECT Gender,
       COUNT(*) AS TotalEmployees
FROM employees
GROUP BY Gender;

SELECT Attrition,
       COUNT(*) AS TotalEmployees
FROM employees
GROUP BY Attrition;

SELECT AVG(MonthlyIncome) AS AverageSalary
FROM employees;

SELECT MAX(MonthlyIncome) AS HighestSalary
FROM employees;

SELECT MIN(MonthlyIncome) AS LowestSalary
FROM employees;

SELECT OverTime,
       COUNT(*) AS TotalEmployees
FROM employees
GROUP BY OverTime;

SELECT MaritalStatus,
       COUNT(*) AS TotalEmployees
FROM employees
GROUP BY MaritalStatus;

SELECT Education,
       COUNT(*) AS TotalEmployees
FROM employees
GROUP BY Education;

SELECT BusinessTravel,
       COUNT(*) AS TotalEmployees
FROM employees
GROUP BY BusinessTravel;

