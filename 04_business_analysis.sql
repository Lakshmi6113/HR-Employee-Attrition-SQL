CREATE DATABASE hr_employee_attrition;

USE hr_employee_attrition;
-- Department with highest attrition
SELECT Department,
       COUNT(*) AS EmployeesLeft
FROM employees
WHERE Attrition = 'Yes'
GROUP BY Department
ORDER BY EmployeesLeft DESC;

-- Job role with highest attrition
SELECT JobRole,
       COUNT(*) AS EmployeesLeft
FROM employees
WHERE Attrition = 'Yes'
GROUP BY JobRole
ORDER BY EmployeesLeft DESC;

-- Overtime vs Attrition
SELECT OverTime,
       Attrition,
       COUNT(*) AS TotalEmployees
FROM employees
GROUP BY OverTime, Attrition;

-- Average salary by department
SELECT Department,
       ROUND(AVG(MonthlyIncome),2) AS AverageSalary
FROM employees
GROUP BY Department;

-- Highest salary in each department
SELECT Department,
       MAX(MonthlyIncome) AS HighestSalary
FROM employees
GROUP BY Department;

-- Education field with highest average salary
SELECT EducationField,
       ROUND(AVG(MonthlyIncome),2) AS AverageSalary
FROM employees
GROUP BY EducationField
ORDER BY AverageSalary DESC;

-- Average years at company
SELECT Department,
       ROUND(AVG(YearsAtCompany),2) AS AvgYears
FROM employees
GROUP BY Department;

-- Top 10 highest-paid employees
SELECT EmployeeNumber,
       JobRole,
       Department,
       MonthlyIncome
FROM employees
ORDER BY MonthlyIncome DESC
LIMIT 10;

-- Employees earning above company average
SELECT EmployeeNumber,
       Department,
       MonthlyIncome
FROM employees
WHERE MonthlyIncome >
(
    SELECT AVG(MonthlyIncome)
    FROM employees
);

