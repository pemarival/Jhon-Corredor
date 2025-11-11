CREATE DATABASE Theatre;
USE Theatre;

CREATE TABLE Actor (
id_actor INT PRIMARY KEY,
name VARCHAR(50),
phone VARCHAR(10),
specialty VARCHAR(10)
);

CREATE TABLE Function (
id_function INT PRIMARY KEY,
date DATE,
hour TIME,
hall VARCHAR(10)
);

CREATE TABLE Ticket(
id_ticket INT PRIMARY KEY,
date DATE,
price DECIMAL(10, 2),
seat VARCHAR(10)
);

CREATE TABLE Viewer(
id_viewer INT PRIMARY KEY,
name VARCHAR(20),
phone VARCHAR(15),
id_actor INT,
FOREIGN KEY (id_actor) REFERENCES Actor (id_actor)
);

CREATE TABLE Play (
id_play INT PRIMARY KEY,
title VARCHAR(10),
gender VARCHAR(20),
id_viewer INT,
FOREIGN KEY (id_viewer) REFERENCES Viewer (id_viewer)
);

CREATE TABLE viewer_function (
id_viewer INT,
id_function INT,
PRIMARY KEY (id_viewer, id_function),
FOREIGN KEY (id_viewer) REFERENCES Viewer(id_viewer),
FOREIGN KEY (id_function) REFERENCES Function (id_function)
);

CREATE TABLE viewer_ticket(
id_viewer INT,
id_ticket INT,
PRIMARY KEY (id_viewer, id_ticket),
FOREIGN KEY (id_viewer) REFERENCES Viewer(id_viewer),
FOREIGN KEY (id_ticket) REFERENCES ticket(id_ticket)
);

INSERT INTO Actor VALUES
(1, 'Emma Watson', '3014567890', 'Drama'),
(2, 'Tom Hanks', '3021234567', 'Comedy'),
(3, 'Natalie Portman', '3039876543', 'Action');

INSERT INTO Function VALUES
(1, '2025-07-20', '18:00:00', 'Hall A'),
(2, '2025-07-21', '20:00:00', 'Hall B'),
(3, '2025-07-22', '19:30:00', 'Hall C');

INSERT INTO Ticket VALUES
(1, '2025-07-20', 45.00, 'A12'),
(2, '2025-07-21', 50.00, 'B10'),
(3, '2025-07-22', 40.00, 'C15');

INSERT INTO Viewer VALUES
(1, 'Alice', '3112233445', 1),
(2, 'Bob', '3123344556', 2),
(3, 'Charlie', '3134455667', 3);

INSERT INTO Play VALUES
(1, 'Hamlet', 'Tragedy', 1),
(2, 'Forrest', 'Drama', 2),
(3, 'Thor', 'Fantasy', 3);

INSERT INTO viewer_function VALUES
(1, 1),
(2, 2),
(3, 3);

INSERT INTO viewer_ticket VALUES
(1, 1),
(2, 2),
(3, 3);

GO
CREATE PROCEDURE InsertViewerSimple()
BEGIN
    INSERT INTO Viewer VALUES (4, 'Lucas', '3167788990', 2);
END
EXEC InsertViewerSimple;

SELECT UPPER(name) 
FROM Actor;

SELECT LOWER(title) 
FROM Play;

SELECT name, LENGTH(name)
FROM Viewer;

SELECT CONCAT(name, ' - ', phone)
FROM Actor;

SELECT id_ticket, YEAR(date)
FROM Ticket;

SELECT id_function, MONTH(date) 
FROM Function;

SELECT id_function, DAY(date) 
FROM Function;

SELECT NOW() AS current_datetime;

SELECT AVG(price) 
FROM Ticket;

SELECT COUNT(*)
FROM Viewer;

SELECT V.name AS viewer, A.name AS favorite_actor
FROM Viewer V
JOIN Actor A ON V.id_actor = A.id_actor;

SELECT V.name AS viewer, F.date, F.hour, F.hall
FROM Viewer V
JOIN viewer_function VF ON V.id_viewer = VF.id_viewer
JOIN Function F ON VF.id_function = F.id_function;

SELECT * FROM Ticket 
WHERE id_ticket IN (1, 3);

SELECT * FROM Actor 
ORDER BY name;

SELECT * FROM Function 
ORDER BY date DESC;

SELECT name 
FROM Viewer 
WHERE id_actor IN (
    SELECT id_actor 
    FROM Actor 
    WHERE specialty = 'Drama'
);

SELECT * 
FROM Function 
WHERE date = (
    SELECT date 
    FROM Ticket 
    ORDER BY price DESC 
    LIMIT 1
);

SELECT name 
FROM Viewer 
WHERE id_viewer = (
    SELECT id_viewer 
    FROM viewer_ticket 
    WHERE id_ticket = (
        SELECT id_ticket 
        FROM Ticket 
        ORDER BY price ASC 
        LIMIT 1
    )
);

SELECT title 
FROM Play 
WHERE id_viewer IN (
    SELECT id_viewer 
    FROM Viewer 
    WHERE phone LIKE '311%'
);

SELECT name 
FROM Actor 
WHERE id_actor IN (
    SELECT DISTINCT id_actor 
    FROM Viewer
);

ALTER TABLE Viewer ADD email VARCHAR(50);
ALTER TABLE Function DROP COLUMN hall;
ALTER TABLE Play ALTER COLUMN title VARCHAR(30);
ALTER TABLE Actor ADD age INT;
ALTER TABLE Ticket DROP COLUMN seat;

DELETE FROM Viewer WHERE id_viewer = 1;
DELETE FROM Ticket WHERE price < 45;
DELETE FROM Function WHERE date < '2025-07-20';
DELETE FROM Play WHERE gender = 'Tragedy';
DELETE FROM Actor WHERE specialty = 'Action';

TRUNCATE TABLE Viewer;
TRUNCATE TABLE Actor;
TRUNCATE TABLE Ticket;
TRUNCATE TABLE Function;
TRUNCATE TABLE Play;

DROP TABLE Viewer;
DROP TABLE Actor;
DROP TABLE Ticket;
DROP TABLE Function;
DROP TABLE Play;
