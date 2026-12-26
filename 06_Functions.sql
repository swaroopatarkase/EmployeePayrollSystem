
-- =============================================
-- Employee Management & Payroll System
-- 06 - SQL Functions
-- =============================================

USE EmployeePayrollDB;
GO

-- =============================================
-- 1. Calculate Annual Salary
-- Scalar-Valued Function
-- =============================================

CREATE OR ALTER FUNCTION dbo.CalculateAnnualSalary
(
    @MonthlySalary DECIMAL(10,2)
)
RETURNS DECIMAL(12,2)
AS
BEGIN
    RETURN @MonthlySalary * 12;
END;
GO

-- =============================================
-- 2. Calculate Monthly Bonus
-- Returns 10% of monthly salary
-- =============================================

CREATE OR ALTER FUNCTION dbo.CalculateMonthlyBonus
(
    @Salary DECIMAL(10,2)
)
RETURNS DECIMAL(10,2)
AS
BEGIN
    RETURN @Salary * 0.10;
END;
GO

-- =============================================
-- 3. Get Employees By Department
-- Table-Valued Function
-- =============================================

CREATE OR ALTER FUNCTION dbo.GetEmployeesByDepartment
(
    @DepartmentID INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        EmployeeID,
        EmployeeName,
        Email,
        Salary,
        DepartmentID
    FROM Employees
    WHERE DepartmentID = @DepartmentID
);
GO

-- =============================================
-- 4. Get Employees By Minimum Salary
-- Table-Valued Function
-- =============================================

CREATE OR ALTER FUNCTION dbo.GetEmployeesBySalary
(
    @MinimumSalary DECIMAL(10,2)
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        EmployeeID,
        EmployeeName,
        Email,
        Salary,
        DepartmentID
    FROM Employees
    WHERE Salary > @MinimumSalary
);
GO

-- =============================================
-- END OF FUNCTIONS
-- =============================================
