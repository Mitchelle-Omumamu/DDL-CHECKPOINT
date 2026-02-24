CREATE DATABASE company_db;

CREATE TABLE department(
num_s INT PRIMARY KEY,
department_label VARCHAR(255) NOT NULL,
managers_name VARCHAR(255)
);
SELECT * FROM department;

CREATE TABLE employees(
num_e INT PRIMARY KEY,
employee_name VARCHAR(255),
position VARCHAR(255),
salary DECIMAL(10,2) CHECK(salary>=0),
num_s INT,
CONSTRAINT FK_department_employees
FOREIGN KEY (num_s)
REFERENCES department(num_s)
);
SELECT * FROM employees;

CREATE TABLE project (
num_p INT PRIMARY KEY,
title VARCHAR(255),
startdate DATE,
enddate DATE,
num_s INT,
CONSTRAINT FK_department_project
FOREIGN KEY (num_s)
REFERENCES department(num_s)
);
SELECT * FROM project;

CREATE TABLE employees_project (
employee_role VARCHAR(255),
num_e INT,
num_p INT,
CONSTRAINT FK_employees_project_employees
FOREIGN KEY (num_e)
REFERENCES employees(num_e),

CONSTRAINT FK_employees_project_project
FOREIGN KEY(num_p)
REFERENCES project(num_p)
);
SELECT * FROM employees_project;

