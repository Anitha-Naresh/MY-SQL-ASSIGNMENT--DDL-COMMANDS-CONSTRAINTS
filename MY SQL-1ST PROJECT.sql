-- creating the database
create database Employee;
use Employee;
-- CREATING DEPARTMENT TABLE
create table Department (
  Department_id int PRIMARY KEY,
  Department_name varchar(100)
  );
-- CREATING LOCATION TABLE
create table Location (
  Location_id int PRIMARY KEY,
  Location_name varchar(100)
  );
 -- CREATING EMPLOYEES TABLE
 create table Employees (
  Employee_id int PRIMARY KEY,
  Employee_name varchar(100),
  Gender char(20),
  Age int,
  Hire_date date,
  Designation varchar(100),
  Salary Decimal(10,2),
  Department_id int,
  Location_id int,
  
  constraint fk_employee_department
   FOREIGN KEY (Department_id)
   REFERENCES Department(Department_id),
   
   constraint fk_employee_Location
   FOREIGN KEY (Location_id)
   REFERENCES Location(Location_id)
);  
-- ADDING EMAIL COLUMN
-- ALTER COMMANDS
alter table Employees
add column Email varchar(50);
-- MODIFYING THE COLUMN OF DESIGNATION
alter table Employees
Modify column Designation varchar(100);
-- DROPPING THE COLUMN OF AGE
alter table Employees
Drop column Age;
--  RENAMING HIRE_DATE TO DATE_OF_JOINING
alter table Employees
Rename column hire_date to Date_of_Joining;

-- RENAMING THE TABLE

Rename table Department to Department_info;
Rename table Location to Locations;

-- TRUNCATE EMPLOYEES TABLE
Truncate table Employees;

-- DROPPING EMPLOYEES TABLE
Drop table Employees;

-- DROPPING DATABASE
Drop database Employee;
  
  -- CONSTRAINTS
 -- DATABASE RECREATION
Drop database If Exists Employee;
create database Employee;
Use Employee;
 
CREATE TABLE Department (
   department_id INT PRIMARY KEY, 
   department_name VARCHAR(100) NOT NULL UNIQUE 
);
  
CREATE TABLE Location ( 
   location_id INT AUTO_INCREMENT PRIMARY KEY, 
   location_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Employees ( 
   Employee_id INT PRIMARY KEY,
   Employee_name VARCHAR(100) NOT NULL, 
   Gender CHAR(1), 
   Age INT,
   Hire_Date DATE DEFAULT (CURRENT_DATE), 
   Designation VARCHAR(200), 
   Salary DECIMAL(10,2), 
   Department_id INT, 
   Location_id INT,
   
   CONSTRAINT chk_gender 
     CHECK (gender IN ('MALE', 'FEMALE')),
   
   CONSTRAINT chk_age 
	 CHECK (age >= 18),
  
   CONSTRAINT fk_department 
     FOREIGN KEY (department_id) 
     REFERENCES Department (department_id),
     
	CONSTRAINT fk_location 
      FOREIGN KEY (location_id)
      REFERENCES Location (location_id)
      
  );    
  
  --  DISPLAYING DATABASES
  SHOW DATABASES;
  -- DISPLAYING TABLES
  SHOW TABLES;
  -- DISPLAYING TABLE STRUCTURE
  Describe Department;
  Describe Location;
  Describe Employees;
  
  -- DISPLAYING COMPLETE TABLE DEFINITIONS
  
  SHOW CREATE TABLE Department;
  SHOW CREATE TABLE Location;
  SHOW CREATE TABLE Employees;
  
  
  
  
