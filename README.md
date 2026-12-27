# Employee Database Management (MySQL DDL & Constraints)

This project demonstrates core **Data Definition Language (DDL)** operations and **SQL constraints** using **MySQL Workbench**. It covers creating a relational employee database, altering table structures, renaming and truncating tables, dropping objects, and recreating the schema with proper data integrity constraints.

## Database Overview

The `Employee_DB` database consists of three related tables:
* **Departments**: Stores department IDs and names.
* **Location**: Stores office location IDs and names.
* **Employees**: Stores employee details and links to `Departments` and `Location` via foreign keys.

---

## Project Workflow & SQL Queries

### 1. Database and Table Creation (`CREATE`)
Created the `Employee_DB` database and three tables with appropriate data types and foreign key relationships.

```sql
-- Creating Employee Database
CREATE DATABASE Employee_DB;
USE Employee_DB;

CREATE TABLE Departments (
    Department_ID INT PRIMARY KEY,
    Department_name VARCHAR(100)
);

CREATE TABLE Location (
    Location_ID INT PRIMARY KEY,
    Location_name VARCHAR(30)
);

CREATE TABLE Employees (
    Employee_ID INT PRIMARY KEY,
    Employee_name VARCHAR(50),
    Gender ENUM('M', 'F'),
    Age INT,
    Hire_Date DATE,
    Designation VARCHAR(100),
    Salary DECIMAL(10, 2),
    Department_ID INT,
    Location_ID INT,
    FOREIGN KEY (Department_ID) REFERENCES Departments(Department_ID),
    FOREIGN KEY (Location_ID) REFERENCES Location(Location_ID)
);
```

---

### 2. Table Alteration (`ALTER`)

* **Add a new column (`Email`) to `Employees`:**
  ```sql
  ALTER TABLE Employees
  ADD Email VARCHAR(30);
  ```

* **Modify column data type for a wider range of values:**
  ```sql
  ALTER TABLE Departments
  MODIFY Department_name VARCHAR(200);
  ```
  *(Note: Update this to `Employees.Designation` if you wish to match the prompt wording.)*

* **Drop the `Age` column from `Employees`:**
  ```sql
  ALTER TABLE Employees
  DROP Age;
  ```

* **Rename the `Hire_Date` column to `Date_of_Joining`:**
  ```sql
  ALTER TABLE Employees
  RENAME COLUMN Hire_Date TO Date_of_Joining;
  ```

---

### 3. Table Renaming (`RENAME`)
Renamed the `Departments` and `Location` tables.

```sql
RENAME TABLE Departments TO Departments_Info;
RENAME TABLE Location TO Locations;
```

---

### 4. Table Truncation (`TRUNCATE`)
Cleared all records from the `Employees` table while keeping its structure intact.

```sql
TRUNCATE TABLE Employees;
```

---

### 5. Database & Table Dropping (`DROP`)
Dropped the `Employees` table and then removed the `Employee_DB` database.

```sql
DROP TABLE Employees;
DROP DATABASE Employee_DB;
```

---

### 6. Database Recreation with Constraints
Recreated the `Employee_DB` database and added `UNIQUE`, `NOT NULL`, `AUTO_INCREMENT`, `CHECK`, and `DEFAULT` constraints to enforce data integrity.

```sql
-- Recreation of Employee_DB with Constraints
CREATE DATABASE Employee_DB;
USE Employee_DB;

CREATE TABLE Departments (
    Department_ID INT PRIMARY KEY,
    Department_name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Location (
    Location_ID INT AUTO_INCREMENT PRIMARY KEY,
    Location_name VARCHAR(30) UNIQUE NOT NULL
);

CREATE TABLE Employees (
    Employee_ID INT PRIMARY KEY UNIQUE,
    Employee_name VARCHAR(50) NOT NULL,
    Gender ENUM('M', 'F'),
    Age INT CHECK (Age >= 18),
    Hire_Date DATE DEFAULT (CURRENT_DATE),
    Designation VARCHAR(100),
    Salary DECIMAL(10, 2),
    Department_ID INT,
    Location_ID INT,
    FOREIGN KEY (Department_ID) REFERENCES Departments(Department_ID),
    FOREIGN KEY (Location_ID) REFERENCES Location(Location_ID)
);
```

---

## Tools Used
* **MySQL 8.0**
* **MySQL Workbench**

## Key Concepts Covered
* DDL Commands: `CREATE`, `ALTER`, `RENAME`, `TRUNCATE`, `DROP`
* Constraints: `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `NOT NULL`, `AUTO_INCREMENT`, `CHECK`, `DEFAULT`
* Data Types: `INT`, `VARCHAR`, `ENUM`, `DATE`, `DECIMAL`
