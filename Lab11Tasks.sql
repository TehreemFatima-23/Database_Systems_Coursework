-- Using the same DataBase that was created and used for Lab 9 and 10 tasks completion

USE DB_for_Lab09;
GO

-- Task # 1 (Write a SQL statement that creates an index on PHONE_NUMBER attribute of the Employees table.)

CREATE INDEX idxEmployeePhone
ON Employees(phone_number);

EXEC sp_helpindex 'Employees';

-- Task # 2 (Write a SQL statement that creates a view for extracting all the details of employees that belong to Finance department.)

-- As there was no department in the Departments Table named Finance before, so add it to complete this task
INSERT INTO Departments
    (department_id, department_name)
VALUES
    (100, 'Finance');

SELECT * FROM Employees;	

-- As there was no employee in Employees Table with department_id of Finance so add new employees with this id to complete this task
INSERT INTO Employees VALUES

(104, 'John', 'Smith', 'JSMITH', '555101',
 '2022-03-15', 'IT_PROG', 8000, 0.05, 100, 100),

(105, 'Sarah', 'Johnson', 'SJOHNSON', '555102',
 '2022-04-10', 'SA_REP', 7500, 0.10, 100, 80),

(106, 'Michael', 'Brown', 'MBROWN', '555103',
 '2022-05-20', 'FI_ACCOUNT', 9000, 0.08, 100, 100),

(107, 'Emily', 'Davis', 'EDAVIS', '555104',
 '2022-06-12', 'SA_REP', 6500, 0.12, 100, 80),

(108, 'David', 'Wilson', 'DWILSON', '555105',
 '2022-07-05', 'FI_ACCOUNT', 7000, 0.05, 100, 100),

(109, 'Olivia', 'Taylor', 'OTAYLOR', '555106',
 '2022-08-18', 'SA_MAN', 11000, 0.15, 100, 80);

GO

-- Finally Task # 2 

CREATE VIEW FinanceEmployees
AS
SELECT Employees.*
FROM Employees
INNER JOIN Departments
    ON Employees.department_id =
       Departments.department_id
WHERE Departments.department_name = 'Finance';

SELECT * FROM FinanceEmployees;

/* Task # 3 (Write a SQL statement that modifies the view created in Lab Task 2 so that it now 
   extracts all the details of employees that belong to Sales department. ) */

ALTER VIEW FinanceEmployees AS
SELECT Employees.*
FROM Employees
INNER JOIN Departments
ON Employees.department_id = Departments.department_id
WHERE Departments.department_name = 'Sales';
GO

SELECT * FROM FinanceEmployees;

/* Task # 4 (Write a set of SQL statements that creates a user with your own name, assign previliges to select and 
   delete rows in the employee table, select some rows from employees table, revoke all the assigned 
   previliges, and finally try to select rows again. ) */

CREATE USER Fatima WITHOUT LOGIN;

GRANT SELECT, DELETE
ON dbo.Employees
TO Fatima;

EXECUTE AS USER = 'Fatima';

SELECT *
FROM dbo.Employees;

REVERT;

REVOKE SELECT, DELETE
ON dbo.Employees
FROM Fatima;

EXECUTE AS USER = 'Fatima';

SELECT *
FROM dbo.Employees;

REVERT;