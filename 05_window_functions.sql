CREATE DATABASE hr_employee_attrition;

USE hr_employee_attrition;
-- Department average salary
SELECT EmployeeNumber,
       Department,
       MonthlyIncome,
       AVG(MonthlyIncome)
       OVER(PARTITION BY Department) AS DepartmentAverage
FROM employees;

-- Salary ranking
SELECT EmployeeNumber,
       Department,
       MonthlyIncome,
       DENSE_RANK()
       OVER(ORDER BY MonthlyIncome DESC) AS SalaryRank
FROM employees;

-- Previous salary
SELECT EmployeeNumber,
       MonthlyIncome,
       LAG(MonthlyIncome)
       OVER(ORDER BY MonthlyIncome) AS PreviousSalary
FROM employees;

-- Next salary
SELECT EmployeeNumber,
       MonthlyIncome,
       LEAD(MonthlyIncome)
       OVER(ORDER BY MonthlyIncome) AS NextSalary
FROM employees;

