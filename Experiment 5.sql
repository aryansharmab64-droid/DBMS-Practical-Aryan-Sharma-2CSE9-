/* Q5: Perform the following Aggregate and String Function queries using Employee Table */


/* 1. Display the total number of employees working in the company */
SELECT COUNT(*) total_employees
FROM employee;


/* 2. Display the total salary being paid to all employees */
SELECT SUM(sal) total_salary
FROM employee;


/* 3. Display the maximum salary from employee table */
SELECT MAX(sal) max_salary
FROM employee;


/* 4. Display the minimum salary from employee table */
SELECT MIN(sal) min_salary
FROM employee;


/* 5. Display the average salary from employee table */
SELECT AVG(sal) avg_salary
FROM employee;


/* 6. Display the maximum salary being paid to Clerks */
SELECT MAX(sal)
FROM employee
WHERE job = 'CLERK';


/* 7. Display the maximum salary being paid in department number 20 */
SELECT MAX(sal)
FROM employee
WHERE deptno = 20;


/* 8. Display the minimum salary paid to any Salesman */
SELECT MIN(sal)
FROM employee
WHERE job = 'SALESMAN';


/* 9. Display the average salary drawn by Managers */
SELECT AVG(sal)
FROM employee
WHERE job = 'MANAGER';


/* 10. Display the total salary drawn by Analyst working in department number 40 */
SELECT SUM(sal)
FROM employee
WHERE job = 'ANALYST'
AND deptno = 40;


/* 11. Display the names of the employees in Uppercase */
SELECT UPPER(ename)
FROM employee;


/* 12. Display the names of the employees in Lowercase */
SELECT LOWER(ename)
FROM employee;


/* 13. Display the names of the employees in Proper case */
SELECT CONCAT(UCASE(LEFT(ename,1)), LCASE(SUBSTRING(ename,2)))
FROM employee;


/* 14. Display the length of your name using appropriate function */
SELECT LENGTH('ARYAN') name_length;


/* 15. Display the length of all the employee names */
SELECT ename, LENGTH(ename) length
FROM employee;
