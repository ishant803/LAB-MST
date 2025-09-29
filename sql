CREATE TABLE Students (
    s_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    department VARCHAR(50) NOT NULL
);

CREATE TABLE Marks (
    marks_id INT PRIMARY KEY,
    s_id INT,
    subject VARCHAR(50) NOT NULL,
    marks INT CHECK (marks BETWEEN 0 AND 100),
    FOREIGN KEY (s_id) REFERENCES Students(s_id)
);
INSERT INTO Students VALUES
(1,'Aarav','CSE'),
(2,'Meera','ECE'),
(3,'Rohan','CSE'),
(4,'Isha','ME'),
(5,'Kabir','ECE');

INSERT INTO Marks VALUES
(101,1,'Math',95),
(102,1,'Physics',78),
(103,2,'Math',88),
(104,2,'Electronics',92),
(105,3,'Math',81),
(106,3,'Physics',67),
(107,4,'Mechanics',72),
(108,5,'Electronics',85);

CREATE VIEW score_high AS
SELECT s.s_id, s.name, s.department, m.subject, m.marks
FROM Students s
JOIN Marks m ON s.s_id = m.s_id
WHERE m.marks > 80;

SELECT s.department AS dept,
       COUNT(sh.s_id) AS "score high-count",
       AVG(m.marks) AS "avg marks"
FROM Students s
JOIN Marks m ON s.s_id = m.s_id
LEFT JOIN score_high sh ON s.s_id = sh.s_id
GROUP BY s.department;
