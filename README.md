Project Title

Employee Database Management System Using MySQL DDL Commands and Constraints

Problem Statement

The objective of this project is to design and manage an Employee Database using MySQL DDL commands and constraints.

The database is designed to store and manage information about:

Departments
Locations
Employees

The project demonstrates how SQL can be used to create, modify, and manage database tables while maintaining data integrity, accuracy, and consistency through appropriate constraints.

Objectives

The main objectives of this project are:

To create an Employee database using MySQL.
To create Departments, Locations, and Employees tables.
To apply appropriate primary and foreign key relationships.
To use DDL commands for modifying database structures.
To implement constraints for maintaining data integrity.
To test different constraints using SQL queries.
To understand database verification and table structure commands.
Database Details

Database Name: employee

Tables Used
1. Departments

Stores information about company departments.

Column	Data Type	Constraint
department_id	INT	PRIMARY KEY
department_name	VARCHAR(100)	NOT NULL, UNIQUE
2. Locations

Stores information about company locations.

Column	Data Type	Constraint
location_id	INT	AUTO_INCREMENT, PRIMARY KEY
location_name	VARCHAR(100)	NOT NULL, UNIQUE
3. Employees

Stores employee details.

Column	Data Type	Constraint
employee_id	INT	PRIMARY KEY
employee_name	VARCHAR(100)	NOT NULL
gender	CHAR(1)	CHECK
age	INT	CHECK
hire_date	DATE	DEFAULT CURRENT_DATE
designation	VARCHAR(200)	—
salary	DECIMAL(10,2)	—
department_id	INT	FOREIGN KEY
location_id	INT	FOREIGN KEY
SQL Concepts Used

The following SQL concepts were used in this project:

CREATE DATABASE
USE
CREATE TABLE
ALTER TABLE
ADD COLUMN
MODIFY COLUMN
DROP COLUMN
RENAME COLUMN
RENAME TABLE
TRUNCATE TABLE
DROP TABLE
DROP DATABASE
PRIMARY KEY
FOREIGN KEY
NOT NULL
UNIQUE
CHECK
DEFAULT
AUTO_INCREMENT
INSERT INTO
SELECT
SHOW DATABASES
SHOW TABLES
DESCRIBE
SHOW CREATE TABLE
Tools & Technologies Used
Database: MySQL
SQL Client: MySQL Workbench
Language: SQL
Operating System: Windows
DDL Commands Implemented
Database Creation
CREATE DATABASE employee;
USE employee;
Table Creation

Three tables were created:

Departments
Locations
Employees
ALTER TABLE

The Employees table was modified using:

Adding an email column
Modifying the designation column
Dropping the age column
Renaming the hire date column
RENAME

Tables were renamed using the RENAME TABLE command.

TRUNCATE

The Employees table was truncated to remove all records while keeping its structure.

DROP

The Employees table and Employee database were dropped as part of the DDL practice.

Constraints Implemented
Primary Key

Used to uniquely identify records.

department_id INT PRIMARY KEY
NOT NULL

Prevents missing values.

department_name VARCHAR(100) NOT NULL
UNIQUE

Prevents duplicate values.

department_name VARCHAR(100) UNIQUE
AUTO_INCREMENT

Automatically generates location IDs.

location_id INT AUTO_INCREMENT PRIMARY KEY
CHECK

Validates values entered into the table.

CHECK (gender IN ('MALE', 'FEMALE'))
CHECK (age >= 18)
DEFAULT

Automatically assigns the current date when no hire date is provided.

hire_date DATE DEFAULT (CURRENT_DATE)
FOREIGN KEY

Establishes relationships between tables.

FOREIGN KEY (department_id)
REFERENCES Departments(department_id)
FOREIGN KEY (location_id)
REFERENCES Locations(location_id)
Sample Data

The following departments were inserted:

Human Resources
Finance
Information Technology
Marketing

The following locations were inserted:

Chennai
Bangalore
Hyderabad
Mumbai

Sample employees included:

Employee ID	Employee Name	Designation	Salary
101	Arun Kumar	Data Analyst	55,000
102	Priya Sharma	HR Executive	48,000
103	Rahul Singh	Financial Analyst	65,000
104	Sneha Reddy	Marketing Executive	52,000
105	Vikram Raj	Business Analyst	58,000
Constraint Testing

The following constraints were tested:

Duplicate department name
NULL department name
Duplicate location name
NULL employee name
Invalid gender
Employee age below 18
Invalid department ID
Default current date for hire date

For example, the following query tests the UNIQUE constraint:

INSERT INTO Departments
(department_id, department_name)
VALUES
(5, 'Finance');

Since Finance already exists, MySQL should reject the insertion.

Verification

The database and tables were verified using:

SHOW DATABASES;
SHOW TABLES;
DESCRIBE Departments;
DESCRIBE Locations;
DESCRIBE Employees;

The inserted records were checked using:

SELECT * FROM Departments;
SELECT * FROM Locations;
SELECT * FROM Employees;
Key Learning Outcomes

Through this project, I learned:

How to create and manage a MySQL database.
How to create tables using SQL.
How to modify existing table structures.
How to establish relationships between tables.
How to use different SQL constraints.
How to validate data using CHECK constraints.
How to prevent duplicate and NULL values.
How to use primary and foreign keys.
How to test database constraints.
How to verify database and table structures using MySQL Workbench.
Conclusion

This project demonstrates the practical implementation of MySQL DDL commands and constraints in an Employee Database Management System.

The database was successfully designed with three related tables: Departments, Locations, and Employees. Appropriate constraints were implemented to ensure data integrity and consistency.

The project provided practical knowledge of database creation, table modification, relationships, data validation, and constraint testing using MySQL Workbench.

