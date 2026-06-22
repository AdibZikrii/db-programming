use company;

    
CREATE TABLE managers(
	managerID int primary key,
    managerName VARCHAR(50),
    position VARCHAR(50),
    salary DOUBLE
    );
    
ALTER TABLE employee
	ADD COLUMN salary DOUBLE,
    ADD COLUMN managerID INT,
    ADD CONSTRAINT fk_managers
    FOREIGN KEY (managerID) REFERENCES managers (managerID);
    
ALTER TABLE managers
	ADD COLUMN DeptNo INT,
    ADD CONSTRAINT fk_deptno
	FOREIGN KEY (DeptNo) REFERENCES department (DeptNo);
    
    
    
INSERT INTO department(DeptNo, DeptName, Address, City)
VALUES
	(001, 'KTDI', 'Lot 12, Kg Baru', 'Kelantan'),
    (002, 'KTR', 'Lot 45, Kg Lama', 'Skudai'),
    (003, 'KTHO', 'Lot 45, Kg Mid', 'Kulai');
    
INSERT INTO managers(managerID, managerName, position, salary, DeptNo)
VALUES
	(25123, 'Sumbul', 'Chairman Manager', 1700, 001),
    (19145, 'Faris', 'Student Manager', 12000, 002),
    (19112, 'Naim', 'HR Manager', 13500, 003);
    
INSERT INTO employee(empID, fName, lName, deptNo, salary,managerID)
VALUES
	(101, 'Syahmi', 'Faris', 001, 7588.00, 25123),
    (102, 'Afiq', 'Danish', 002, 3348.90, 19145),
    (103, 'Adib', 'Zikri' , 003, 4758.76, 19112);
    
UPDATE employee
SET managerID = 25123
WHERE empID = 101;

UPDATE employee
SET managerID = 19145
WHERE empID = 102;

UPDATE employee
SET managerID = 19112
WHERE empID = 103;

SELECT * FROM employee;

#list empID, salary from employee based on sales department
SELECT empID, salary
FROM employee
WHERE DeptNo = (
	SELECT DeptNo
    FROM department
    WHERE DeptName = 'KTDI'
    );
    
#simplejoin
#list empID, empl. first name and last name with DeptName
SELECT e.empID, e.FName, lName, d.DeptName
FROM employee e
JOIN department d ON e.DeptNo = d.DeptNo;

SELECT empID, fName, DeptName
FROM employee
NATURAL JOIN department;


SELECT empID, fName, DeptName, DeptNo
FROM employee
JOIN department USING (DeptNo);



#join on
#empID, fName, salary, wherecity from dept
SELECT e.empID, e.fName, e.salary, d.City
FROM employee e
JOIN department d ON d.DeptNo = e.DeptNo
WHERE d.city = 'Skudai'
AND e.salary >= 3000.00;


#self join
#employee with manager

SELECT e.empID, e.fName, e.lName, m.empID, m.fName, m.lName
FROM employee e
JOIN employee m ON e.managerID = m.managerID;

SELECT*FROM employee;
