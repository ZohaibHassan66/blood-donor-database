-- =============================================
--   Blood Donor Database - Sample Queries
--   Author: Zohaib Hassan | IUB | 2nd Semester
-- =============================================


-- -------------------------
-- 🔵 BASIC SELECT QUERIES
-- -------------------------

-- 1. Get a list of all donors
SELECT * FROM donor;

-- 2. Get a list of all patients
SELECT * FROM patient;

-- 3. Get all blood banks with their order count
SELECT Branch_Name, Orders FROM blood_bank;

-- 4. Get all delivered orders only
SELECT * FROM blood_order WHERE Status = 'Delivered';

-- 5. Get all pending orders only
SELECT * FROM blood_order WHERE Status = 'Pending';


-- -------------------------
-- 🟡 WHERE CLAUSE QUERIES
-- -------------------------

-- 6. Get all donors under the age of 25
SELECT Donor_Name, Age FROM donor WHERE Age < 25;

-- 7. Get blood records with cost greater than 25000
SELECT Blood_Group, Cost FROM blood WHERE Cost > 25000;

-- 8. Get the blood bank with the highest number of orders
SELECT Branch_Name, Orders 
FROM blood_bank 
ORDER BY Orders DESC 
LIMIT 1;

-- 9. Get all blood types available at Victoria blood bank
SELECT bt.Blood_Type 
FROM blood_bank_blood_types bt
JOIN blood_bank bb ON bt.Blood_Bank_ID = bb.Blood_Bank_ID
WHERE bb.Branch_Name = 'Victoria';


-- -------------------------
-- 🟠 JOIN QUERIES
-- -------------------------

-- 10. Get each donor along with their donated blood group
SELECT d.Donor_Name, b.Blood_Group, b.Cost
FROM donor d
JOIN blood b ON d.Donor_ID = b.Donor_ID;

-- 11. Get each blood bank along with its manager
SELECT bb.Branch_Name, bbm.Name AS Manager_Name, bbm.Contact_Number
FROM blood_bank bb
JOIN blood_bank_manager bbm ON bb.Blood_Bank_ID = bbm.blood_bank_id;

-- 12. Get all blood types stored in each blood bank
SELECT bb.Branch_Name, bt.Blood_Type
FROM blood_bank bb
JOIN blood_bank_blood_types bt ON bb.Blood_Bank_ID = bt.Blood_Bank_ID
ORDER BY bb.Branch_Name;

-- 13. Get each patient's order along with the hospital name
SELECT p.Patient_Name, h.Hospital_Name, bo.Status, bo.Order_Date
FROM blood_order bo
JOIN patient p ON bo.Patient_ID = p.Patient_ID
JOIN hospital h ON bo.Hospital_ID = h.Hospital_ID;

-- 14. Get each receptionist along with their assigned blood bank
SELECT r.Employee_Name, bb.Branch_Name, r.Contact_Number
FROM receptionist r
JOIN blood_bank bb ON r.Blood_Bank_ID = bb.Blood_Bank_ID;


-- -------------------------
-- 🔴 AGGREGATE QUERIES
-- -------------------------

-- 16. Get the total number of donors
SELECT COUNT(*) AS Total_Donors FROM donor;

-- 17. Get the average cost of blood
SELECT AVG(Cost) AS Average_Cost FROM blood;

-- 18. Get the most expensive blood group
SELECT Blood_Group, MAX(Cost) AS Max_Cost FROM blood;

-- 19. Get the total number of orders per status
SELECT Status, COUNT(*) AS Total_Orders 
FROM blood_order 
GROUP BY Status;

-- 20. Get the number of blood types available in each blood bank
SELECT bb.Branch_Name, COUNT(bt.Blood_Type) AS Total_Blood_Types
FROM blood_bank bb
JOIN blood_bank_blood_types bt ON bb.Blood_Bank_ID = bt.Blood_Bank_ID
GROUP BY bb.Branch_Name;
