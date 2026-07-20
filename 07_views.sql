CREATE DATABASE hr_employee_attrition;

USE hr_employee_attrition;

CREATE VIEW HighIncomeEmployees AS
SELECT *
FROM employees
WHERE MonthlyIncome > 10000;

CREATE VIEW AttritionEmployees AS
SELECT *
FROM employees
WHERE Attrition = 'Yes';
DROP VIEW OvertimeEmployees;
CREATE VIEW OvertimeEmployees AS
SELECT *
FROM employees
WHERE OverTime = 'Yes';


