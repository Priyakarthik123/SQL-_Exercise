USE HR;
SELECT* FROM employees;
SELECT first_name,last_name,salary
FROM employees;
SELECT DISTINCT job_id
FROM employees;
SELECT* FROM employees
WHERE department_id=60;

SELECT country_name
FROM countries
WHERE region_id = 3;

SELECT first_name,last_name,salary
FROM employees
WHERE salary>10000;

SELECT * FROM employees
WHERE last_name LIKE 'K%';

SELECT first_name,
hire_date
FROM employees
WHERE hire_date BETWEEN '01-01-1995' AND '31-12-1997';


SELECT location_id
FROM locations
WHERE state_province IS NULL;

SELECT first_name,salary
FROM employees
WHERE job_id IN ('IT_PROG','SA_REP');

SELECT first_name,salary
FROM employees
ORDER BY salary DESC;

SELECT COUNT(*) as TotalCount
FROM Employees;

SELECT AVG(salary) AS Average_salary
FROM employees;

SELECT job_id, MAX(salary) as HighestSalary,
   MIN(salary) as LowestSalary
   FROM Employees
   GROUP BY job_id;
   
   SELECT department_id, SUM(salary) as totalsalary
   FROM employees
   WHERE department_id = 50;
   
   select department_id,COUNT(department_id) as numberofemployees
   FROM Employees
   GROUP BY department_id;
   
   SELECT job_id,AVG(Salary) as Avarage_salary
   FROM Employees
   GROUP BY job_id
   HAVING AVG(salary) > 8000;
   
   SELECT CONCAT(first_name,' ',last_name) as fullname
   from employees;
   
   SELECT* FROM employees
   LIMIT 5;
   SELECT COUNT(*) AS employees_recieved_commision
   FROM employees
   WHERE commission_pct is not null;
   
   
   
   
   
   













