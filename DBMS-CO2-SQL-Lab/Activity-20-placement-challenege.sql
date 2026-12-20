-- 1. MCA and MBA students
SELECT * FROM Students
WHERE Department IN ('MCA', 'MBA');

-- 2. Students with CGPA above 8
SELECT * FROM Students
WHERE CGPA > 8.0;

-- 3. CGPA higher than every BCA student
SELECT * FROM Students
WHERE CGPA > ALL (
    SELECT CGPA FROM Students
    WHERE Department = 'BCA'
);

-- 4. Students from selected cities
SELECT * FROM Students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');

-- 5. Names starting with A and CGPA above 7
SELECT * FROM Students
WHERE StudentName LIKE 'A%'
AND CGPA > 7.0;

-- 6. CGPA between 7 and 9 excluding Kottayam
SELECT * FROM Students
WHERE CGPA BETWEEN 7.0 AND 9.0
AND City <> 'Kottayam';

-- 7. Completed training with scores above 75
SELECT * FROM Registrations
WHERE Status = 'Completed'
AND Score > 75;

-- 8. Students who have not received scores
SELECT * FROM Registrations
WHERE Score IS NULL;

-- 9. Training fee after 10% discount
SELECT ProgramName,
       Fee,
       Fee * 0.90 AS Discounted_Fee
FROM TrainingPrograms;

-- 10. Insert eligible students into scholarship table
INSERT INTO ScholarshipStudents
(StudentID, StudentName, Department, CGPA)
SELECT StudentID, StudentName, Department, CGPA
FROM Students
WHERE CGPA >= 8.0
AND StudentID NOT IN (
    SELECT StudentID FROM ScholarshipStudents
);

-- 11. Update selected registration status
UPDATE Registrations
SET Status = 'Completed'
WHERE RegistrationID = 7;

-- 12. Delete cancelled registrations
DELETE FROM Registrations
WHERE Status = 'Cancelled';

-- 13. Demonstrate COMMIT
START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 1;

COMMIT;

-- 14. Demonstrate ROLLBACK
START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = 10000
WHERE ProgramID = 2;

ROLLBACK;