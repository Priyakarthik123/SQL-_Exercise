-- USE HR, fetch employee name and department name:
-- joins:
/*
to fetch data from mofe than one table
Types of joins:
1.INNER JOIN
2.LEFT JOIN
3.RIGHT JOIN
4.FULL JOIN
5.SELF JOIN
*/
/*SYNTAX:
SELECT 
FROM TABLE1
JOIN TYPE
TABLE2
ON 
TABLE1.COMMON_COL=TABLE2.COMMON_COL;
*/

SELECT
e.employee_id,e.first_name,d.department_name
FROM Employees e
INNER JOIN Departments d
ON e.department_id = d.department_id;
SELECT
e.employee_id,e.first_name,d.department_name
FROM Employees e
LEFT JOIN Departments d
ON e.department_id = d.department_id;

SELECT
e.employee_id,e.first_name,d.department_name
FROM Employees e
RIGHT JOIN Departments d
ON e.department_id = d.department_id;

SELECT
e.employee_id,e.first_name,d.department_name
FROM Employees e
LEFT JOIN Departments d
ON e.department_id = d.department_id
UNION
SELECT
e.employee_id,e.first_name,d.department_name
FROM Employees e
RIGHT JOIN Departments d
ON e.department_id = d.department_id;

-- FETCH EMPLOYEES WITH THEIR MANAGERS
SELECT  E1.EMPLOYEE_ID,
        E1.FIRST_NAME AS EMP_NAME,
        E2.FIRST_NAME AS MANAGER_NAME
FROM EMPLOYEES E1
INNER JOIN EMPLOYEES E2
ON E2.EMPLOYEE_ID = E1.MANAGER_ID;
SELECT* FROM EMPLOYEES;

SELECT E.employee_id, E.FIRST_NAME,D.location_id,L.city
FROM Employees E
INNER JOIN DEPARTMENTS D
ON D.department_id = E.department_id
INNER JOIN locations L
ON L.location_id = D.location_id
WHERE L.city = 'Seattle';


   



