SELECT * FROM Students;
SELECT * FROM TrainingPrograms;
SELECT * FROM Registrations;

-- 1. Change city of student 101
UPDATE Students
SET City = 'Thiruvananthapuram'
WHERE StudentID = 101;

-- 2. Update CGPA of student 102
UPDATE Students
SET CGPA = 9.50
WHERE StudentID = 102;

-- 3. Increase programme 1 fee by 10%
UPDATE TrainingPrograms
SET Fee = Fee * 1.10
WHERE ProgramID = 1;

-- 4. Change registration status
UPDATE Registrations
SET Status = 'Completed'
WHERE RegistrationID = 2;

-- 5. Update scores of students in programme 1
UPDATE Registrations
SET Score = 90
WHERE ProgramID = 1;

-- 6. Update status of all registrations in programme 2
UPDATE Registrations
SET Status = 'Completed'
WHERE ProgramID = 2;
