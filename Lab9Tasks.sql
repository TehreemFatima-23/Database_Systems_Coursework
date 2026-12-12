CREATE DATABASE DB_for_Lab09;
GO

USE DB_for_Lab09;
GO

CREATE TABLE Regions
(
    region_id INT PRIMARY KEY,
    region_name VARCHAR(50)
);

CREATE TABLE Countries
(
    country_id VARCHAR(5) PRIMARY KEY,
    country_name VARCHAR(50),
    region_id INT,
    FOREIGN KEY (region_id) REFERENCES Regions(region_id)
);

CREATE TABLE Locations
(
    location_id INT PRIMARY KEY,
    city VARCHAR(50),
    country_id VARCHAR(5),
    FOREIGN KEY (country_id) REFERENCES Countries(country_id)
);

CREATE TABLE Departments
(
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    manager_id INT NULL,
    location_id INT,
    FOREIGN KEY (location_id) REFERENCES Locations(location_id)
);

CREATE TABLE Employees
(
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    phone_number VARCHAR(20),
    hire_date DATE,
    job_id VARCHAR(20),
    salary DECIMAL(10,2),
    commission_pct DECIMAL(4,2) NULL,
    manager_id INT NULL,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id),
    FOREIGN KEY (manager_id) REFERENCES Employees(employee_id)
);
GO

-- Insert data into Regions
INSERT INTO Regions VALUES
(1, 'Europe'),
(2, 'Americas'),
(3, 'Asia'),
(4, 'Africa');

-- Insert data into Countries
INSERT INTO Countries VALUES
('UK', 'United Kingdom', 1),
('US', 'United States', 2),
('PK', 'Pakistan', 3),
('NG', 'Nigeria', 4);

-- Insert data into Locations
INSERT INTO Locations VALUES
(1000, 'London', 'UK'),
(1700, 'New York', 'US'),
(2000, 'Lahore', 'PK'),
(2700, 'Lagos', 'NG');

-- Insert data into Departments
INSERT INTO Departments VALUES
(10, 'Administration', NULL, 1000),
(60, 'IT', NULL, 1700),
(80, 'Sales', NULL, 1700);

-- Insert Steven King first
INSERT INTO Employees VALUES
(100, 'Steven', 'King', 'SKING', '111111',
 '2020-01-01', 'AD_PRES', 24000, NULL, NULL, 10);

-- Insert employees who work for Steven King
INSERT INTO Employees VALUES
(101, 'Neena', 'Kochhar', 'NKOCHHAR', '222222',
 '2021-01-01', 'AD_VP', 17000, 0.10, 100, 80),

(102, 'Lex', 'De Haan', 'LDEHAAN', '333333',
 '2021-02-01', 'AD_VP', 17000, 0.15, 100, 80),

(103, 'Alexander', 'Hunold', 'AHUNOLD', '444444',
 '2022-01-01', 'IT_PROG', 9000, 0.05, 100, 60);
GO

SELECT * FROM Employees;

SELECT * FROM Departments;

SELECT * FROM Locations;

SELECT * FROM Countries;

SELECT * FROM Regions;

-- Task # 1(Write a SQL statement that increases the commission percentage for every employee in department 80 by 5%.)

UPDATE Employees
SET commission_pct = commission_pct * 1.05
WHERE department_id = 80;

SELECT employee_id, first_name, last_name, department_id, manager_id, salary,job_id, commission_pct
FROM Employees
WHERE department_id = 80;

-- Task # 2(Write a SQL statement that inserts you as an employee. )

INSERT INTO Employees
(
    employee_id,
    first_name,
    last_name,
    email,
    phone_number,
    hire_date,
    job_id,
    salary,
    commission_pct,
    manager_id,
    department_id
)
VALUES
(
    300,
    'Tehreem',
    'Fatima',
    'SP25-BSE-133@cuilahore.edu.pk',
    '03001234567',
    GETDATE(),
    'IT_PROG',
    50000,
    NULL,
    NULL,
    60
);

SELECT * FROM Employees;

-- Task # 3(Write a SQL statement that inserts Network Operations department located in Africa. )

INSERT INTO Departments
(
    department_id,
    department_name,
    manager_id,
    location_id
)
VALUES
(
    280,
    'Network Operations',
    NULL,
    (
        SELECT l.location_id
        FROM Locations AS l
        INNER JOIN Countries AS c
            ON l.country_id = c.country_id
        INNER JOIN Regions AS r
            ON c.region_id = r.region_id
        WHERE r.region_name = 'Africa'
    )
);

SELECT * FROM Departments;

-- Task # 4(Write a SQL statement that updates the Sales department�s location to London)

UPDATE Departments
SET location_id =
(
    SELECT location_id
    FROM Locations
    WHERE city = 'London'
)
WHERE department_name = 'Sales';

SELECT * FROM Departments;

-- Task # 5(Write a SQL statement that deletes all the employees who works for Steven Kings)

DELETE FROM Employees
WHERE manager_id =
(
    SELECT employee_id
    FROM Employees
    WHERE first_name = 'Steven'
    AND last_name = 'King'
);

SELECT *
FROM Employees

-- Task # 6(Write a SQL statement that deletes you as an employee.)

DELETE FROM Employees
WHERE employee_id = 300;

SELECT *
FROM Employees