/* Common Table Expression (CTE)
A CTE allows you to divide a complex SQL problem into a smaller, managable tasks,
gives each task a name, and use their results to solve the final business problem.
*/
-- SYNTAX

/* WITH cte_name AS    
   (SELECT column1,column2
   FROM table_name
   )
   
SELECT * FROM Cte_name;
*/

/* WITH - keyword used to define a CTE
cte_name -Name given to the intermediate result
AS - defines the query assosiated with 
Final select- consumes the CTE result
*/

-- break the problem statement

/* step.1  Calculate the average salary of each department
   step.2 compare every employees salary with their department salary.
   
   step.3 retrive employees earning above their department salary.
*/

-- approach 1 is using subquery
USE HR;

SELECT
	   e.employee_id,
       e.first_name,
       e.salary,
       e.department_id
FROM EMPLOYEES e
WHERE e.salary  > (SELECT AVG (salary) FROM employees
                      WHERE department_id =e.department_id);
                      
	-- USING CTE
    
WITH dept_avg AS 
(    SELECT department_id,AVG(salary) as avg_salary
FROM employees
WHERE department_id IS NOT NULL
GROUP BY department_id
)

SELECT e.employee_id,e.first_name,
       e.salary,e.department_id,d.avg_salary
FROM employees e
INNER JOIN dept_avg d
ON e.department_id = d.department_id
WHERE e.salary > d.avg_salary;

SELECT* FROM DEPT_AVG;

-- multiple CTEs

/* Busines problem 

THE management wants to identify departments where:
   - at least five employees are working 
   - the departments avarage salary is higher than the companies average salary
   the report shoud include department_namE, PAYROLL,AND AVERAGE SALARY.*/
   
   -- CTE1 = department_summary count,sum,avg
   
   WITH dept_summary AS (
   SELECT
		department_id,
		COUNT(*) AS employee_count,
		SUM(salary) AS total_payroll,
		AVG(salary) AS avg_salary
   FROM  Employees
   WHERE department_id IS NOT NULL
   GROUP BY department_id
   ),

 company_summary AS
     ( SELECT AVG(salary) AS company_avg
      FROM employees
      )
      
      
select d.department_name,ds.employee_count,
ds.total_payroll,
ROUND(ds.avg_salary,2) AS dept_avg,
ROUND(cs.company_avg,2)AS company_avg
FROM dept_summary ds
JOIN departments d
     ON ds.department_id = d.department_id
CROSS JOIN company_summary cs
WHERE ds.employee_count >=5
AND ds.avg_salary > cs.company_avg;


-- use case 3  CTE for windoe function
/* busines problem 

the hr manager wants to identify thr top three saalary ranks in every department for compensation analysis.

first calculate the rank of each employees  within their department

*/

WITH ranked_employees as 
(  SELECT employee_id,first_name,
          department_id,salary,
          dense_rank() OVER (PARTITION BY department_id ORDER BY salary DESC)
          AS salary_rank
   FROM employees
   WHERE department_id IS NOT NULL
   
   )
   
   SELECT* FROM ranked_employees
   WHERE salary_rank <=3
   
   ORDER BY department_id,salary_rank;
   
   
  -- recursive cte:
  /* CEO asks: i want to see the full reporting chain 
  - every employee ,how many levels deep they are from me , and their path to the top*/
  
  WITH RECURSIVE  org_chart AS (
	-- Anchor
	SELECT 
       Employee_id,
       first_name,
		last_name,
        manager_id,
        job_id,
		1 AS org_level,
		CAST(first_name as CHAR(1000))
		AS reporting_chain
	FROM employees
    WHERE MANAGER_ID IS NULL
    
     UNION ALL
    -- Recursive
    SELECT
      e.employee_id,
      e.first_name,
      e.last_name,
	  e.manager_id,e.job_id,
	  oc.org_level + 1,
      CONCAT(oc.reporting_chain,'->',e.first_name)
	FROM employees e
    INNER JOIN org_chart oc
    ON E.MANAGER_ID = OC.EMPLOYEE_ID)
    
SELECT ORG_LEVEL,
 FIRST_NAME,
 LAST_NAME,
 JOB_ID,
 REPORTING_CHAIN FROM ORG_CHART
 ORDER BY ORG_LEVEL,
 LAST_NAME;
    
    
  