<div align="center">

# 🏢 Employee Database Management System

**A hands-on MySQL project demonstrating core Data Definition Language (DDL) operations and relational constraints.**

![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Workbench](https://img.shields.io/badge/MySQL%20Workbench-IDE-00758F?style=for-the-badge&logo=oracle&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL%20(DDL)-orange?style=for-the-badge)

</div>

---

## 📌 Table of Contents
- [Overview](#-overview)
- [Database Schema](#-database-schema)
- [Step-by-Step SQL Implementation](#-step-by-step-sql-implementation)
  - [1. Database & Table Creation (`CREATE`)](#1-database--table-creation-create)
  - [2. Table Alterations (`ALTER`)](#2-table-alterations-alter)
  - [3. Table Renaming (`RENAME`)](#3-table-renaming-rename)
  - [4. Table Truncation (`TRUNCATE`)](#4-table-truncation-truncate)
  - [5. Dropping Objects (`DROP`)](#5-dropping-objects-drop)
  - [6. Recreation with Constraints](#6-recreation-with-constraints)
- [Key Concepts & Constraints](#-key-concepts--constraints)
- [How to Run](#-how-to-run)

---

## 📖 Overview

This repository walks through building, modifying, and securing a relational employee database (`Employee_DB`) in **MySQL Workbench**. It progresses from basic table creation to structural alterations, cleanup operations, and finally enforcing data integrity using SQL constraints.

---

## 🗂️ Database Schema

The database consists of **three interconnected tables**:

| Table | Description | Key Relationships |
| :--- | :--- | :--- |
| **`Departments`** | Stores department IDs and names | Referenced by `Employees.Department_ID` |
| **`Location`** | Stores office location IDs and names | Referenced by `Employees.Location_ID` |
| **`Employees`** | Stores personal, role, and salary data | Links to `Departments` & `Location` via **Foreign Keys** |

```text
Departments (Department_ID) ──┐
                              ├──► Employees (Department_ID, Location_ID)
Location (Location_ID)     ──┘
```

---

## 🛠️ Step-by-Step SQL Implementation

### 1. Database & Table Creation (`CREATE`)
Sets up the `Employee_DB` database and creates all three tables with appropriate data types and foreign key links.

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

### 2. Table Alterations (`ALTER`)
Modifies table structures dynamically without losing the existing table definitions.

| Action | Description | SQL Query |
| :--- | :--- | :--- |
| **Add Column** | Adds `Email` to `Employees` | `ALTER TABLE Employees ADD Email VARCHAR(30);` |
| **Modify Type** | Expands `Department_name` to 200 chars | `ALTER TABLE Departments MODIFY Department_name VARCHAR(200);` |
| **Drop Column** | Removes `Age` from `Employees` | `ALTER TABLE Employees DROP Age;` |
| **Rename Column** | Renames `Hire_Date` to `Date_of_Joining` | `ALTER TABLE Employees RENAME COLUMN Hire_Date TO Date_of_Joining;` |

> 💡 **Note:** In the *Modify Type* task, the prompt mentions modifying `Employees.Designation`, while the screenshot query updates `Departments.Department_name`. Adjust if needed to match your exact goal.

---

### 3. Table Renaming (`RENAME`)
Renames tables to clearer, standardized names.

```sql
RENAME TABLE Departments TO Departments_Info;
RENAME TABLE Location TO Locations;
```

---

### 4. Table Truncation (`TRUNCATE`)
Quickly removes all rows from `Employees` while preserving its structure for future inserts.

```sql
TRUNCATE TABLE Employees;
```

---

### 5. Dropping Objects (`DROP`)
Permanently removes the `Employees` table and the `Employee_DB` database.

```sql
DROP TABLE Employees;
DROP DATABASE Employee_DB;
```

---

### 6. Recreation with Constraints
Rebuilds `Employee_DB` from scratch, adding strict data validation rules to prevent invalid or duplicate entries.

<details>
<summary><b>Click to expand full SQL script with constraints</b></summary>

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

</details>

---

## 🔐 Key Concepts & Constraints

- **`PRIMARY KEY`** — Uniquely identifies each record in a table.
- **`FOREIGN KEY`** — Enforces referential integrity across `Employees`, `Departments`, and `Location`.
- **`UNIQUE` & `NOT NULL`** — Prevents duplicate or missing department/location names and ensures every employee has a name.
- **`AUTO_INCREMENT`** — Automatically generates sequential IDs for new locations.
- **`CHECK (Age >= 18)`** — Validates that employee age meets the minimum threshold.
- **`DEFAULT (CURRENT_DATE)`** — Automatically populates `Hire_Date` with today's date if omitted.

---

## 🚀 How to Run

1. Open **MySQL Workbench** and connect to your local MySQL 8.0 server.
2. Open a new SQL tab (`Ctrl + T` / `Cmd + T`).
3. Copy and execute the queries section by section to observe each DDL operation in action.

---

<div align="center">

*Built with MySQL 8.0 & MySQL Workbench*

</div>
