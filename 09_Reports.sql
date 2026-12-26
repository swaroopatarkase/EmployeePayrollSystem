USE EmployeePayrollDB;
GO

-- 1. Display all employees with their department names

SELECT
    E.EmployeeID,
    E.EmployeeName,
    E.Email,
    E.Salary,
    D.DepartmentName
FROM Employees E
INNER JOIN Departments D
    ON E.DepartmentID = D.DepartmentID;
GO


-- 2. Display employees earning more than 35000

SELECT
    EmployeeName,
    Salary
FROM Employees
WHERE Salary > 35000
ORDER BY Salary DESC;
GO


-- 3. Count employees in each department

SELECT
    D.DepartmentName,
    COUNT(E.EmployeeID) AS TotalEmployees
FROM Departments D
LEFT JOIN Employees E
    ON D.DepartmentID = E.DepartmentID
GROUP BY D.DepartmentName;
GO


-- 4. Calculate average salary department-wise

SELECT
    D.DepartmentName,
    AVG(E.Salary) AS AverageSalary
FROM Departments D
INNER JOIN Employees E
    ON D.DepartmentID = E.DepartmentID
GROUP BY D.DepartmentName;
GO


-- 5. Find the highest-paid employee

SELECT TOP 1
    EmployeeName,
    Salary
FROM Employees
ORDER BY Salary DESC;
GO


-- 6. Find the second-highest distinct salary

SELECT MAX(Salary) AS SecondHighestSalary
FROM Employees
WHERE Salary < (
    SELECT MAX(Salary)
    FROM Employees
);
GO


-- 7. Find employees earning above the company average

SELECT
    EmployeeName,
    Salary
FROM Employees
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
);
GO


-- 8. Rank employees by salary

SELECT
    EmployeeName,
    Salary,
    DENSE_RANK() OVER (
        ORDER BY Salary DESC
    ) AS SalaryRank
FROM Employees;
GO


-- 9. Rank employees within each department

SELECT
    EmployeeName,
    DepartmentID,
    Salary,
    DENSE_RANK() OVER (
        PARTITION BY DepartmentID
        ORDER BY Salary DESC
    ) AS DepartmentSalaryRank
FROM Employees;
GO


-- 10. Display attendance details

SELECT
    E.EmployeeName,
    A.AttendanceDate,
    A.Status
FROM Employees E
INNER JOIN Attendance A
    ON E.EmployeeID = A.EmployeeID
ORDER BY A.AttendanceDate;
GO


-- 11. Display leave details

SELECT
    E.EmployeeName,
    L.StartDate,
    L.EndDate,
    L.Reason,
    L.LeaveStatus
FROM Employees E
INNER JOIN Leaves L
    ON E.EmployeeID = L.EmployeeID;
GO


-- 12. Display payroll details

SELECT
    E.EmployeeName,
    S.PaymentMonth,
    S.PaymentYear,
    S.BasicSalary,
    S.Bonus,
    S.Deductions,
    S.NetSalary
FROM Employees E
INNER JOIN SalaryPayments S
    ON E.EmployeeID = S.EmployeeID
ORDER BY S.PaymentYear DESC, S.PaymentMonth DESC;
GO


-- 13. Calculate total monthly payroll

SELECT
    PaymentMonth,
    PaymentYear,
    SUM(NetSalary) AS TotalPayroll
FROM SalaryPayments
GROUP BY PaymentMonth, PaymentYear
ORDER BY PaymentYear DESC, PaymentMonth DESC;
GO


-- 14. Find employees who have no payroll records

SELECT
    E.EmployeeID,
    E.EmployeeName
FROM Employees E
LEFT JOIN SalaryPayments S
    ON E.EmployeeID = S.EmployeeID
WHERE S.EmployeeID IS NULL;
GO


-- 15. Count attendance statuses

SELECT
    Status,
    COUNT(*) AS TotalRecords
FROM Attendance
GROUP BY Status;
GO


-- 16. Find pending leave requests

SELECT
    E.EmployeeName,
    L.StartDate,
    L.EndDate,
    L.Reason
FROM Employees E
INNER JOIN Leaves L
    ON E.EmployeeID = L.EmployeeID
WHERE L.LeaveStatus = 'Pending';
GO