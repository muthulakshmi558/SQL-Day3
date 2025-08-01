CREATE DATABASE employee_db;

USE employee_db;
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(100),
    salary DECIMAL(10,2),
    dept_id INT,
    manager_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
    FOREIGN KEY (manager_id) REFERENCES employees(emp_id)
);

-- Departments
INSERT INTO departments VALUES
(1, 'HR'),
(2, 'Sales'),
(3, 'IT'),
(4, 'Finance');

-- Employees
INSERT INTO employees VALUES
(101, 'Arun', 60000, 1, NULL),     -- Manager
(102, 'Priya', 50000, 1, 101),
(103, 'Ravi', 40000, 2, 101),
(104, 'Kumar', 45000, 2, 101),
(105, 'Meena', 70000, 3, NULL),    -- Manager
(106, 'Divya', 65000, 3, 105),
(107, 'Ajay', 30000, 2, 103);

-- 📊 3. Average Salary per Department
SELECT d.dept_name, AVG(e.salary) AS avg_salary
FROM employees e
INNER JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name;

SELECT d.dept_name, COUNT(e.emp_id) AS employee_count
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_name;

SELECT d.dept_name, COUNT(e.emp_id) AS employee_count
FROM departments d
JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_name
HAVING COUNT(e.emp_id) > 5;

 -- my own
SELECT e.name AS employee_name  , d.dept_name AS Department
FROM departments d
INNER JOIN employees e ON d.dept_id=e.dept_id
GROUP BY e.name , d.dept_name;

SELECT d.dept_name, e.name AS employee_name
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id
WHERE e.emp_id IS NULL;

SELECT 
  e1.name AS employee_name,
  e2.name AS manager_name
FROM employees e1
LEFT JOIN employees e2 ON e1.manager_id = e2.emp_id;
