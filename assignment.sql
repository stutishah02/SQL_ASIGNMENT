-- contact management database for MarketCo 
CREATE DATABASE Marketco;
USE Marketco;

-- 1) Statement to create the Contact table 

DROP TABLE IF EXISTS Contact;
CREATE TABLE Contact (
    ContactID INT PRIMARY KEY,
    CompanyID INT,
    FirstName VARCHAR(45),
    LastName VARCHAR(45),
    Street VARCHAR(45),
    City VARCHAR(45),
    State VARCHAR(2),
    Zip VARCHAR(10),
    IsMain BOOLEAN,
    Email VARCHAR(45),
    Phone VARCHAR(12),
    FOREIGN KEY (CompanyID) REFERENCES Company(CompanyID)
);

-- 2) Statement to create the Employee table 

DROP TABLE IF EXISTS Employee;
CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(45),
    LastName VARCHAR(45),
    Salary DECIMAL(10,2),
    HireDate DATE,
    JobTitle VARCHAR(25),
    Email VARCHAR(45),
    Phone VARCHAR(12)
);

-- 3) Statement to create the ContactEmployee table
-- HINT: Use DATE as the datatype for ContactDate. It allows you to store the
-- date in this format: YYYY-MM-DD (i.e., ‘2014-03-12’ for March 12, 2014). 

DROP TABLE IF EXISTS ContactEmployee;
CREATE TABLE ContactEmployee (
    ContactEmployeeID INT PRIMARY KEY,
    ContactID INT,
    EmployeeID INT,
    ContactDate DATE,
    Description VARCHAR(100),
    FOREIGN KEY (ContactID) REFERENCES Contact(ContactID),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);

-- Create Company Table
DROP TABLE Company;
CREATE TABLE Company (
    CompanyID INT PRIMARY KEY,
    CompanyName VARCHAR(45),
    Street VARCHAR(45),
    City VARCHAR(45),
    State VARCHAR(2),
    Zip VARCHAR(10)
);

INSERT INTO Company (CompanyID, CompanyName, Street, City, State, Zip) VALUES
(1, 'Toll Brothers', '123 Main St', 'Philadelphia', 'PA', '19103'),
(2, 'Urban Outfitters, Inc.', '456 Market St', 'Philadelphia', 'PA', '19104'),
(3, 'Apple Inc.', '1 Infinite Loop', 'Cupertino', 'CA', '95014');

INSERT INTO Contact (ContactID, CompanyID, FirstName, LastName, Street, City, State, Zip, IsMain, Email, Phone) VALUES
(1, 1, 'John', 'Smith', '111 Walnut St', 'Philadelphia', 'PA', '19103', TRUE, 'john.smith@tollbrothers.com', '215-555-1111'),
(2, 2, 'Dianne', 'Connor', '222 Pine St', 'Philadelphia', 'PA', '19104', FALSE, 'dianne.connor@urban.com', '215-555-2222'),
(3, 3, 'Emily', 'Watson', '1 Infinite Loop', 'Cupertino', 'CA', '95014', TRUE, 'emily.watson@apple.com', '408-555-3333');

INSERT INTO Employee (EmployeeID, FirstName, LastName, Salary, HireDate, JobTitle, Email, Phone) VALUES
(1, 'Lesley', 'Bland', 75000.00, '2018-06-10', 'Sales Manager', 'lesley.bland@company.com', '215-555-0000'),
(2, 'Jack', 'Lee', 68000.00, '2019-09-15', 'Account Executive', 'jack.lee@company.com', '215-555-4444'),
(3, 'Karen', 'White', 82000.00, '2020-03-01', 'Project Manager', 'karen.white@company.com', '215-555-5555');

INSERT INTO ContactEmployee (ContactEmployeeID, ContactID, EmployeeID, ContactDate, Description) VALUES
(101, 1, 1, '2024-05-15', 'Discussed new housing project for Toll Brothers'),
(102, 2, 2, '2024-06-20', 'Follow-up on supplier contract with Urban Outfitters'),
(103, 1, 3, '2024-07-10', 'Presentation for Toll Brothers expansion plan');


-- 4) In the Employee table, the statement that changes Lesley Bland’s phone number to 215-555-8800

UPDATE Employee
SET Phone = '215-555-8800'
WHERE EmployeeID = 1;

SELECT * FROM Employee;
    
-- 5) In the Company table, the statement that changes the name of “Urban Outfitters, Inc.” to “Urban Outfitters” . 

UPDATE Company
SET CompanyName = 'Urban Outfitters'
WHERE CompanyID = 2;

-- 6) In ContactEmployee table, the statement that removes Dianne Connor’s contact event with Jack Lee (one statement).
-- HINT: Use the primary key of the ContactEmployee table to specify the correct record to remove.

DELETE FROM ContactEmployee
WHERE ContactEmployeeID = 102;

select * from ContactEmployee;

-- 7) Write the SQL SELECT query that displays the names of the employees that
-- have contacted Toll Brothers (one statement). Run the SQL SELECT query in
-- MySQL Workbench. Copy the results below as well.

SELECT DISTINCT e.FirstName, e.LastName
FROM Employee e
JOIN ContactEmployee ce ON e.EmployeeID = ce.EmployeeID
JOIN Contact c ON ce.ContactID = c.ContactID
JOIN Company co ON c.CompanyID = co.CompanyID
WHERE co.CompanyID = 1; 





























