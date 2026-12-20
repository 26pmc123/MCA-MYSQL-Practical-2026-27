-- 1. CGPA between 7 and 8.5
SELECT * FROM Students
WHERE CGPA BETWEEN 7.0 AND 8.5;

-- 2. CGPA between 6 and 7.5
SELECT * FROM Students
WHERE CGPA BETWEEN 6.0 AND 7.5;

-- 3. Fees between 3000 and 8000
SELECT * FROM TrainingPrograms
WHERE Fee BETWEEN 3000 AND 8000;

-- 4. Scores between 60 and 80
SELECT * FROM Registrations
WHERE Score BETWEEN 60 AND 80;

-- 5. Semester between 2 and 4
SELECT * FROM Students
WHERE Semester BETWEEN 2 AND 4;