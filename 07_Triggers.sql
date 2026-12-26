
-- =============================================
-- Employee Management & Payroll System
-- 07 - Triggers
-- =============================================

USE EmployeePayrollDB;
GO

-- =============================================
-- 1. Create Salary Audit Table
-- =============================================


IF OBJECT_ID('dbo.SalaryAudit', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.SalaryAudit
    (
        AuditID INT PRIMARY KEY IDENTITY(1,1),
        EmployeeID INT NOT NULL,
        OldSalary DECIMAL(10,2),
        NewSalary DECIMAL(10,2),
        ChangedDate DATETIME DEFAULT GETDATE()
    );
END;
GO

-- =============================================
-- 2. Salary Update Trigger
-- =============================================

CREATE OR ALTER TRIGGER dbo.trg_SalaryUpdate
ON dbo.Employees
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.SalaryAudit
    (
        EmployeeID,
        OldSalary,
        NewSalary
    )
    SELECT
        i.EmployeeID,
        d.Salary,
        i.Salary
    FROM inserted i
    INNER JOIN deleted d
        ON i.EmployeeID = d.EmployeeID
    WHERE i.Salary <> d.Salary;
END;
GO

-- =============================================
-- 3. Employee Insert Trigger
-- =============================================

CREATE OR ALTER TRIGGER dbo.trg_EmployeeInsert
ON dbo.Employees
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    PRINT 'New Employee Added Successfully';
END;
GO

-- =============================================
-- 4. Employee Delete Trigger
-- =============================================

CREATE OR ALTER TRIGGER dbo.trg_EmployeeDelete
ON dbo.Employees
AFTER DELETE
AS
BEGIN
    SET NOCOUNT ON;

    PRINT 'Employee Deleted Successfully';
END;
GO

-- =============================================
-- END OF TRIGGERS
-- =============================================