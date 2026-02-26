/* Q4: Perform the following queries using Employee Table */


/* 1. Display the list of employees who joined before 30-June-1980 or after 31-Dec-1981 */
SELECT *
FROM employee
WHERE hiredate < '1980-06-30'
   OR hiredate > '1981-12-31';

SELECT * FROM employee;


/* 2. Display the names of employees whose second alphabet is 'A' */
SELECT ename
FROM employee
WHERE ename LIKE '_A%';

SELECT * FROM employee;


/* 3. Display the names of employees whose name is exactly five characters long */
SELECT ename
FROM employee
WHERE ename LIKE '_____';

SELECT * FROM employee;


/* 4. Display the names of employees whose second alphabet is 'A' */
SELECT ename
FROM employee
WHERE ename LIKE '_A%';

SELECT * FROM employee;


/* 5. Display the names of employees who are not working as Salesman, Clerk, or Analyst */
SELECT ename
FROM employee
WHERE job NOT IN ('SALESMAN','CLERK','ANALYST');

SELECT * FROM employee;


/* 6. Display employee name along with annual salary (sal*12), highest salary first */
SELECT ename, sal*12 annual_salary
FROM employee
ORDER BY annual_salary DESC;

SELECT * FROM employee;


/* 7. Display name, sal, hra (15%), da (10%), pf (5%), and total salary.
   Total salary = sal + hra + da - pf
   Output ordered by total salary */
SELECT
ename,
sal,
sal*0.15 hra,
sal*0.05 pf,
sal*0.10 da,
(sal + sal*0.15 + sal*0.10 - sal*0.05) totalsal
FROM employee
ORDER BY totalsal;

SELECT * FROM employee;


/* 8. Update salary by 10% for employees not eligible for commission */
UPDATE employee
SET sal = sal * 1.10
WHERE comm IS NULL OR comm = 0;

SELECT * FROM employee;


/* 9. Display employees whose salary is more than 3000 after 20% increment */
SELECT ename, sal*1.20 increased_salary
FROM employee
WHERE sal*1.20 > 3000;


/* 10. Display employees whose salary contains at least 3 digits */
SELECT ename, sal
FROM employee
WHERE sal >= 100;
