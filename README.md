# 🗄️ MySQL Employee Database Project

The MySQL Employee Database Project focuses on designing, creating, and managing a relational database to efficiently store and organize employee, department, and location information using SQL commands and constraints.

---

## 📑 Table of Contents

1. [📖 Project Overview](#-project-overview)
2. [🎯 Project Objectives](#-project-objectives)
3. [🧰 Tools & Technologies](#-tools--technologies)
4. [📁 Repository Structure](#-repository-structure)
5. [🧱 Database Structure](#-database-structure)
6. [🔗 Database Relationships](#-database-relationships)
7. [🔐 Constraints Implemented](#-constraints-implemented)
8. [💻 SQL Concepts & Commands Practised](#-sql-concepts--commands-practised)
9. [📋 Sample Data](#-sample-data)
10. [🧩 EER Model](#-eer-model)
11. [📚 Key Learnings](#-key-learnings)
12. [🏁 Conclusion](#-conclusion)
13. [👤 Author](#-author)
14. [🙏 Acknowledgement](#-acknowledgement)

---

## 📖 Project Overview

The **MySQL Employee Database Project** demonstrates the practical use
of SQL to create, structure, modify, and manage a relational database
for employee information. The project uses an `Employee_DB` database
with three related tables: `Employees`, `Departments`, and
`Location`.

Through this hands-on project, I practised Data Definition Language
(DDL) commands, table constraints, data insertion, and data retrieval. I
also created relationships between the tables using foreign key
constraints and designed an Enhanced Entity Relationship (EER) model to represent
the database structure.

---

## 🎯 Project Objectives

-   Create and manage an employee database using MySQL.
-   Create tables to store employees, departments, and locations details.
-   Practise DDL commands to add, modify, rename, truncate, drop
    database and table objects.
-   Apply primary key, foreign key, `NOT NULL`, `UNIQUE`, `CHECK`, and
    `DEFAULT` constraints.
-   Restrict the gender field to the permitted values `M` and `F`.
-   Maintain relationships between employees, departments, and locations
    records.
-   Insert sample records and retrieve data using SQL queries.
-   Build an EER model to understand the database relationships.

---

## 🧰 Tools & Technologies

-   **Database:** MySQL
-   **Interface:** MySQL Workbench
-   **Language:** SQL
-   **Concepts:** DDL, constraints, relational database design, data
    insertion, and data retrieval

---

## 📁 Repository Structure

```text
📦 MySQL_Employee_Database
 ┣ 📂 EER_Diagram
 ┃ ┗ 📄 Employee_DB_EER_Diagram.mwb            # EER Model
 ┃ ┗ 📄 Employee_DB_EER_Model.png              # EER Model Snapshot
 ┣ 📂 MySQL_Report
 ┃ ┗ 📄 MySQL_Employee_DB_Report.pdf           # Project Report Document
 ┣ 📂 MySQL_Script
 ┃ ┗ 📄 DDL_Commands_and_Constraints.sql       # MySQL Script file
 ┗ 📄 README.md                                # Markdown documentation
```

---

## 🧱 Database Structure

**Database name:** `Employee_DB`

The database contains the following three tables:

### 1. `Employees`

Stores employee information.

| Column | Data type | Description |
|---|---|---|
| `Employee_ID` | `INT` | Primary key with auto-increment |
| `Employee_Name` | `VARCHAR(50)` | Employee name; cannot be `NULL` |
| `Gender` | `ENUM('M','F')` | Accepts only `M` or `F` |
| `Age` | `INT` | Employee age; checked to be at least 18 |
| `Date_of_Joining` | `DATE` | Joining date; defaults to the current date when omitted |
| `Designation` | `VARCHAR(150)` | Employee designation |
| `Department_ID` | `INT` | Foreign key referencing `Departments_Info` |
| `Location_ID` | `INT` | Foreign key referencing `Locations` |
| `Salary` | `DECIMAL(10,2)` | Employee salary |
| `Email` | `VARCHAR(100)` | Employee email address |

### 2. `Departments_Info`

Stores departments details.

| Column | Data type | Description |
|---|---|---|
| `Department_ID` | `INT` | Primary key with auto-increment |
| `Department_Name` | `VARCHAR(100)` | Department name; `NOT NULL` and `UNIQUE` |

### 3. `Locations`

Stores location details.

| Column | Data type | Description |
|---|---|---|
| `Location_ID` | `INT` | Primary key with auto-increment |
| `Location_Name` | `VARCHAR(30)` | Location name; `NOT NULL` and `UNIQUE` |

---

## 🔗 Database Relationships

The `Employees` table is connected to the other two tables through
foreign keys:

-   `Employees.Department_ID` references `Departments_Info.Department_ID`.
-   `Employees.Location_ID` references `Locations.Location_ID`.

This structure helps organise department and location information separately while linking each employee to the corresponding records.

---

##  🔐 Constraints Implemented

| Constraint | Applied to | Purpose |
|---|---|---|
| `PRIMARY KEY` | ID columns in all three tables | Uniquely identifies each record |
| `AUTO_INCREMENT` | ID columns in all three tables | Automatically generates ID values |
| `FOREIGN KEY` | `Employees.Department_ID`, `Employees.Location_ID` | Establishes relationships between tables |
| `NOT NULL` | `Employee_Name`, `Department_Name`, `Location_Name` | Prevents missing values in these columns |
| `UNIQUE` | `Department_Name`, `Location_Name` | Prevents duplicate department and location names |
| `ENUM('M','F')` | `Employees.Gender` | Restricts gender values to `M` or `F` |
| `CHECK (Age >= 18)` | `Employees.Age` | Restricts employee age to 18 or above |
| `DEFAULT (CURRENT_DATE)` | `Employees.Date_of_Joining` | Uses the current date when a joining date is not supplied |

---

## 💻 SQL Concepts & Commands Practised

### DDL Commands

-   `CREATE DATABASE` -- Create the `Employee_DB` database.
-   `USE` -- Select the database for further queries.
-   `CREATE TABLE` -- Create the `Employees`, `Departments`, and `Location` tables.
-   `ALTER TABLE` -- Add and modify columns and apply constraints.
-   `RENAME COLUMN` -- Rename `Hire_Date` to `Date_of_Joining`.
-   `RENAME TABLE` -- Rename `Departments` to `Departments_Info` and `Location` to `Locations`.
-   `TRUNCATE TABLE` -- Remove all records from a table while retaining its structure.
-   `DROP TABLE` -- Delete a table.
-   `DROP DATABASE` -- Delete a database.

### Data Operations

-   `INSERT INTO` -- Insert sample department, location, and employee records.
-   `SELECT` -- Retrieve records from the database tables.
-   `DESCRIBE` -- Review table columns and their definitions.

---

## 📋 Sample Data

The project includes sample records for:

-   **Departments:** Data Analyst, Cloud Computing, JAVA Developer, Python Developer, SQL Developer, and IOT.
-   **Locations:** Chennai, Madurai, and Tirunelveli.
-   **Employees:** Sample employee records with names, gender, age, joining date, designation, department, location, salary, and email.

The report demonstrates the insertion and retrieval of these records using SQL queries.

---

## 🧩 EER Model

The EER model represents the three-table structure and shows how the
`Employees` table connects to `Departments_Info` and `Locations` through
the department and location foreign keys.

### MySQL Employee Database EER Model Diagram

![MySQL Employee Database EER Model](EER_Diagram/Employee_DB_EER_Model.png)

---

## 📚 Key Learnings

-   Understanding how relational databases are created and organised.
-   Applying DDL commands to manage database and table structures.
-   Using constraints to maintain data accuracy and integrity.
-   Establishing relationships between tables with foreign keys.
-   Inserting and retrieving records using SQL.
-   Understanding database structure through an EER model.

---

## 🏁 Conclusion

This MySQL Employee Database Project provided hands-on experience in creating, managing, and maintaining relational databases using SQL commands and constraints. It strengthened my practical knowledge of database management, data integrity, and table relationships, laying a strong foundation for further learning in Data Analytics.

---

## 👤 Author

**Manikandan S**

Aspiring Data Analyst | Advanced Excel | SQL | Power BI | Tableau | Python | Data Visualization & Business Insights

- 🔗 LinkedIn: [https://www.linkedin.com/in/manikandan042/](https://www.linkedin.com/in/manikandan042/)
- 💻 GitHub: [https://github.com/ManikandanSuriyakumar](https://github.com/ManikandanSuriyakumar)
- 📧 Email: [manisuriyakumar042@gmail.com](mailto:manisuriyakumar042@gmail.com)

---

## 🙏 Acknowledgement

I sincerely thank everyone who supported and guided me throughout this MySQL learning journey. This project strengthened my understanding of SQL fundamentals, database design, table management, and constraints while enhancing my Data Analytics skills.

---

⭐ If you found this project helpful, consider giving the repository a star!