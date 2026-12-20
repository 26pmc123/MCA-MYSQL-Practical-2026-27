-- 1. MCA students with CGPA above 7.5
SELECT * FROM Students
WHERE CGPA > 7.5
AND Department = 'MCA';

-- 2. CGPA above 8 and semester 2
SELECT * FROM Students
WHERE CGPA > 8.0
AND Semester = 2;

-- 3. Students from Kottayam with CGPA above 7
SELECT * FROM Students
WHERE City = 'Kottayam'
AND CGPA > 7.0;

-- 4. Completed registrations with score above 70
SELECT * FROM Registrations
WHERE Status = 'Completed'
AND Score > 70;