CREATE DATABASE hr_employee_attrition;

USE hr_employee_attrition;
DELIMITER //

CREATE PROCEDURE GetEmployeesByDepartment
(
    IN dept VARCHAR(100)
)
BEGIN
    SELECT *
    FROM employees
    WHERE Department = dept;
END //

DELIMITER ;

CALL GetEmployeesByDepartment('Sales');


