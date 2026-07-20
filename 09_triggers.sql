CREATE DATABASE hr_employee_attrition;

USE hr_employee_attrition;
CREATE TABLE EmployeeLog
(
    LogID INT AUTO_INCREMENT PRIMARY KEY,
    Message VARCHAR(200),
    LogTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //

CREATE TRIGGER Employeedelete
AFTER DELETE
ON employees
FOR EACH ROW
BEGIN
    INSERT INTO EmployeeLog(Message)
    VALUES(CONCAT('Employee deleted: ', OLD.EmployeeNumber));
END //

DELIMITER ;


