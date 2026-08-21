-- ============================================================
-- Hospital Management Database System
-- Complex SQL Queries
-- ============================================================

USE Bradley_Hospital;


-- ============================================================
-- Query 1
-- Find drug products available in multiple dosage forms
-- and multiple strengths.
-- ============================================================

SELECT
    p.DrugName,
    p.ProductNo,
    COUNT(DISTINCT p.Form) AS Dosage_Variants,
    COUNT(DISTINCT p.Strength) AS Strength_Variants
FROM Products p
GROUP BY p.DrugName, p.ProductNo
HAVING Dosage_Variants > 1
   AND Strength_Variants > 1
ORDER BY Dosage_Variants DESC,
         Strength_Variants DESC
LIMIT 10;


-- ============================================================
-- Query 2
-- Identify active ingredients associated with multiple
-- FDA submission classes.
-- ============================================================

SELECT
    p.ActiveIngredient,
    COUNT(DISTINCT scl.SubmissionClassCode) AS Class_Variants
FROM Products p
JOIN Submissions s
    ON p.ApplNo = s.ApplNo
JOIN SubmissionClass_Lookup scl
    ON s.SubmissionClassCodeID = scl.SubmissionClassCodeID
GROUP BY p.ActiveIngredient
HAVING Class_Variants > 1
ORDER BY Class_Variants DESC
LIMIT 10;
-- ============================================================
-- Query 3
-- Find patients with outstanding balances on orders
-- older than 30 days.
-- ============================================================

SELECT
    p.Patient_ID,
    p.Name AS Patient_Name,
    b.Bill_ID,
    b.Total_Amount - b.Customer_Pay AS Outstanding_Amount,
    po.Order_Date
FROM Patient p
JOIN Patient_Order po
    ON p.Patient_ID = po.Patient_ID
JOIN Bill b
    ON po.Patient_Order_ID = b.Patient_Order_ID
WHERE DATEDIFF(CURDATE(), po.Order_Date) > 30
  AND b.Customer_Pay < b.Total_Amount
ORDER BY Outstanding_Amount DESC;


-- ============================================================
-- Query 4
-- Summarize billing and payment amounts for each patient.
-- ============================================================

SELECT
    p.Patient_ID,
    p.Name AS Patient_Name,
    SUM(b.Total_Amount) AS Total_Billed,
    SUM(b.Insurance_Pay) AS Insurance_Paid,
    SUM(b.Customer_Pay) AS Customer_Paid
FROM Patient p
JOIN Patient_Order po
    ON p.Patient_ID = po.Patient_ID
JOIN Bill b
    ON po.Patient_Order_ID = b.Patient_Order_ID
GROUP BY p.Patient_ID, p.Name
ORDER BY Total_Billed DESC
LIMIT 10;
-- ============================================================
-- Query 5
-- Identify drugs used for the same indication in
-- multiple dosage forms.
-- ============================================================

SELECT
    d.drugname,
    i.indi_pt AS Indication,
    COUNT(DISTINCT d.dose_form) AS Form_Variants
FROM Drug d
JOIN Indication i
    ON d.primaryid = i.primaryid
   AND d.drug_seq = i.indi_drug_seq
GROUP BY d.drugname, i.indi_pt
HAVING Form_Variants > 1
ORDER BY Form_Variants DESC
LIMIT 10;


-- ============================================================
-- Query 6
-- Analyze adverse reactions for drugs with
-- dechallenge or rechallenge information.
-- ============================================================

SELECT
    d.drugname,
    r.pt AS Adverse_Reaction,
    COUNT(*) AS Dose_Change_Count
FROM Drug d
JOIN Reaction r
    ON d.primaryid = r.primaryid
WHERE d.dechal = 'Y'
   OR d.rechal = 'Y'
GROUP BY d.drugname, r.pt
ORDER BY Dose_Change_Count DESC
LIMIT 10;
-- ============================================================
-- Query 7
-- Compare adverse-event outcomes across therapy
-- duration categories.
-- ============================================================

SELECT
    CASE
        WHEN t.dur < 30 THEN 'Short-Term'
        WHEN t.dur BETWEEN 30 AND 180 THEN 'Medium-Term'
        ELSE 'Long-Term'
    END AS Therapy_Duration_Category,
    o.outc_cod AS Outcome,
    COUNT(*) AS Outcome_Count
FROM Therapy t
JOIN Outcome o
    ON t.primaryid = o.primaryid
GROUP BY Therapy_Duration_Category, o.outc_cod
ORDER BY Outcome_Count DESC
LIMIT 10;


-- ============================================================
-- Query 8
-- Find the most frequently reported adverse reactions
-- for a selected patient age group.
-- ============================================================

SELECT
    r.pt AS Adverse_Reaction,
    COUNT(*) AS Frequency
FROM Reaction r
JOIN Demographic dem
    ON r.primaryid = dem.primaryid
WHERE dem.age_grp = 'A'
GROUP BY r.pt
ORDER BY Frequency DESC
LIMIT 5;
