-- 1. MCA students with CGPA above 8 in semester 2 or 4
SELECT * FROM Students
WHERE Department = 'MCA'
AND CGPA > 8.0
AND (Semester = 2 OR Semester = 4);

-- 2. MCA or MBA students with CGPA above 7.5
SELECT * FROM Students
WHERE (Department = 'MCA' OR Department = 'MBA')
AND CGPA > 7.5;

-- 3. Completed above 70 OR Registered above 80
SELECT * FROM Registrations
WHERE (Status = 'Completed' AND Score > 70)
OR (Status = 'Registered' AND Score > 80);

-- 4. Students not from Kottayam with CGPA above 7
SELECT * FROM Students
WHERE City <> 'Kottayam'
AND CGPA > 7.0;

-- 5. CGPA between 7 and 9 and MCA or MBA
SELECT * FROM Students
WHERE CGPA BETWEEN 7.0 AND 9.0
AND Department IN ('MCA', 'MBA');