-- =========================================
-- 1. Departments Table
-- =========================================

USE EmployeePayrollDB;
GO

CREATE TABLE Departments
(
    DepartmentID INT PRIMARY KEY IDENTITY(1,1),
    DepartmentName VARCHAR(100) NOT NULL UNIQUE
);
GO


-- =========================================
-- 2. Employees Table
-- =========================================

CREATE TABLE Employees
(
    EmployeeID INT PRIMARY KEY IDENTITY(1,1),

    EmployeeName VARCHAR(100) NOT NULL,

    Email VARCHAR(100) NOT NULL UNIQUE,

    Phone VARCHAR(15),

    Gender VARCHAR(10),

    Salary DECIMAL(10,2) NOT NULL
        CHECK (Salary > 0),

    JoiningDate DATE NOT NULL,

    DepartmentID INT NOT NULL,

    FOREIGN KEY (DepartmentID)
        REFERENCES Departments(DepartmentID)
);
GO

-- =========================================
-- 3. Attendance Table
-- =========================================

CREATE TABLE Attendance
(
    AttendanceID INT PRIMARY KEY IDENTITY(1,1),

    EmployeeID INT NOT NULL,

    AttendanceDate DATE NOT NULL,

    Status VARCHAR(10) NOT NULL
        CHECK (Status IN ('Present', 'Absent', 'Leave')),

    FOREIGN KEY (EmployeeID)
        REFERENCES Employees(EmployeeID),

    UNIQUE (EmployeeID, AttendanceDate)
);
GO


-- =========================================
-- 4. Leaves Table
-- =========================================

CREATE TABLE Leaves
(
    LeaveID INT PRIMARY KEY IDENTITY(1,1),

    EmployeeID INT NOT NULL,

    StartDate DATE NOT NULL,

    EndDate DATE NOT NULL,

    Reason VARCHAR(200),

    LeaveStatus VARCHAR(20) NOT NULL
        DEFAULT 'Pending',

    FOREIGN KEY (EmployeeID)
        REFERENCES Employees(EmployeeID),

    CHECK (EndDate >= StartDate),

    CHECK (LeaveStatus IN ('Pending', 'Approved', 'Rejected'))
);
GO


-- =========================================
-- 5. SalaryPayments Table
-- =========================================

CREATE TABLE SalaryPayments
(
    PaymentID INT PRIMARY KEY IDENTITY(1,1),

    EmployeeID INT NOT NULL,

    PaymentMonth INT NOT NULL
        CHECK (PaymentMonth BETWEEN 1 AND 12),

    PaymentYear INT NOT NULL
        CHECK (PaymentYear >= 2000),

    BasicSalary DECIMAL(10,2) NOT NULL
        CHECK (BasicSalary > 0),

    Bonus DECIMAL(10,2) NOT NULL DEFAULT 0
        CHECK (Bonus >= 0),

    Deductions DECIMAL(10,2) NOT NULL DEFAULT 0
        CHECK (Deductions >= 0),

    NetSalary AS (BasicSalary + Bonus - Deductions),

    PaymentDate DATE NOT NULL,

    FOREIGN KEY (EmployeeID)
        REFERENCES Employees(EmployeeID),

    UNIQUE (EmployeeID, PaymentMonth, PaymentYear),

    CHECK (BasicSalary + Bonus >= Deductions)
);
GO