/* =========================================================
   NORMALIZATION QUERIES
   1NF, 2NF, 3NF AND BCNF
   ========================================================= */


/* =========================================================
   1NF (FIRST NORMAL FORM)
   ========================================================= */

CREATE TABLE Student_1NF (
    Student_ID INT,
    Student_Name VARCHAR(50),
    Department VARCHAR(50),
    Course_ID VARCHAR(10),
    Course_Name VARCHAR(50),
    Faculty_Name VARCHAR(50)
);

/* INSERT VALUES */

INSERT INTO Student_1NF
VALUES
(101, 'Arun', 'CSE', 'C101', 'DBMS', 'Kumar'),

(102, 'Priya', 'ECE', 'C102', 'Networks', 'Ravi'),

(103, 'Rahul', 'MECH', 'C103', 'CAD', 'Suresh');

/* DISPLAY TABLE */

SELECT * FROM Student_1NF;



/* =========================================================
   2NF (SECOND NORMAL FORM)
   ========================================================= */

/* STUDENT TABLE */

CREATE TABLE Student (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50),
    Department VARCHAR(50)
);

/* COURSE TABLE */

CREATE TABLE Course (
    Course_ID VARCHAR(10) PRIMARY KEY,
    Course_Name VARCHAR(50),
    Faculty_Name VARCHAR(50)
);

/* STUDENT-COURSE TABLE */

CREATE TABLE Student_Course (
    Student_ID INT,
    Course_ID VARCHAR(10),

    PRIMARY KEY (Student_ID, Course_ID),

    FOREIGN KEY (Student_ID)
    REFERENCES Student(Student_ID),

    FOREIGN KEY (Course_ID)
    REFERENCES Course(Course_ID)
);


/* INSERT VALUES */

INSERT INTO Student
VALUES
(101, 'Arun', 'CSE'),
(102, 'Priya', 'ECE');

INSERT INTO Course
VALUES
('C101', 'DBMS', 'Kumar'),
('C102', 'Networks', 'Ravi');

INSERT INTO Student_Course
VALUES
(101, 'C101'),
(102, 'C102');


/* DISPLAY TABLES */

SELECT * FROM Student;

SELECT * FROM Course;

SELECT * FROM Student_Course;



/* =========================================================
   3NF (THIRD NORMAL FORM)
   ========================================================= */

/* STUDENT TABLE */

CREATE TABLE Student_3NF (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50),
    Department VARCHAR(50)
);

/* COURSE TABLE */

CREATE TABLE Course_3NF (
    Course_ID VARCHAR(10) PRIMARY KEY,
    Course_Name VARCHAR(50)
);

/* FACULTY TABLE */

CREATE TABLE Faculty (
    Faculty_ID INT PRIMARY KEY,
    Faculty_Name VARCHAR(50)
);

/* COURSE-FACULTY TABLE */

CREATE TABLE Course_Faculty (
    Course_ID VARCHAR(10),
    Faculty_ID INT,

    PRIMARY KEY (Course_ID, Faculty_ID),

    FOREIGN KEY (Course_ID)
    REFERENCES Course_3NF(Course_ID),

    FOREIGN KEY (Faculty_ID)
    REFERENCES Faculty(Faculty_ID)
);

/* STUDENT-COURSE TABLE */

CREATE TABLE Student_Course_3NF (
    Student_ID INT,
    Course_ID VARCHAR(10),

    PRIMARY KEY(Student_ID, Course_ID),

    FOREIGN KEY(Student_ID)
    REFERENCES Student_3NF(Student_ID),

    FOREIGN KEY(Course_ID)
    REFERENCES Course_3NF(Course_ID)
);


/* INSERT VALUES */

INSERT INTO Student_3NF
VALUES
(101, 'Arun', 'CSE'),
(102, 'Priya', 'ECE');

INSERT INTO Course_3NF
VALUES
('C101', 'DBMS'),
('C102', 'Networks');

INSERT INTO Faculty
VALUES
(1, 'Kumar'),
(2, 'Ravi');

INSERT INTO Course_Faculty
VALUES
('C101', 1),
('C102', 2);

INSERT INTO Student_Course_3NF
VALUES
(101, 'C101'),
(102, 'C102');


/* DISPLAY TABLES */

SELECT * FROM Student_3NF;

SELECT * FROM Course_3NF;

SELECT * FROM Faculty;

SELECT * FROM Course_Faculty;

SELECT * FROM Student_Course_3NF;



/* =========================================================
   BCNF (BOYCE-CODD NORMAL FORM)
   ========================================================= */

/* BCNF TABLES */

CREATE TABLE Student_BCNF (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50),
    Department VARCHAR(50)
);

CREATE TABLE Course_BCNF (
    Course_ID VARCHAR(10) PRIMARY KEY,
    Course_Name VARCHAR(50)
);

CREATE TABLE Faculty_BCNF (
    Faculty_ID INT PRIMARY KEY,
    Faculty_Name VARCHAR(50)
);

CREATE TABLE Course_Faculty_BCNF (
    Course_ID VARCHAR(10),
    Faculty_ID INT,

    PRIMARY KEY (Course_ID, Faculty_ID),

    FOREIGN KEY (Course_ID)
    REFERENCES Course_BCNF(Course_ID),

    FOREIGN KEY (Faculty_ID)
    REFERENCES Faculty_BCNF(Faculty_ID)
);

CREATE TABLE Student_Course_BCNF (
    Student_ID INT,
    Course_ID VARCHAR(10),

    PRIMARY KEY(Student_ID, Course_ID),

    FOREIGN KEY(Student_ID)
    REFERENCES Student_BCNF(Student_ID),

    FOREIGN KEY(Course_ID)
    REFERENCES Course_BCNF(Course_ID)
);


/* INSERT VALUES */

INSERT INTO Student_BCNF
VALUES
(101, 'Arun', 'CSE'),
(102, 'Priya', 'ECE');

INSERT INTO Course_BCNF
VALUES
('C101', 'DBMS'),
('C102', 'Networks');

INSERT INTO Faculty_BCNF
VALUES
(1, 'Kumar'),
(2, 'Ravi');

INSERT INTO Course_Faculty_BCNF
VALUES
('C101', 1),
('C102', 2);

INSERT INTO Student_Course_BCNF
VALUES
(101, 'C101'),
(102, 'C102');


/* DISPLAY TABLES */

SELECT * FROM Student_BCNF;

SELECT * FROM Course_BCNF;

SELECT * FROM Faculty_BCNF;

SELECT * FROM Course_Faculty_BCNF;

SELECT * FROM Student_Course_BCNF;