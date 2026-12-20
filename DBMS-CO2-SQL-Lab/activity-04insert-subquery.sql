-- 1. Insert eligible students
INSERT INTO ScholarshipStudents
(StudentID, StudentName, Department, CGPA)
SELECT StudentID, StudentName, Department, CGPA
FROM Students
WHERE CGPA >= 8.0;

-- 2. Display scholarship students
SELECT * FROM ScholarshipStudents;

-- 3. Make student 103 eligible
UPDATE Students
SET CGPA = 8.20
WHERE StudentID = 103;

-- 4. Insert newly eligible students
INSERT INTO ScholarshipStudents
(StudentID, StudentName, Department, CGPA)
SELECT StudentID, StudentName, Department, CGPA
FROM Students
WHERE CGPA >= 8.0
AND StudentID NOT IN (
    SELECT StudentID FROM ScholarshipStudents
);

-- 5. Verify
SELECT * FROM ScholarshipStudents;
