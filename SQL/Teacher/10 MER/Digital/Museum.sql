CREATE DATABASE Museum;
USE Museum;

CREATE TABLE Exposure (
id_exposure INT PRIMARY KEY,
nameexposure VARCHAR(50),
stardate DATE, 
enddate DATE
);

CREATE TABLE Guide (
id_guide INT PRIMARY KEY,
name VARCHAR(20),
specialty VARCHAR(40)
);

CREATE TABLE Entrance (
id_entrance INT PRIMARY KEY,
visitdate DATE,
price DECIMAL(10, 2)
);

CREATE TABLE Visitor (
id_visitor INT PRIMARY KEY,
name VARCHAR(20),
id_exposure INT,
FOREIGN KEY (id_exposure) REFERENCES Exposure (id_exposure)
);

CREATE TABLE Workofart (
id_workofart INT PRIMARY KEY,
title VARCHAR(20),
creator VARCHAR(20),
id_visitor INT,
FOREIGN KEY (id_visitor) REFERENCES Visitor (id_visitor)
);

CREATE TABLE visitor_guide (
id_visitor INT,
id_guide INT,
PRIMARY KEY (id_visitor, id_guide),
FOREIGN KEY (id_visitor) REFERENCES Visitor (id_visitor),
FOREIGN KEY (id_guide) REFERENCES Guide (id_guide)
);

CREATE TABLE visitor_entrance (
id_visitor INT,
id_entrance INT,
PRIMARY KEY (id_visitor, id_entrance),
FOREIGN KEY (id_visitor) REFERENCES Visitor(id_visitor),
FOREIGN KEY (id_entrance) REFERENCES Entrance(id_entrance)
);

INSERT INTO Exposure VALUES
(1, 'Ancient Egypt', '2025-01-15', '2025-03-15'),
(2, 'Renaissance Art', '2025-04-01', '2025-06-30'),
(3, 'Modern Sculpture', '2025-07-01', '2025-09-30');

INSERT INTO Guide VALUES
(1, 'Alice', 'Ancient History'),
(2, 'Bob', 'Renaissance Painting'),
(3, 'Clara', 'Modern Art');

INSERT INTO Entrance VALUES
(1, '2025-07-10', 15.00),
(2, '2025-07-11', 20.00),
(3, '2025-07-12', 18.00);

INSERT INTO Visitor VALUES
(1, 'Daniel', 1),
(2, 'Elena', 2),
(3, 'Frank', 3);

INSERT INTO Workofart VALUES
(1, 'Pharaoh Mask', 'Unknown', 1),
(2, 'Mona Lisa Copy', 'Leonardo', 2),
(3, 'Metal Twist', 'Moderno', 3);

INSERT INTO visitor_guide VALUES
(1, 1),
(2, 2),
(3, 3);

INSERT INTO visitor_entrance VALUES
(1, 1),
(2, 2),
(3, 3);

GO
CREATE PROCEDURE AddVisitorSimple (
    IN v_id INT,
    IN v_name VARCHAR(20),
    IN v_exposure_id INT
)
BEGIN
    INSERT INTO Visitor (id_visitor, name, id_exposure)
    VALUES (v_id, v_name, v_exposure_id);
END 
EXEC AddVisitorSimple;

SELECT COUNT(*)  
FROM Visitor;

SELECT UPPER(name) 
FROM Visitor;

SELECT nameexposure, DATEDIFF(enddate, stardate)
FROM Exposure;

SELECT AVG(price) 
FROM Entrance;

SELECT name, LENGTH(name)
FROM Guide;

SELECT nameexposure, DATEDIFF(enddate, CURDATE())
FROM Exposure;

SELECT MAX(price), MIN(price) 
FROM Entrance;

SELECT title, LOWER(creator) 
FROM Workofart;

SELECT nameexposure, YEAR(stardate) 
FROM Exposure;

SELECT name, LEFT(name, 3) 
FROM Visitor;

SELECT * FROM Visitor
WHERE id_exposure = 1;

SELECT v.name AS visitor_name, e.nameexposure
FROM Visitor v
JOIN Exposure e ON v.id_exposure = e.id_exposure;

SELECT * FROM Entrance
WHERE price > 15;

SELECT v.name AS visitor, w.title AS artwork
FROM Visitor v
JOIN Workofart w ON v.id_visitor = w.id_visitor;

SELECT * FROM Workofart
WHERE creator = 'Leonardo';

SELECT name
FROM Visitor
WHERE id_visitor = (
    SELECT MIN(id_visitor) FROM Visitor
);

SELECT price
FROM Entrance
WHERE price = (
    SELECT MAX(price) FROM Entrance
);

SELECT nameexposure
FROM Exposure
WHERE stardate = (
    SELECT MIN(stardate) FROM Exposure
);

SELECT name
FROM Visitor
WHERE id_exposure = (
    SELECT id_exposure FROM Exposure
    WHERE nameexposure = 'Ancient Egypt'
);

SELECT name
FROM Visitor
WHERE id_visitor = (
    SELECT id_visitor
    FROM visitor_entrance
    WHERE id_entrance = (
        SELECT id_entrance
        FROM Entrance
        ORDER BY price DESC
        LIMIT 1
    )
);

ALTER TABLE Visitor ADD email VARCHAR(50);
ALTER TABLE Guide DROP COLUMN specialty;
ALTER TABLE Entrance ALTER TABLE price DECIMAL(12, 2);
ALTER TABLE Exposure ADD country VARCHAR(30);
ALTER TABLE Workofart ALTER TABLE title VARCHAR(50);

DELETE FROM Visitor WHERE id_visitor = 1;
DELETE FROM Entrance WHERE price < 16;
DELETE FROM Workofart WHERE creator = 'Leonardo';
DELETE FROM Guide WHERE name = 'Alice';
DELETE FROM Visitor WHERE id_exposure = 3;

TRUNCATE TABLE Visitor;
TRUNCATE TABLE Entrance;
TRUNCATE TABLE Workofart;
TRUNCATE TABLE visitor_guide;
TRUNCATE TABLE visitor_entrance;

DROP TABLE Visitor;
DROP TABLE Entrance;
DROP TABLE Workofart;
DROP TABLE visitor_guide;
DROP TABLE Guide;