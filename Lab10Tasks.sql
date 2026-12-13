-- Using DataBase created for Lab 9 Tasks (DB_for_Lab09)

USE DB_for_Lab09;
GO

/*  Task # 1 (Write a SQL statement that creates and populate the DEPT2 table with data from the DEPARTMENTS table. 
	Include only columns that you need. ) */

SELECT department_id, department_name, location_id
INTO DEPT2
FROM Departments;

SELECT * FROM DEPT2;

/*  Task # 2 (Write a SQL statement that creates the EMPLOYEES2 table based on the structure of the EMPLOYEES table. 
    Include only the EMPLOYEE_ID, FIRST_NAME, LAST_NAME, SALARY, and DEPARTMENT_ID columns. 
	Name the columns in your new table ID, FIRST_NAME, LAST_NAME, SALARY, and DEPT_ID, respectively. ) */

SELECT 
	employee_id AS ID,
    first_name AS FIRST_NAME,
    last_name AS LAST_NAME,
    salary AS SALARY,
    department_id AS DEPT_ID
INTO EMPLOYEES2
FROM Employees;

SELECT * FROM EMPLOYEES2;

-- Task # 3 (Write a SQL statement that inserts one row in Employees2. Drop table Employees2 )

INSERT INTO Employees2
(ID, FIRST_NAME, LAST_NAME, SALARY, DEPT_ID)
VALUES
(500, 'Ali', 'Ahmed', 6000, 60);

SELECT * FROM EMPLOYEES2;

DROP TABLE Employees2;

-- Task # 4 (Write a SQL statement that alters the data type of first_name to varchar2(50) )

ALTER TABLE Employees
ALTER COLUMN First_Name VARCHAR(50);

-- Verify

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Employees'
AND COLUMN_NAME = 'first_name';