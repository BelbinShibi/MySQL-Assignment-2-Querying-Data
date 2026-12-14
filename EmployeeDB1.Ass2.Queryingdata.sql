SHOW DATABASES;
USE employee;

SELECT DISTINCT salary
FROM Employees;

SELECT
    age AS Employee_Age,
    salary AS Employee_Salary
FROM Employees;

SELECT *
FROM Employees
WHERE salary > 50000
AND hire_date < '2016-01-01';

DESCRIBE Employees;
SELECT * FROM Employees;
INSERT INTO Employees
(employee_name, gender, age, hire_date, designation,
 department_id, location_id, salary)
VALUES
('John', 'M', 27, '2026-12-15', '', 1, 1, 60000);

UPDATE Employees
SET designation = 'Data Scientist'
WHERE employee_id = 105;

SELECT *
FROM Employees
ORDER BY department_id ASC, salary DESC;

INSERT INTO Employees
(employee_name, gender, age, hire_date, designation,
 department_id, location_id, salary)
VALUES
('David', 'M', 28, '2018-03-15', 'Data Analyst', 1, 1, 55000),
('Meera', 'F', 26, '2018-07-20', 'Business Analyst', 2, 2, 60000),
('Joseph', 'M', 32, '2018-01-10', 'Data Engineer', 1, 1, 75000),
('Anu', 'F', 25, '2018-09-05', 'HR Analyst', 3, 2, 45000),
('Kevin', 'M', 30, '2018-05-12', 'Financial Analyst', 2, 3, 65000),
('Divya', 'F', 27, '2018-11-18', 'Data Analyst', 1, 3, 58000);

SELECT *
FROM Employees
WHERE hire_date >= '2018-01-01'
AND hire_date < '2019-01-01'
LIMIT 5;

SELECT department_id, SUM(salary) AS Total_Salary
FROM Employees
GROUP BY department_id;

SELECT MIN(age) AS Minimum_Age
FROM Employees;

SELECT location_id, MAX(salary) AS Maximum_Salary
FROM Employees
GROUP BY location_id;

SELECT designation, AVG(salary) AS Average_Salary
FROM Employees
WHERE designation LIKE '%Analyst%'
GROUP BY designation;

SELECT department_id, COUNT(*) AS Total_Employees
FROM Employees
GROUP BY department_id
HAVING COUNT(*) < 3;

SELECT location_id, AVG(age) AS Average_Age
FROM Employees
WHERE gender = 'F'
GROUP BY location_id
HAVING AVG(age) < 30;

--------------------------------JOINS--------------------------------

SELECT e.employee_name, e.designation, d.department_name
FROM Employees e
INNER JOIN Departments d
ON e.department_id = d.department_id;


SELECT d.department_id, d.department_name,
COUNT(e.employee_id) AS Total_Employees
FROM Departments d
LEFT JOIN Employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

SELECT l.location_id, l.location, e.employee_name
FROM Employees e
RIGHT JOIN Location l
ON e.location_id = l.location_id;

DESCRIBE Location;
