-- MySQL Assignment 1
-- TASK 1 - DDL Commands 
-- To Create a New Database - Employee_DB
CREATE DATABASE Employee_DB;

-- To Access Employee_DB Database for Further Queries
USE Employee_DB;

-- To Create "Departments" Table
CREATE TABLE Departments(
	Department_ID INT PRIMARY KEY AUTO_INCREMENT,
    Department_Name VARCHAR(100)
    );
    
-- To Create "Location" Table
CREATE TABLE Location(
	Location_ID INT PRIMARY KEY AUTO_INCREMENT,
    Location_Name VARCHAR(30)
    );

-- To Create "Employees" Table
CREATE TABLE Employees(
	Employee_ID INT PRIMARY KEY AUTO_INCREMENT,
    Employee_Name VARCHAR(50),
    Gender ENUM('Male','Female'),
    Age INT,
    Hire_Date DATE,
    Designation VARCHAR(100),
    Department_ID INT,
    Location_ID INT,
    Salary DECIMAL(10,2)
    );

-- To Add a New column - "Email" in Employees Table using ALTER Command
ALTER TABLE Employees
ADD Email VARCHAR(100);

-- To Modify the Datatype of "Designation" column in Employees Table using ALTER & MODIFY Commands
ALTER TABLE Employees
MODIFY COLUMN Designation VARCHAR(150);

-- To Drop the "Age" column from the Employees Table using ALTER & DROP Commands
ALTER TABLE Employees 
DROP COLUMN Age;

-- To Rename the "Hire_Date" column to "Date_of_Joining" using ALTER & RENAME COLUMN Commands
ALTER TABLE Employees 
RENAME COLUMN Hire_Date TO Date_of_Joining;

-- To Rename the "Departments" Table to "Departments_Info" Table using RENAME TABLE Command
RENAME TABLE Departments TO Departments_Info;

-- To Rename the "Location" Table to "Locations" Table using RENAME TABLE Command
RENAME TABLE Location TO Locations;

-- To Truncate the Employees Table using TRUNCATE TABLE Command
TRUNCATE TABLE Employees;

-- To Delete the Employees Table using DROP TABLE Command
DROP TABLE Employees;

-- To Delete the Employee Database (Employee_DB) using DROP DATABASE Command
DROP DATABASE Employee_DB;

-- -----------------------------------------------------------------------------------------------------------------------------------------------
-- TASK 2 - CONSTRAINTS
-- To set the FOREIGN KEY Constraint for Department_ID in the Employees Table
ALTER TABLE Employees
ADD CONSTRAINT Dept_FK_ID FOREIGN KEY(Department_ID) REFERENCES Departments_Info(Department_ID);

-- To set the FOREIGN KEY Constraint for Location_ID in the Employees Table
ALTER TABLE Employees
ADD CONSTRAINT Loc_FK_ID FOREIGN KEY(Location_ID) REFERENCES Locations(Location_ID);

-- -----------------------------------------------------------------------------------------------
-- To set UNIQUE AND NOT NULL Constraint to the Department_Name Column in Department_Info Table
-- UNIQUE CONSTRAINT:
ALTER TABLE Departments_Info
ADD UNIQUE(Department_Name);

-- NOT NULL CONSTRAINT:
ALTER TABLE Departments_Info
MODIFY COLUMN Department_Name VARCHAR(100) NOT NULL;

-- Describe Departments_Info Table
DESCRIBE Departments_Info;

-- -----------------------------------------------------------------------------------------------
-- To set UNIQUE AND NOT NULL Constraint to the Location_Name Column in Locations Table
-- UNIQUE CONSTRAINT:
ALTER TABLE Locations
ADD UNIQUE(Location_Name);

-- NOT NULL CONSTRAINT:
ALTER TABLE Locations
MODIFY COLUMN Location_Name VARCHAR(30) NOT NULL;

-- Describe Locations Table
DESCRIBE Locations;

-- -----------------------------------------------------------------------------------------------
-- To set NOT NULL Constraint to the Employee_Name Column in Employees Table
ALTER TABLE Employees
MODIFY COLUMN Employee_Name VARCHAR(50) NOT NULL;

-- Modify "Gender" Column using ALTER & MODIFY Commands
ALTER TABLE Employees
MODIFY COLUMN Gender ENUM('M','F');

-- To set the CHECK Constraint for Age column in Employees Table
ALTER TABLE Employees
ADD CHECK(Age >= 18);

-- To set CURRENT_DATE as DEFAULT Constraint for "Date_of_Joining" column in Employees Table
ALTER TABLE Employees
MODIFY COLUMN Date_of_Joining DATE
DEFAULT (CURRENT_DATE);

-- Describe Employees Table
DESCRIBE Employees;

-- -----------------------------------------------------------------------------------------------------------------------------------------------
-- To Insert the Values to the Departments_Info Table
INSERT INTO Departments_Info (Department_ID, Department_Name)
VALUES(01,'Data Analyst'),
	  (02,'Cloud Computing'),
      (03, 'JAVA Developer'),
      (04, 'Python Developer'),
      (05, 'SQL Developer'),
      (06, 'IOT');
   
-- To Insert the Values to the Locations Table
INSERT INTO Locations (Location_ID, Location_Name)
VALUES(101, "Chennai"),
	  (102, "Madurai"),
      (103, "Tirunelveli");
      
-- To Insert the Values to the Employees Table
INSERT INTO Employees (Employee_ID, Employee_Name, Gender, Age, Date_of_Joining, Designation, Department_ID, Location_ID, Salary, Email)
VALUES(900341, 'Manikandan', 'M', 25, '2025-05-03', 'Analyst', 01, 103, 40000, 'mani042@gmail.com'),
      (800315, 'Suganya', 'F', 20, '2024-03-12', 'Developer', 05, 101, 25000.50, 'sugan@gmail.com');

INSERT INTO Employees (Employee_ID, Employee_Name, Gender, Age, Designation, Department_ID, Location_ID, Salary, Email)
VALUES (800115, 'Bala', 'M', 18,'Software', 05, 103, 20000, 'bala@gmail.com');

-- To Retrieve the Values using SELECT Command
SELECT * FROM Departments_Info;
SELECT * FROM Locations;
SELECT * FROM Employees;

-- -----------------------------------------------------------------------------------------------------------------------------------------------