CREATE DATABASE hr_employee_attrition;

USE hr_employee_attrition;

WITH DepartmentAverage AS
(
    SELECT Department,
           AVG(MonthlyIncome) AS AvgSalary
    FROM employees
    GROUP BY Department
)
SELECT e.EmployeeNumber,
       e.Department,
       e.MonthlyIncome
FROM employees e
JOIN DepartmentAverage d
ON e.Department = d.Department
WHERE e.MonthlyIncome > d.AvgSalary;



