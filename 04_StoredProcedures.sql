
-- =============================================
-- Employee Management & Payroll System
-- 04 - Stored Procedures
-- =============================================

USE EmployeePayrollDB;
GO

-- =============================================
-- 1. Get All Employees
-- =============================================

CREATE OR ALTER PROCEDURE GetAllEmployees
AS
BEGIN
    SELECT *
    FROM Employees;
END;
GO

-- =============================================
-- 2. Get Employee By ID
-- =============================================

CREATE OR ALTER PROCEDURE GetEmployeeByID
    @EmployeeID INT
AS
BEGIN
    SELECT *
    FROM Employees
    WHERE EmployeeID = @EmployeeID;
END;
GO

-- =============================================
-- 3. Add New Employee
-- =============================================

CREATE OR ALTER PROCEDURE AddEmployee
    @EmployeeName VARCHAR(100),
    @Email VARCHAR(100),
    @Phone VARCHAR(15),
    @Gender VARCHAR(10),
    @Salary DECIMAL(10,2),
    @JoiningDate DATE,
    @DepartmentID INT
AS
BEGIN
    INSERT INTO Employees
    (
        EmployeeName,
        Email,
        Phone,
        Gender,
        Salary,
        JoiningDate,
        DepartmentID
    )
    VALUES
    (
        @EmployeeName,
        @Email,
        @Phone,
        @Gender,
        @Salary,
        @JoiningDate,
        @DepartmentID
    );

    PRINT 'Employee Added Successfully';
END;
GO

-- =============================================
-- 4. Get Employees By Department
-- =============================================

CREATE OR ALTER PROCEDURE GetEmployeesByDepartment
    @DepartmentID INT
AS
BEGIN
    SELECT
        EmployeeID,
        EmployeeName,
        Email,
        Salary,
        DepartmentID
    FROM Employees
    WHERE DepartmentID = @DepartmentID;
END;
GO

-- =============================================
-- 5. Update Employee Salary
-- =============================================

CREATE OR ALTER PROCEDURE UpdateEmployeeSalary
    @EmployeeID INT,
    @NewSalary DECIMAL(10,2)
AS
BEGIN
    UPDATE Employees
    SET Salary = @NewSalary
    WHERE EmployeeID = @EmployeeID;

    IF @@ROWCOUNT = 0
        PRINT 'Employee Not Found';
    ELSE
        PRINT 'Salary Updated Successfully';
END;
GO

-- =============================================
-- END OF STORED PROCEDURES
-- =============================================
