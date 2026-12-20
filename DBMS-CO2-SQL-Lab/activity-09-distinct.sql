-- 1. Different departments
SELECT DISTINCT Department
FROM Students;

-- 2. Different cities
SELECT DISTINCT City
FROM Students;

-- 3. Different registration statuses
SELECT DISTINCT Status
FROM Registrations;

-- 4. Different semesters
SELECT DISTINCT Semester
FROM Students;

-- 5. Unique department and city combinations
SELECT DISTINCT Department, City
FROM Students;

-- 6. Different programmes registered for
SELECT DISTINCT ProgramID
FROM Registrations;