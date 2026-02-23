Q1
1. Create Employee_master table with data using Employee
table.
DROP TABLE IF EXISTS employee_master;
CREATE TABLE employee_master AS
SELECT * FROM employee;

SELECT * FROM employee_master;


2. Delete all record into Employee_master whose DeptNo is 10
DELETE FROM employee_master
WHERE deptno = 10;

SELECT * FROM employee_master WHERE deptno = 10;


3. Update 10% in his salary of DEPTNO 20 into
Employee_Master.
UPDATE employee_master
SET sal = sal * 1.10
WHERE deptno = 20;

SELECT * FROM employee_master WHERE deptno = 20;


4. Alter SAL with size 10,2 in Employee_Master.
ALTER TABLE employee_master
MODIFY sal DECIMAL(10,2);

DESC employee_master;

5. Drop Employee_master Table.
DROP TABLE employee_master;

SHOW TABLES;

Q2
Perform Following Query using Employee Table. (Retrieving Data)
1. List all distinct job in Employee.
SELECT DISTINCT job
FROM employee;

SELECT * FROM employee;

2. List all information about employee in Department Number
30.
SELECT *
FROM employee
WHERE deptno = 30;

SELECT * FROM employee;

3. Find all department number with department names greater
than 20.
SELECT deptno, dname
FROM department
WHERE deptno > 20;

SELECT * FROM department;

4. Find all information about all the managers as well as the
clerks in department 30.
SELECT *
FROM employee
WHERE deptno = 30
AND job IN ('MANAGER','CLERK');

SELECT * FROM employee;

5. List the Employee name, Employee numbers and department
of all clerks.
SELECT ename, empno, deptno
FROM employee
WHERE job = 'CLERK';

SELECT * FROM employee;

6. Find all managers not in department 30.
SELECT *
FROM employee
WHERE job = 'MANAGER'
AND deptno <> 30;

SELECT * FROM employee;

7. List information about all Employees in department 10 who
are not manager or clerks.
SELECT *
FROM employee
WHERE deptno = 10
AND job NOT IN ('MANAGER','CLERK');

SELECT * FROM employee;

8. Find Employees and jobs earning between 1200 and 1400.
SELECT ename, job
FROM employee
WHERE sal BETWEEN 1200 AND 1400;

SELECT * FROM employee;

9. List Name and Department Number of employee who are
clerks, analyst or salesman.
SELECT ename, deptno
FROM employee
WHERE job IN ('CLERK','ANALYST','SALESMAN');

SELECT * FROM employee;

10. List Name and Department Number of employee whose names
began with M.


Q3
1. List all employees and jobs in Department 30 in descending
order by salary.
  SELECT ename, job
FROM employee
WHERE deptno = 30
ORDER BY sal DESC;

SELECT * FROM employee;

2. List job and Department Number of employees whose name
are five letters long begin with “A” and end with “N”.
  SELECT job, deptno
FROM employee
WHERE ename LIKE 'A___N';

SELECT * FROM employee;

3. Display the name of employees whose name start with
alphabet S.
  SELECT ename
FROM employee
WHERE ename LIKE 'S%';

SELECT * FROM employee;

4. Display the names of employees whose name ends with
alphabet S.
  SELECT ename
FROM employee
WHERE ename LIKE '%S';

SELECT * FROM employee;

5. Display the names of employees working in department
number 10 or 20 or 40 or employees working as clerks,
salesman or analyst.
  SELECT ename
FROM employee
WHERE deptno IN (10,20,40)
OR job IN ('CLERK','SALESMAN','ANALYST');

SELECT * FROM employee;

6. Display employee number and names for employees who earn
commission.
  SELECT empno, ename
FROM employee
WHERE comm IS NOT NULL
AND comm > 0;

SELECT * FROM employee;

7. Display employee number and total salary for each employee.
SELECT empno, sal + IFNULL(comm,0) AS total_salary
FROM employee;

SELECT * FROM employee;

8. Display employee number and annual salary for each
employee.
  SELECT empno, sal * 12 AS annual_salary
FROM employee;

SELECT empno, sal * 12 AS annual_salary
FROM employee;

SELECT * FROM employee;

9. Display the names of all employees working as clerks and
drawing a salary more than 3,000.
  SELECT ename
FROM employee
WHERE job = 'CLERK'
AND sal > 3000;

SELECT * FROM employee;

10. Display the names of employees who are working as clerk,
salesman or analyst and drawing a salary more than 3,000.
  SELECT ename
FROM employee
WHERE job IN ('CLERK','SALESMAN','ANALYST')
AND sal > 3000;

SELECT * FROM employee;


Q4
  1. Display the list of employees who have joined the company
before 30th June 80 or after 31st Dec 81.
  SELECT *
FROM employee
WHERE hiredate < '1980-06-30'
   OR hiredate > '1981-12-31';

SELECT * FROM employee;

2. Display the names of employees whose names have second
alphabet A in their names.
  SELECT ename
FROM employee
WHERE ename LIKE '_A%';

SELECT * FROM employee;

3. Display the names of employees whose name is exactly five
characters in length
  SELECT ename
FROM employee
WHERE ename LIKE '_____';

SELECT * FROM employee;

4. Display the names of employees whose names have second
alphabet A in their names.
  SELECT ename
FROM employee
WHERE ename LIKE '_A%';

SELECT * FROM employee;

5. Display the names of employees who are not working as
salesman or clerk or analyst.
  SELECT ename
FROM employee
WHERE job NOT IN ('SALESMAN','CLERK','ANALYST');

SELECT * FROM employee;

6. Display the name of the employee along with their annual
salary (sal*12). The name of the employee earning highest
salary should appear first.
  SELECT ename, sal*12 AS annual_salary
FROM employee
ORDER BY annual_salary DESC;

SELECT * FROM employee;

7. Display name, sal, hra, pf, da, totalsal for each employee. The
output should be in the order of total sal, hra 15% of sal, da
10% of sal, pf 5% of sal. Total salary will be (sal*hra*da)-pf.
  SELECT
ename,
sal,
sal*0.15 AS hra,
sal*0.05 AS pf,
sal*0.10 AS da,
(sal + sal*0.15 + sal*0.10 - sal*0.05) AS totalsal
FROM employee
ORDER BY totalsal;
8. Update the salary of each employee by 10% increment who are
not eligible for commission.
  UPDATE employee
SET sal = sal * 1.10
WHERE comm IS NULL OR comm = 0;

SELECT * FROM employee;

9. Display those employees whose salary is more than 3000 after
giving 20% increment.
  SELECT ename, sal*1.20 AS increased_salary
FROM employee
WHERE sal*1.20 > 3000;
10. Display those employees whose salary contains atleast 3 digits.
  SELECT ename, sal
FROM employee
WHERE sal >= 100;


Q5
  1. Display the total number of employee working in the
company.
  SELECT COUNT(*) AS total_employees
FROM employee;

2. Display the total salary being paid to all employees.
  SELECT SUM(sal) AS total_salary
FROM employee;

3. Display the maximum salary from employee table.
  SELECT MAX(sal) AS max_salary
FROM employee;

4. Display the minimum salary from employee table.
  SELECT MIN(sal) AS min_salary
FROM employee;

5. Display the average salary from employee table
  SELECT AVG(sal) AS avg_salary
FROM employee;

6. Display the maximum salary being paid to clerk.
  SELECT MAX(sal)
FROM employee
WHERE job = 'CLERK';

7. Display the maximum salary being paid in dept no 20.
  SELECT MAX(sal)
FROM employee
WHERE deptno = 20;

8. Display the minimum salary paid to any salesman.
  SELECT MIN(sal)
FROM employee
WHERE job = 'SALESMAN';

9. Display the average salary drawn by managers.
  SELECT AVG(sal)
FROM employee
WHERE job = 'MANAGER';

10. Display the total salary drawn by analyst working in dept no
40.
  SELECT SUM(sal)
FROM employee
WHERE job = 'ANALYST'
AND deptno = 40;

11. Display the names of the employee in Uppercase.
  SELECT UPPER(ename)
FROM employee;

12. Display the names of the employee in Lowercase.
  SELECT LOWER(ename)
FROM employee;

13. Display the names of the employee in Proper case.
  SELECT CONCAT(UCASE(LEFT(ename,1)), LCASE(SUBSTRING(ename,2)))
FROM employee;

14. Display the length of Your name using appropriate function.
  SELECT LENGTH('ARYAN') AS name_length;

15. Display the length of all the employee names.
  SELECT ename, LENGTH(ename) AS length
FROM employee;
