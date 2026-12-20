-- 2. Delete all cancelled registrations
DELETE FROM Registrations
WHERE Status = 'Cancelled';

-- 3. Delete registrations of programme 4
DELETE FROM Registrations
WHERE ProgramID = 4;

-- 4. Verify deletion
SELECT * FROM Registrations;

-- 5. Attempt to delete student with registration
DELETE FROM Students
WHERE StudentID = 101;
