-- =========================================
-- 1. Insert Departments
-- =========================================

USE EmployeePayrollDB;
GO

INSERT INTO Departments (DepartmentName)
VALUES
('IT'),
('HR'),
('Finance'),
('Marketing'),
('Sales');
GO

-- =========================================
-- 2. Insert Employees
-- =========================================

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
('Rahul Sharma', 'rahul@gmail.com', '9876543210',
 'Male', 35000, '2024-01-15', 1),

('Priya Patil', 'priya@gmail.com', '9876543211',
 'Female', 40000, '2024-02-10', 2),

('Amit Joshi', 'amit@gmail.com', '9876543212',
 'Male', 30000, '2024-03-05', 3),

('Sneha Kulkarni', 'sneha@gmail.com', '9876543213',
 'Female', 45000, '2024-04-20', 1),

('Rohan Deshmukh', 'rohan@gmail.com', '9876543214',
 'Male', 32000, '2024-05-12', 4),

('Pooja Shah', 'pooja@gmail.com', '9876543216',
 'Female', 38000, '2025-08-01', 1);
GO

-- =========================================
-- 3. Insert Attendance
-- =========================================

INSERT INTO Attendance
(
    EmployeeID,
    AttendanceDate,
    Status
)
VALUES
(1, '2026-12-01', 'Present'),
(2, '2026-12-01', 'Absent'),
(3, '2026-12-01', 'Present'),
(4, '2026-12-01', 'Leave'),
(5, '2026-12-01', 'Present'),
(6, '2026-12-01', 'Present');
GO

-- =========================================
-- 4. Insert Leaves
-- =========================================

INSERT INTO Leaves
(
    EmployeeID,
    StartDate,
    EndDate,
    Reason,
    LeaveStatus
)
VALUES
(1, '2026-12-10', '2026-12-11',
 'Sick Leave', 'Approved'),

(2, '2026-12-12', '2026-12-13',
 'Personal Work', 'Rejected'),

(3, '2026-12-15', '2026-12-16',
 'Family Function', 'Pending'),

(4, '2026-12-20', '2026-12-21',
 'Vacation', 'Pending');
GO

-- =========================================
-- 5. Insert Salary Payments
-- =========================================

INSERT INTO SalaryPayments
(
    EmployeeID,
    PaymentMonth,
    PaymentYear,
    BasicSalary,
    Bonus,
    Deductions,
    PaymentDate
)
VALUES
(1, 12, 2026, 35000, 2000, 1000, '2026-12-25'),

(2, 12, 2026, 40000, 3000, 1000, '2026-12-25'),

(3, 12, 2026, 30000, 1500, 500, '2026-12-25'),

(4, 12, 2026, 45000, 2500, 1500, '2026-12-25'),

(5, 12, 2026, 32000, 1000, 500, '2026-12-25'),

(6, 12, 2026, 38000, 2000, 1000, '2026-12-25');
GO