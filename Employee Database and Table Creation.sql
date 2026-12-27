-- CREATING Employee Database

create Database Employee_DB;
use Employee_DB;

create table Departments (
Department_ID int primary key,
Department_name varchar(100)
);

Create table Location (
Location_ID int primary key,
Location_name varchar(30)
);

create table Employees (
Employee_ID int primary key,
Employee_name varchar(50),
Gender enum('M','F'),
Age int,
Hire_Date date,
Designation varchar(100),
Salary decimal(10,2),
Department_ID int,
Location_ID int,
Foreign key	(Department_ID) references	Departments(Department_ID),
Foreign key	(Location_ID) references Location(Location_ID)

);
-- Alter Table - ADD
	
ALTER table Employees
Add Email varchar (30);

-- Alter Table - Modify
Alter Table  Departments
Modify Department_name varchar(200);

-- Alter Table - Drop
Alter table Employees
Drop Age;

-- Alter Table - Drop
Alter table Employees
Rename column Hire_Date to Date_of_Joining;

-- Rename Table - RENAME
Rename table Departments to Departments_Info;
Rename	table Location to	Locations;

-- truncate Table
truncate table Employees;

-- Drop Table and Database
Drop table employees;
Drop database employee_DB;

-- Recreation of Employee_DB

create Database Employee_DB;
use Employee_DB;

create table Departments (
Department_ID int primary key,
Department_name varchar(100) unique Not Null
);

Create table Location (
Location_ID int auto_increment primary key,
Location_name varchar(30) unique Not null
);

create table Employees (
Employee_ID int primary key unique,
Employee_name varchar(50) not null,
Gender enum('M','F'),
Age int check (Age>=18),
Hire_Date date default (current_date),
Designation varchar(100),
Salary decimal(10,2),
Department_ID int,
Location_ID int,
Foreign key	(Department_ID) references	Departments(Department_ID),
Foreign key	(Location_ID) references Location(Location_ID)
);
-- Alter Table - ADD
	
ALTER table Employees
Add Email varchar (30);

-- Alter Table - Modify
Alter Table  Departments
Modify Department_name varchar(200);

-- Alter Table - Drop
Alter table Employees
Drop Age;

-- Alter Table - Drop
Alter table Employees
Rename column Hire_Date to Date_of_Joining;

-- Rename Table - RENAME
Rename table Departments to Departments_Info;
Rename	table Location to	Locations;

-- Constraints-ADD
Alter table Departments_info
Add constraint Dept unique (Department_ID,Department_name);











