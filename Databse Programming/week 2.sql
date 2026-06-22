CREATE DATABASE company;
USE company;
CREATE TABLE Department(
	deptNo INT(5) PRIMARY KEY,
    deptName VARCHAR(20),
    address VARCHAR(20),
    city VARCHAR(15)
);

CREATE TABLE Employee(
	empID INT PRIMARY KEY,
    fName VARCHAR(10) NOT NULL,
    lName VARCHAR(10) NOT NULL,
    deptNo INT,
    FOREIGN KEY (deptNo) REFERENCES Department (deptNo)
);

CREATE DATABASE school;
USE school;

CREATE TABLE Student(
	studentID INT AUTO_INCREMENT PRIMARY KEY,
    fName VARCHAR(20) NOT NULL,
    lName VARCHAR(20) NOT NULL
);

CREATE TABLE Course(
	courseID INT AUTO_INCREMENT PRIMARY KEY,
    courseName VARCHAR(30) NOT NULL,
	studentID INT,
    FOREIGN KEY (studentID) REFERENCES Student (studentID)
);

USE company;

CREATE TABLE Vehicle(
	vehicleID INT PRIMARY KEY,
    year YEAR,
    make VARCHAR(40)
);

ALTER TABLE Vehicle
	ADD COLUMN model VARCHAR(50),
    ADD COLUMN color VARCHAR(50),
	ADD COLUMN note TEXT;
    
ALTER TABLE Vehicle 
	MODIFY COLUMN model VARCHAR(20);
    
ALTER TABLE vehicle
	CHANGE COLUMN note vehicleCondition TEXT; 
    
DESCRIBE Vehicle;

INSERT INTO Vehicle (vehicleID, year, make, model, color, vehicleCondition)
VALUES 
(101, 2019, 'Mazda', 'CX5', 'Gray', 'Fair'),
(102, 2025, 'Perodua', 'Myvi', 'Silver', 'Good'),
(103, 2015, 'Toyota', 'Hilux', 'Black', 'Fair' ),
(104, 2015, 'Toyota', 'Vios', 'Red', 'Good');

UPDATE Vehicle 
SET color = 'Maroon', vehicleCondition = 'Very Good'
WHERE vehicleID = 104;

# Problem
UPDATE Vehicle 
SET vehicleCondition = 'Requires Service'
WHERE year < 2019;

SELECT * 
FROM vehicle
WHERE make = 'Perodua';

SELECT vehicleID, make, model, color
 FROM vehicle 
 WHERE color in ('Black','Red');

SELECT * 
FROM Vehicle
WHERE make like '%o%';

SELECT *
FROM Vehicle 
ORDER BY year ASC;

SELECT * 
FROM Vehicle
ORDER BY make;

SELECT * 
FROM Vehicle
ORDER BY year DESC, make ASC;

SELECT vehicleID, make, year,
ROUND(year/10, 0) AS RoundedDecade
FROM Vehicle;

SELECT vehicleID, make, year,
truncate(year/10, 0) AS TruncDecade
FROM Vehicle;


SELECT vehicleID, make, year,
MOD(year, 5) AS RemainderBy5
FROM vehicle;

SELECT ROUND(avg(year),0) AS avyear
FROM vehicle;

SELECT COUNT(*) as totalVehicles
FROM vehicle;

SELECT min(year)  as oldest,
max(year) as newest
FROM vehicle;

SELECT make,
	COUNT(vehicleID) as totalVehicles,
    min(year)  as oldest,
    max(year) as newest
FROM vehicle 
GROUP BY make	
ORDER BY totalVehicles;

SELECT make, count(vehicleID)
AS totalVehicles
FROM vehicle
GROUP BY make
having count(vehicleID) >= 2;

SELECT * 
FROM vehicle
where year = '2019' and color ='White';

SELECT vehicleID, make, model, year
FROM vehicle
where make = 'Toyota' or make = 'Perodua';

select *
FROM vehicle 
where not (vehicleCondition ='Requires Service');

select vehicleID, make, year
from vehicle
where year between 2019 and 2025;

select vehicleID, vehicleCondition
from vehicle
where vehicleCondition is null;

select distinct make from vehicle
order by make;

use company;

CREATE TABLE OWNERS(
	ownerID int primary key,
    firstName varchar(20) not null,
    lastName varchar(20) not null,
    city varchar(20) not null
);


INSERT INTO OWNERS(ownerID, firstName, lastName, city)
VALUES
(1, 'Ali', 'Abu Bakar', 'Johor Bahru'),
(2, 'Mohd', 'Ali', 'Kuala Lumpur'),
(3, 'Haiqal', 'Mohd', 'Kluang'),
(4, 'Ashraf', 'Haiqal', 'Batu Pahat');

	ALTER TABLE vehicle
	ADD COLUMN ownerID INT,
	ADD CONSTRAINT fk_vehicle_owner
		FOREIGN KEY (ownerID) REFERENCES OWNERS(ownerID);
    
update Vehicle SET ownerID = 1 	where vehicleID = 101;
update Vehicle SET ownerID = 2 	where vehicleID = 102;
update Vehicle SET ownerID = 3 	where vehicleID = 103;  
update Vehicle SET ownerID = 4 	where vehicleID = 104;

select ownerID, upper(firstName) as FIRST,
LOWER(lastName) AS LAST
FROM OWNERS;


SELECT ownerID,
CONCAT(firstName, ' ', lastName) as fullName
FROM OWNERS;

select vehicleID, make,
	SUBSTR(make, 1,3) as make_prefix
from vehicle;

select vehicleID, make, year,
	CASE
	WHEN year >= 2019 then 'New'
	WHEN year between 2015 and 2018 then 'used' 
    else 'Old'
	End as status_age
FROM vehicle;
USE company;
SELECT*FROM department;


SELECT SUM(salary)
FROM employee;