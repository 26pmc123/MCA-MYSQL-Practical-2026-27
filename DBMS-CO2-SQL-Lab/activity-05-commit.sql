-- 1. Display existing fee
SELECT * FROM TrainingPrograms
WHERE ProgramID = 1;

-- 2. Start transaction
START TRANSACTION;

-- 3. Increase fee by 500
UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 1;

-- 4. Verify updated fee
SELECT * FROM TrainingPrograms
WHERE ProgramID = 1;

-- 5. Save permanently
COMMIT;

-- 6. Verify after commit
SELECT * FROM TrainingPrograms
WHERE ProgramID = 1;
