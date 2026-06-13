CREATE DATABASE departments;
USE departments;

CREATE TABLE departments (
    department_id INT PRIMARY KEY ,
    department_name VARCHAR(50)
);

INSERT INTO departments VALUES
('1', 'HR'),
('2', 'IT'),
('3', 'Finance');

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    name VARCHAR(50),
    department_id INT,
    salary INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

INSERT INTO Employees VALUES
    (1, 'Alice', 1 ,50000),
    (2, 'Bob', 2 ,70000),
    (3, 'Charlie', 3 ,60000),
    (4, 'David', 2 ,80000),
    (5, 'Eva', 1 ,55000);

SELECT * FROM departments;
SELECT * FROM Employees;

SELECT e.employee_id,
e.name,
d.department_name FROM Employees e
JOIN Departments d
ON e.department_id = d.department_id;

SELECT * FROM Employees
WHERE salary > (
    SELECT AVG(salary) FROM Employees
    );

SELECT name,salary,
CASE
    WHEN salary > 70000 THEN 'High'
    WHEN salary BETWEEN 50000 AND 70000 THEN 'Medium'
    ELSE 'low'
    END AS salary_level
FROM Employees;

SELECT name,salary,
RANK() OVER (ORDER BY salary DESC) AS rank_number
FROM Employees;