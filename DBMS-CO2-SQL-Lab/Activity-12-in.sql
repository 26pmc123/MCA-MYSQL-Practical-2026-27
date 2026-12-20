-- 1. MCA, MBA or BCA students
SELECT * FROM Students
WHERE Department IN ('MCA', 'MBA', 'BCA');

-- 2. Students from selected cities
SELECT * FROM Students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');

-- 3. Registered or Completed registrations
SELECT * FROM Registrations
WHERE Status IN ('Registered', 'Completed');

-- 4. Programmes conducted by John or David
SELECT * FROM TrainingPrograms
WHERE Trainer IN ('John', 'David');

-- 5. Students in semesters 2, 3 or 4
SELECT * FROM Students
WHERE Semester IN (2, 3, 4);