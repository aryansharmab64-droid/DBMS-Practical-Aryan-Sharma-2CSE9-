/* Q2: Perform Following Query using Employee Table (Retrieving Data) */


/* 1. List all distinct jobs in Employee */
SELECT DISTINCT job
FROM employee;

SELECT * FROM employee;


/* 2. List all information about employees in Department Number 30 */
SELECT *
FROM employee
WHERE deptno = 30;

SELECT * FROM employee;


/* 3. Find all department numbers with department names greater than 20 */
SELECT deptno, dname
FROM department
WHERE deptno > 20;

SELECT * FROM department;


/* 4. Find all information about all the managers as well as the clerks in department 30 */
SELECT *
FROM employee
WHERE deptno = 30
AND job IN ('MANAGER','CLERK');

SELECT * FROM employee;


/* 5. List the Employee name, Employee numbers and department of all clerks */
SELECT ename, empno, deptno
FROM employee
WHERE job = 'CLERK';

SELECT * FROM employee;


/* 6. Find all managers not in department 30 */
SELECT *
FROM employee
WHERE job = 'MANAGER'
AND deptno <> 30;

SELECT * FROM employee;


/* 7. List information about all Employees in department 10 who are not managers or clerks */
SELECT *
FROM employee
WHERE deptno = 10
AND job NOT IN ('MANAGER','CLERK');

SELECT * FROM employee;


/* 8. Find Employees and jobs earning between 1200 and 1400 */
SELECT ename, job
FROM employee
WHERE sal BETWEEN 1200 AND 1400;

SELECT * FROM employee;


/* 9. List Name and Department Number of employees who are clerks, analysts or salesmen */
SELECT ename, deptno
FROM employee
WHERE job IN ('CLERK','ANALYST','SALESMAN');

SELECT * FROM employee;


/* 10. List Name and Department Number of employees whose names begin with M */
SELECT ename, deptno
FROM employee
WHERE ename LIKE 'M%';

SELECT * FROM employee;
