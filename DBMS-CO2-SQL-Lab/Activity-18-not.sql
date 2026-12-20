-- 1. Students not belonging to MCA
SELECT * FROM Students
WHERE NOT Department = 'MCA';

-- 2. Registrations not cancelled
SELECT * FROM Registrations
WHERE NOT Status = 'Cancelled';

-- 3. CGPA not between 6 and 8
SELECT * FROM Students
WHERE CGPA NOT BETWEEN 6.0 AND 8.0;

-- 4. Students not from Kottayam or Idukki
SELECT * FROM Students
WHERE City NOT IN ('Kottayam', 'Idukki');

-- 5. Fees not between 3000 and 8000
SELECT * FROM TrainingPrograms
WHERE Fee NOT BETWEEN 3000 AND 8000;