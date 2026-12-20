USE College_db;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50),
    Gender VARCHAR(10),
    Department VARCHAR(20),
    Semester INT,
    CGPA DECIMAL(3,2),
    City VARCHAR(30)
);

CREATE TABLE TrainingPrograms (
    ProgramID INT PRIMARY KEY,
    ProgramName VARCHAR(50),
    Trainer VARCHAR(50),
    Fee DECIMAL(10,2),
    Duration INT
);

CREATE TABLE Registrations (
    RegistrationID INT PRIMARY KEY,
    StudentID INT,
    ProgramID INT,
    RegistrationDate DATE,
    Status VARCHAR(20),
    Score INT,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (ProgramID) REFERENCES TrainingPrograms(ProgramID)
);

CREATE TABLE ScholarshipStudents (
    StudentID INT,
    StudentName VARCHAR(50),
    Department VARCHAR(20),
    CGPA DECIMAL(3,2)
);

INSERT INTO Students VALUES
(101,'Arun','Male','MCA',2,8.50,'Kottayam'),
(102,'Anjali','Female','MBA',3,9.10,'Idukki'),
(103,'Rahul','Male','BCA',4,7.20,'Ernakulam'),
(104,'Akhila','Female','MCA',2,8.90,'Kollam'),
(105,'Vishnu','Male','MBA',4,6.80,'Kottayam'),
(106,'Meera','Female','BCA',3,7.80,'Idukki'),
(107,'Alan','Male','MCA',4,9.30,'Ernakulam'),
(108,'Sneha','Female','MBA',2,8.00,'Kollam'),
(109,'Nikhil','Male','BCA',2,5.90,'Kottayam'),
(110,'Anu','Female','MCA',3,7.50,'Idukki');

INSERT INTO TrainingPrograms VALUES
(1,'Java Programming','John',5000,30),
(2,'Python Programming','David',6000,45),
(3,'Web Development','Robert',4000,30),
(4,'Data Science','John',8000,60);

INSERT INTO Registrations VALUES
(1,101,1,'2026-01-01','Completed',85),
(2,102,2,'2026-01-02','Registered',NULL),
(3,103,3,'2026-01-03','Cancelled',45),
(4,104,1,'2026-01-04','Completed',90),
(5,105,2,'2026-01-05','Registered',NULL),
(6,106,3,'2026-01-06','Completed',75),
(7,107,4,'2026-01-07','Registered',NULL),
(8,108,4,'2026-01-08','Cancelled',50),
(9,109,1,'2026-01-09','Completed',60),
(10,110,2,'2026-01-10','Registered',NULL),
(11,101,3,'2026-01-11','Completed',88),
(12,102,4,'2026-01-12','Completed',95);
