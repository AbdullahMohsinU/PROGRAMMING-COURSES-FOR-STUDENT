select * from job
select * from Projects

--Find departments that don’t have any employees.

--List employees who are not working on any project.

--List each department with the number of employees in it.

-- List all projects along with their department names.


--List all departments and their projects (include departments without any projects).


CREATE TABLE Projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget DECIMAL(12,2),
    employee_id INT,  -- FK to Employees table
    FOREIGN KEY (employee_id) REFERENCES Employees(employee_id)
);

-- intert data project 

INSERT INTO Projects (project_id, project_name, start_date, end_date,
budget, employee_id) VALUES
(1, 'Inventory Revamp', '2023-01-01', '2023-06-30', 50000.00, 101),
(2, 'CRM Upgrade', '2023-02-15', '2023-09-15', 75000.00, 102),
(3, 'E-Commerce Expansion', '2023-03-01', '2023-10-01', 90000.00, 103),
(4, 'Mobile App Redesign', '2023-04-10', '2023-12-20', 65000.00, 104),
(5, 'Network Security Audit', '2023-05-05', '2023-08-31', 30000.00, 105),
(6, 'Customer Survey Analysis', '2023-06-01', '2023-10-01', 20000.00, 106),
(7, 'Website SEO Optimization', '2023-06-15', '2023-09-15', 15000.00, 107),
(8, 'Payroll Automation', '2023-07-01', '2023-11-30', 48000.00, 108),
(9, 'Cloud Migration', '2023-07-15', '2024-01-15', 120000.00, 109),
(10, 'Data Center Upgrade', '2023-08-01', '2024-02-28', 95000.00, 110);
INSERT INTO Projects (project_id, project_name, start_date, end_date,
budget, employee_id)
VALUES (11, 'Unassigned Project Alpha', '2023-09-01', NULL, 40000.00, NULL);