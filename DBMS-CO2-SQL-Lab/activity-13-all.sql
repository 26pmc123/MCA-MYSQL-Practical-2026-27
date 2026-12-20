-- 1. CGPA greater than every BCA student
SELECT * FROM Students
WHERE CGPA > ALL (
    SELECT CGPA
    FROM Students
    WHERE Department = 'BCA'
);

-- 2. Scores greater than all scores in programme 1
SELECT * FROM Registrations
WHERE Score > ALL (
    SELECT Score
    FROM Registrations
    WHERE ProgramID = 1
    AND Score IS NOT NULL
);

-- 3. Fees greater than all programmes conducted by John
SELECT * FROM TrainingPrograms
WHERE Fee > ALL (
    SELECT Fee
    FROM TrainingPrograms
    WHERE Trainer = 'John'
);