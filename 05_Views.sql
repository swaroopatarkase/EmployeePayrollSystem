
-- =============================================
-- Employee Management & Payroll System
-- 05 - Views
-- =============================================

USE EmployeePayrollDB;
GO

-- =============================================
-- 1. Employee Details View
-- Displays employee and department information
-- =============================================

CREATE OR ALTER VIEW vw_EmployeeDetails
AS
SELECT
    e.EmployeeID,
    e.EmployeeName,
    e.Email,
    e.Phone,
    e.Gender,
    e.Salary,
    e.JoiningDate,
    d.DepartmentName
FROM Employees e
INNER JOIN Departments d
    ON e.DepartmentID = d.DepartmentID;
GO

-- =============================================
-- 2. High Salary Employees View
-- Displays employees earning above 35000
-- =============================================

CREATE OR ALTER VIEW vw_HighSalaryEmployees
AS
SELECT
    EmployeeID,
    EmployeeName,
    Email,
    Salary
FROM Employees
WHERE Salary > 35000;
GO

-- =============================================
-- 3. IT Employees View
-- Displays employees working in IT department
-- =============================================

CREATE OR ALTER VIEW vw_ITEmployees
AS
SELECT
    e.EmployeeID,
    e.EmployeeName,
    e.Email,
    e.Salary,
    d.DepartmentName
FROM Employees e
INNER JOIN Departments d
    ON e.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'IT';
GO

-- =============================================
-- 4. Employee Attendance View
-- Displays employee attendance details
-- =============================================

CREATE OR ALTER VIEW vw_EmployeeAttendance
AS
SELECT
    a.AttendanceID,
    e.EmployeeID,
    e.EmployeeName,
    a.AttendanceDate,
    a.Status
FROM Attendance a
INNER JOIN Employees e
    ON a.EmployeeID = e.EmployeeID;
GO

-- =============================================
-- 5. Employee Payroll View
-- Displays employee salary payment details
-- =============================================

CREATE OR ALTER VIEW vw_EmployeePayroll
AS
SELECT
    s.PaymentID,
    e.EmployeeID,
    e.EmployeeName,
    s.PaymentMonth,
    s.PaymentYear,
    s.BasicSalary,
    s.Bonus,
    s.Deductions,
    s.NetSalary,
    s.PaymentDate
FROM SalaryPayments s
INNER JOIN Employees e
    ON s.EmployeeID = e.EmployeeID;
GO

-- =============================================
-- END OF VIEWS
-- =============================================
