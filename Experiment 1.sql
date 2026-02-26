Q1
/* Q1: Create Employee_master table with data using Employee table */

DROP TABLE IF EXISTS employee_master;

CREATE TABLE employee_master AS
SELECT * FROM employee;

SELECT * FROM employee_master;


/* Q2: Delete all records from Employee_master whose DeptNo is 10 */

DELETE FROM employee_master
WHERE deptno = 10;

SELECT * FROM employee_master WHERE deptno = 10;


/* Q3: Update salary by 10% for DeptNo 20 in Employee_Master */

UPDATE employee_master
SET sal = sal * 1.10
WHERE deptno = 20;

SELECT * FROM employee_master WHERE deptno = 20;


/* Q4: Modify SAL column to DECIMAL(10,2) in Employee_Master */

ALTER TABLE employee_master
MODIFY sal DECIMAL(10,2);

DESC employee_master;


/* Q5: Drop Employee_master table */

DROP TABLE employee_master;

SHOW TABLES;
