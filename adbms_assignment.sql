-- create a database

create database CompanyDB;
show databases;
use CompanyDB;
Create table Employees(EmpID int , EmpName varchar(10) , Salary int , JoinDate date , primary key (EmpID));
desc Employees;
Create table Departments(DeptID int, DeptName varchar(10) , primary key (DeptID));
desc Departments;
alter table Employees add Email varchar(100);
desc Employees;

ALTER TABLE Employees add Phone VARCHAR(15) NOT NULL;
desc Employees;
ALTER TABLE Employees MODIFY EmpName VARCHAR(100);
desc Employees;
ALTER TABLE Departments DROP PRIMARY KEY;

ALTER TABLE Departments
ADD PRIMARY KEY (DeptID);
ALTER TABLE Employees
ADD DeptID INT;

ALTER TABLE Employees
ADD CONSTRAINT fk_dept
FOREIGN KEY (DeptID)
REFERENCES Departments(DeptID);
desc Employees;
ALTER TABLE Employees RENAME COLUMN EmpName TO EmployeeName;
desc Employees;


alter table Employees add column age int;
alter table Employees add constraint chk_salary_pos check (Salary > 10000),
add constraint chk_min_age check (age >= 21);
SHOW CREATE TABLE Employees;

alter table Employees drop column Phone;
desc Employees;


rename table Employees to EmployeesDetails;
show tables;

SHOW CREATE TABLE EmployeesDetails;
alter table EmployeesDetails drop constraint chk_salary_pos , drop constraint chk_min_age;
show create table EmployeesDetails;

alter table EmployeesDetails drop foreign key fk_dept;
drop table Departments;
show tables;

drop database companydb;
show databases;