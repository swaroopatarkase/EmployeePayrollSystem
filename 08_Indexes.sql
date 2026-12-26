USE EmployeePayrollDB;
GO

-- 1. Index on Employee Email
-- Helps search employees using their email.

IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Employees_Email'
      AND object_id = OBJECT_ID('dbo.Employees')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Employees_Email
    ON dbo.Employees(Email);
END;
GO


-- 2. Index on Employee Salary
-- Helps filter employees based on salary.

IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Employees_Salary'
      AND object_id = OBJECT_ID('dbo.Employees')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Employees_Salary
    ON dbo.Employees(Salary);
END;
GO


-- 3. Composite Index on DepartmentID and Salary
-- Helps search employees by department and salary together.

IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Employees_Department_Salary'
      AND object_id = OBJECT_ID('dbo.Employees')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Employees_Department_Salary
    ON dbo.Employees(DepartmentID, Salary);
END;
GO


-- 4. Display all indexes created on Employees table

SELECT
    name AS IndexName,
    type_desc AS IndexType
FROM sys.indexes
WHERE object_id = OBJECT_ID('dbo.Employees')
  AND name IS NOT NULL;
GO