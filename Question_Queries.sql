USE travel_reimbursement;

-- ============================================================
--  Q1: Among all employees, how many travel requests were
--      approved and disapproved?
-- ============================================================
SELECT
    Approval_Status,
    COUNT(*) AS Number_of_Requests
FROM Travel_Request
WHERE Approval_Status IN ('Approved','Disapproved')
GROUP BY Approval_Status;
 
 
-- ============================================================
--  Q2: For each department, which employees have approved
--      travel requests, and what are their department, name,
--      position, and purpose of travel?
-- ============================================================
SELECT
    e.Department_Name,
    CONCAT(e.First_name, ' ', e.Last_name)              AS Employee_Name,
    GROUP_CONCAT(DISTINCT ep.Position ORDER BY ep.Position SEPARATOR ', ')
                                                         AS Position,
    tr.Purpose,
    tr.Trip_ID,
    tr.Start_date,
    tr.End_date
FROM Travel_Request tr
JOIN Employee          e  ON tr.Traveller_ID = e.Employee_ID
JOIN Employee_Position ep ON e.Employee_ID   = ep.Employee_ID
WHERE tr.Approval_Status = 'Approved'
GROUP BY
    e.Department_Name,
    e.Employee_ID,
    e.First_name,
    e.Last_name,
    tr.Trip_ID,
    tr.Purpose,
    tr.Start_date,
    tr.End_date
ORDER BY e.Department_Name, e.Last_name;
 
 
-- ============================================================
--  Q3: What are the average per diem and receipt-based expenses
--      across all employees within a given date range?
--      Date range: 2024-01-01 to 2024-12-31
-- ============================================================
SELECT
    AVG(CASE WHEN r.Per_Diem_Flag = 1  THEN r.Total_Amount ELSE NULL END)
        AS Avg_Per_Diem_Expense,
    AVG(CASE WHEN r.Receipt_Flag = 1   THEN r.Total_Amount ELSE NULL END)
        AS Avg_Receipt_Based_Expense
FROM Travel_Reimbursement r
JOIN Travel_Request tr ON r.Trip_ID = tr.Trip_ID
WHERE tr.Start_date BETWEEN '2024-01-01' AND '2024-12-31';
 
 
-- ============================================================
--  Q4: Which employee has the highest total travel expenses
--      within a given date range, and what are the
--      corresponding travel expense details?
--      Date range: 2024-01-01 to 2024-12-31
-- ============================================================
SELECT
    e.Employee_ID,
    CONCAT(e.First_name, ' ', e.Last_name) AS Employee_Name,
    e.Department_Name,
    tr.Trip_ID,
    tr.Purpose,
    tr.Start_date,
    tr.End_date,
    r.Expense_Category,
    r.Total_Amount
FROM Travel_Reimbursement r
JOIN Travel_Request tr ON r.Trip_ID = tr.Trip_ID
JOIN Employee       e  ON r.Traveller_ID = e.Employee_ID
WHERE r.Traveller_ID = (
    SELECT r2.Traveller_ID
    FROM Travel_Reimbursement r2
    JOIN Travel_Request tr2 ON r2.Trip_ID = tr2.Trip_ID
    WHERE tr2.Start_date BETWEEN '2024-01-01' AND '2024-12-31'
    GROUP BY r2.Traveller_ID
    ORDER BY SUM(r2.Total_Amount) DESC
    LIMIT 1
)
  AND tr.Start_date BETWEEN '2024-01-01' AND '2024-12-31'
ORDER BY tr.Start_date, r.Expense_Category;
 
 
-- ============================================================
--  Q5: Among employees in the Computer Science department,
--      what is the total reimbursed amount for each
--      expense category?
-- ============================================================
SELECT
    r.Expense_Category,
    SUM(r.Total_Amount) AS Total_Reimbursed
FROM Travel_Reimbursement r
JOIN Employee e ON r.Traveller_ID = e.Employee_ID
WHERE e.Department_Name = 'Computer Science'
  AND r.Reimbursement_Status IN ('Approved','Paid')
GROUP BY r.Expense_Category
ORDER BY Total_Reimbursed DESC;
 
 
-- ============================================================
--  Q6: For employees who have submitted personal vehicle
--      reimbursements, what is the average mileage, and how
--      many employees have mileage values above this average?
-- ============================================================
SELECT
    AVG(pvr.Mileage)                    AS Avg_Mileage,
    COUNT(DISTINCT CASE
        WHEN pvr.Mileage > (
            SELECT AVG(Mileage) FROM Personal_Vehicle_Reimbursement
        )
        THEN r.Traveller_ID
    END)                                AS Employees_Above_Average
FROM Personal_Vehicle_Reimbursement pvr
JOIN Travel_Reimbursement r ON pvr.Reimbursement_ID = r.Reimbursement_ID;
 
 
-- ============================================================
--  Q7: For each department, which expense category accounts
--      for the highest total reimbursed cost?
-- ============================================================
WITH DeptCategoryTotals AS (
    SELECT
        e.Department_Name,
        r.Expense_Category,
        SUM(r.Total_Amount) AS Category_Total
    FROM Travel_Reimbursement r
    JOIN Employee e ON r.Traveller_ID = e.Employee_ID
    WHERE r.Reimbursement_Status IN ('Approved','Paid')
    GROUP BY e.Department_Name, r.Expense_Category
),
DeptMax AS (
    SELECT
        Department_Name,
        MAX(Category_Total) AS Max_Total
    FROM DeptCategoryTotals
    GROUP BY Department_Name
)
SELECT
    dct.Department_Name,
    dct.Expense_Category AS Top_Expense_Category,
    dct.Category_Total   AS Total_Reimbursed
FROM DeptCategoryTotals dct
JOIN DeptMax dm
    ON dct.Department_Name = dm.Department_Name
   AND dct.Category_Total  = dm.Max_Total
ORDER BY dct.Department_Name;
 
 
-- ============================================================
--  Q8: Who are the department approvers and payroll officers,
--      and what are their department, name, position,
--      and employee ID?
-- ============================================================
SELECT
    e.Employee_ID,
    CONCAT(e.First_name, ' ', e.Last_name) AS Employee_Name,
    e.Department_Name,
    ep.Position
FROM Employee e
JOIN Employee_Position ep ON e.Employee_ID = ep.Employee_ID
WHERE ep.Position IN ('Department Administrator','Budget Officer','Payroll Officer')
ORDER BY ep.Position, e.Department_Name;