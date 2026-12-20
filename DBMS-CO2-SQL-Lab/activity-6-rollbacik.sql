-- 1. Display original fee
SELECT * FROM TrainingPrograms
WHERE ProgramID = 2;

-- 2. Start transaction
START TRANSACTION;

-- 3. Incorrectly update fee
UPDATE TrainingPrograms
SET Fee = 10000
WHERE ProgramID = 2;

-- 4. Display modified fee
SELECT * FROM TrainingPrograms
WHERE ProgramID = 2;

-- 5. Undo the changes
ROLLBACK;

-- 6. Verify original fee
SELECT * FROM TrainingPrograms
WHERE ProgramID = 2;

-- 7. Perform another update
START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 2;

COMMIT;

-- Verify
SELECT * FROM TrainingPrograms
WHERE ProgramID = 2;
