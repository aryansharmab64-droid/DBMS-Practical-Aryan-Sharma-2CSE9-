/* Q3: Perform the following queries using Employee Table */


/* 1. List all employees and jobs in Department 30 in descending order by salary */
SELECT ename, job
FROM employee
WHERE deptno = 30
ORDER BY sal DESC;

SELECT * FROM employee;


/* 2. List job and Department Number of employees whose names are five letters long, begin with 'A' and end with 'N' */
SELECT job, deptno
FROM employee
WHERE ename LIKE 'A___N';

SELECT * FROM employee;


/* 3. Display the names of employees whose name starts with alphabet 'S' */
SELECT ename
FROM employee
WHERE ename LIKE 'S%';

SELECT * FROM employee;


/* 4. Display the names of employees whose name ends with alphabet 'S' */
SELECT ename
FROM employee
WHERE ename LIKE '%S';

SELECT * FROM employee;


/* 5. Display the names of employees working in department number 10, 20, or 40 OR working as Clerk, Salesman, or Analyst */
SELECT ename
FROM employee
WHERE deptno IN (10,20,40)
OR job IN ('CLERK','SALESMAN','ANALYST');

SELECT * FROM employee;


/* 6. Display employee number and names for employees who earn commission */
SELECT empno, ename
FROM employee
WHERE comm IS NOT NULL
AND comm > 0;

SELECT * FROM employee;


/* 7. Display employee number and total salary for each employee */
SELECT empno, sal + IFNULL(comm,0) total_salary
FROM employee;

SELECT * FROM employee;


/* 8. Display employee number and annual salary for each employee */
SELECT empno, sal * 12 annual_salary
FROM employee;

SELECT * FROM employee;


/* 9. Display the names of all employees working as Clerks and drawing a salary more than 3000 */
SELECT ename
FROM employee
WHERE job = 'CLERK'
AND sal > 3000;

SELECT * FROM employee;


/* 10. Display the names of employees who are working as Clerk, Salesman, or Analyst and drawing a salary more than 3000 */
SELECT ename
FROM employee
WHERE job IN ('CLERK','SALESMAN','ANALYST')
AND sal > 3000;

SELECT * FROM employee;
