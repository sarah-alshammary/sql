

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    birth_date DATE,
    address VARCHAR(200)
);





CREATE TABLE Family_Info (
    family_id INT PRIMARY KEY,
    student_id INT UNIQUE,
    father_name VARCHAR(100),
    father_phone VARCHAR(20),
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);


CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    description VARCHAR(200),
    resource VARCHAR(100)
);

CREATE TABLE Classes (
    class_id INT PRIMARY KEY,
    class_code VARCHAR(20),
    room_number VARCHAR(10),
    schedule VARCHAR(50),
    course_id INT,
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

CREATE TABLE Assignments (
    assignment_id INT PRIMARY KEY,
    assignment_name VARCHAR(100),
    due_date DATE,
    status VARCHAR(10),
    student_id INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

CREATE TABLE Student_Courses (
    student_id INT,
    course_id INT,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);




INSERT INTO Students (student_id, student_name, birth_date, address)
VALUES(1, 'Sarah', '2002-05-02', 'Al-Ramtha'),(2, 'Yaqeen', '2002-05-02', 'Irbid');


INSERT INTO Family_Info (family_id, student_id, father_name, father_phone)
VALUES(1, 1, 'Nasser', '0772683737'),(2, 2, 'Majed', '0787879109');




INSERT INTO Courses (course_id, course_name, description, resource)
VALUES(101, 'Database', 'Basic SQL course', 'Book'),(102, 'Programming', 'Intro to Programming', 'Online');



INSERT INTO Classes (class_id, class_code, room_number, schedule, course_id)
VALUES(1, 'DB101', 'A1', 'Sun-Tue 10:00', 101),(2, 'PRG102', 'B2', 'Mon-Wed 12:00', 102);



INSERT INTO Assignments (assignment_id, assignment_name, due_date, status, student_id)
VALUES(1, 'SQL Homework', '2026-01-10', 'pass', 1),(2, 'Python Task', '2026-01-15', 'failed', 2);




INSERT INTO Student_Courses (student_id, course_id)
VALUES(1, 101),(1, 102),(2, 101);



SELECT * FROM Students;
SELECT * FROM Family_Info;
SELECT * FROM Courses;
SELECT * FROM Classes;
SELECT * FROM Assignments;
SELECT * FROM Student_Courses;



