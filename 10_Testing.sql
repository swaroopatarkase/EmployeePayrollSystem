USE EmployeePayrollDB;
GO

-- 1. Test Departments table

SELECT * FROM Departments;
GO

-- 2. Test Employees table

SELECT * FROM Employees;
GO

-- 3. Test Attendance table

SELECT * FROM Attendance;
GO

-- 4. Test Leaves table

SELECT * FROM Leaves;
GO

-- 5. Test SalaryPayments table

SELECT * FROM SalaryPayments;
GO


-- 6. Test Stored Procedures

EXEC GetAllEmployees;
GO

EXEC GetEmployeeByID @EmployeeID = 1;
GO

EXEC GetEmployeesByDepartment @DepartmentID = 1;
GO


-- 7. Test Views

SELECT * FROM vw_EmployeeDetails;
GO

SELECT * FROM vw_HighSalaryEmployees;
GO

SELECT * FROM vw_ITEmployees;
GO

SELECT * FROM vw_EmployeeAttendance;
GO

SELECT * FROM vw_EmployeePayroll;
GO


-- 8. Test Scalar Functions

SELECT dbo.CalculateAnnualSalary(35000)
    AS AnnualSalary;
GO

SELECT dbo.CalculateMonthlyBonus(35000)
    AS MonthlyBonus;
GO


-- 9. Test Table-Valued Functions

SELECT * FROM dbo.GetEmployeesByDepartment(1);
GO

SELECT * FROM dbo.GetEmployeesBySalary(35000);
GO


-- 10. Test Indexes

SELECT
    name AS IndexName,
    type_desc AS IndexType
FROM sys.indexes
WHERE object_id = OBJECT_ID('dbo.Employees')
  AND name IS NOT NULL;
GO


-- 11. Test Salary Update Trigger
-- This transaction tests the trigger and then rolls back
-- so the original employee salary remains unchanged.

BEGIN TRANSACTION;

UPDATE Employees
SET Salary = Salary + 100
WHERE EmployeeID = 1;

SELECT *
FROM SalaryAudit
WHERE EmployeeID = 1
ORDER BY AuditID DESC;

ROLLBACK TRANSACTION;
GO


-- 12. Verify original salary after rollback

SELECT
    EmployeeID,
    EmployeeName,
    Salary
FROM Employees
WHERE EmployeeID = 1;
GO


-- 13. Verify database name

SELECT DB_NAME() AS CurrentDatabase;
GO