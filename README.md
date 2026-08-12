
1. Project Title
Employee Database Management System Using MySQL DDL Commands and Constraints
2. Problem Statement
The objective of this project is to design and create an Employee Database using MySQL. The database stores information about employees, departments, and locations.
The project focuses on using DDL (Data Definition Language) commands to create and manage database objects and applying appropriate constraints to maintain data accuracy, consistency, and integrity.
The database should ensure that employee records are properly connected to their respective departments and locations, while preventing invalid, duplicate, or missing data.
3. Database Details
Database Name: employee
The database contains three main tables:
Departments: Stores information about different departments.
Column	Data Type	Constraint
department_id	INT	PRIMARY KEY
department_name	VARCHAR(100)	NOT NULL, UNIQUE
Locations: Stores information about company locations.
Column	Data Type	Constraint
location_id	INT	AUTO_INCREMENT, PRIMARY KEY
location_name	VARCHAR(100)	NOT NULL, UNIQUE
Employees: Stores employee information.
Column	Data Type	Constraint
employee_id	INT	PRIMARY KEY
employee_name	VARCHAR(100)	NOT NULL
gender	CHAR(1)	CHECK (M/F)
age	INT	CHECK (>=18)
hire_date	DATE	DEFAULT CURRENT_DATE
designation	VARCHAR(200)	—
salary	DECIMAL(10,2)	—
department_id	INT	FOREIGN KEY
location_id	INT	FOREIGN KEY

4. List of SQL Concepts Used
The following MySQL concepts were used in this project:
1.CREATE DATABASE 
2.USE 
3.CREATE TABLE 
4.PRIMARY KEY 
5.FOREIGN KEY 
6.NOT NULL 
7.UNIQUE 
8.CHECK 
9.DEFAULT 
10.AUTO_INCREMENT 
11.ALTER TABLE 
12.ADD COLUMN 
13.MODIFY COLUMN 
14.DROP COLUMN 
15.RENAME COLUMN 
16.RENAME TABLE 
17.TRUNCATE TABLE 
18.DROP TABLE 
19.DROP DATABASE 
20.INSERT INTO 
21.SELECT 
22.SHOW DATABASES 
23.SHOW TABLES 
24.DESCRIBE 
25.SHOW CREATE TABLE 
5. Query Explanations
Database Creation
CREATE DATABASE employee;
USE employee;
Creates the employee database and selects it for use.
Table Creation
CREATE TABLE Departments (...);CREATE TABLE Locations (...);CREATE TABLE Employees (...);
Creates the three required tables.
Primary Key
department_id INT PRIMARY KEY
Uniquely identifies each department.


NOT NULL
department_name VARCHAR(100) NOT NULL
Prevents missing department names.
UNIQUE
department_name VARCHAR(100) UNIQUE
Prevents duplicate department names.
AUTO_INCREMENT
location_id INT AUTO_INCREMENT PRIMARY KEY
Automatically generates a new location ID.
CHECK
CHECK (gender IN ('M', 'F'))
Allows only M or F as gender values.
CHECK (age >= 18)
Ensures that an employee's age is at least 18.
DEFAULT
hire_date DATE DEFAULT (CURRENT_DATE)
Automatically assigns the current date when no hire date is provided.
FOREIGN KEY
FOREIGN KEY (department_id)REFERENCES Departments(department_id)
Connects employees with valid departments.
FOREIGN KEY (location_id)REFERENCES Locations(location_id)
Connects employees with valid locations.
ALTER TABLE
Used to modify an existing table.
For example:
ALTER TABLE EmployeesADD COLUMN email VARCHAR(150);
Adds an email column.


TRUNCATE
TRUNCATE TABLE Employees;
Removes all records while keeping the table structure.
DROP
DROP TABLE Employees;
Deletes the Employees table completely.
DROP DATABASE employee;
Deletes the entire database.
INSERT
INSERT INTO Employees (...)VALUES (...);
Adds employee records to the database.
SELECT
SELECT * FROM Employees;
Displays the employee records.
6. Conclusion
This project demonstrates how MySQL can be used to create and manage an Employee Database using DDL commands and constraints. The three tables—Departments, Locations, and Employees—were created with appropriate relationships and data validation rules.
The use of PRIMARY KEY, FOREIGN KEY, NOT NULL, UNIQUE, CHECK, DEFAULT, and AUTO_INCREMENT constraints helps maintain data integrity and prevents invalid or duplicate information.
The project also provided practical experience with database management commands such as CREATE, ALTER, RENAME, TRUNCATE, DROP, INSERT, and SELECT. Overall, the assignment demonstrates the fundamental concepts required to design a structured and reliable relational database using MySQL.
