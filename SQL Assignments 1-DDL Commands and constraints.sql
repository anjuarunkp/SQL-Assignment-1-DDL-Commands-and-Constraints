Create database employee;
use employee;
create table department 
(department_id int primary key auto_increment ,
department_name varchar(100));
create table Location 
(Location_id int primary key auto_increment, 
Location_name varchar(30));
create table Employees ( employee_id int primary key auto_increment,
employee_name varchar(50),
gender enum('M','F'),
age int check(age>=18),
hire_date date,
designation varchar(100),
department_id int,
location_id int,
salary decimal(10,2),
foreign key (department_id) 
 references department(department_id));

-- use Alter
alter table Employees add email varchar(50);
alter table Employees modify email char(100);
alter table Employees drop column age;
alter table employees rename column hire_date to date_of_joining;

-- table renaming
rename table department to Departments_info; 
rename table Location to Locations;

-- Table Truncation
Truncate table Employees;
desc Employees;

-- database and table dropping
drop table Employees;
drop database employee;


-- Constraints
-- Database recreation
Drop database if exists employee;
create database employee;
use employee;
create table department 
(department_id int primary key auto_increment unique ,
department_name varchar(100) not null);
create table Location 
(Location_id int primary key auto_increment, 
Location_name varchar(30) not null unique);
create table Employees ( employee_id int primary key auto_increment,
employee_name varchar(50) not null,
gender enum('M','F'),
age int check(age>=18),
hire_date date default (current_date),
designation varchar(100),
department_id int,
Location_id int,
salary decimal(10,2),
foreign key (department_id)
 references department(department_id),
 foreign key (Location_id) references Location(Location_id));
 select* from department;
 select*from Location;
 select* from Employees;








