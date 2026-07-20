CREATE DATABASE hr_employee_attrition;

USE hr_employee_attrition;
-- Rename Age column (remove BOM)
ALTER TABLE employees
RENAME COLUMN `ï»¿Age` TO Age;

-- Check table structure
DESCRIBE employees;

-- Check for duplicate EmployeeNumber
SELECT EmployeeNumber,
       COUNT(*)
FROM employees
GROUP BY EmployeeNumber
HAVING COUNT(*) > 1;

-- Check for missing MonthlyIncome
SELECT *
FROM employees
WHERE MonthlyIncome IS NULL;

