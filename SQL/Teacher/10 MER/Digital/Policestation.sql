CREATE DATABASE Policestation;
USE Policestation;

CREATE TABLE Thief (
id_thief INT PRIMARY KEY,
name VARCHAR(50),
lastname VARCHAR(50),
document CHAR(10)
);

CREATE TABLE Case (
id_case INT PRIMARY KEY,
description TEXT,
openingdate DATE,
state VARCHAR(30)
);

CREATE TABLE Report (
id_report INT PRIMARY KEY,
date DATE,
type VARCHAR(15),
description TEXT
);

CREATE TABLE Whistleblower (
id_whistleblower INT PRIMARY KEY,
name VARCHAR(50),
lastname VARCHAR(40),
phone VARCHAR(15),
id_thief INT,
FOREIGN KEY (id_thief) REFERENCES Thief (id_thief)
);

CREATE TABLE Police (
id_police INT PRIMARY KEY,
name VARCHAR(20),
range VARCHAR(10),
phone VARCHAR(15),
id_whistleblower INT,
FOREIGN KEY (id_whistleblower) REFERENCES Whistleblower (id_whistleblower)
);

CREATE TABLE whistleblower_case (
id_whistleblower INT,
id_case INT,
PRIMARY KEY (id_whistleblower, id_case),
FOREIGN KEY (id_whistleblower) REFERENCES Whistleblower (id_whistleblower),
FOREIGN KEY (id_case) REFERENCES Case (id_case)
);

CREATE TABLE whistleblower_report (
id_whistleblower INT,
id_report INT,
PRIMARY KEY (id_whistleblower, id_report),
FOREIGN KEY (id_whistleblower) REFERENCES Whistleblower(id_whistleblower),
FOREIGN KEY (id_report) REFERENCES Report(id_report)
);

INSERT INTO Thief VALUES 
(1, 'Carlos', 'Gomez', '1234567890'),
(2, 'Lucia', 'Martinez', '0987654321'),
(3, 'Andres', 'Lopez', '1122334455');

INSERT INTO Case VALUES 
(1, 'Robbery at local store', '2024-05-01', 'Open'),
(2, 'Car theft reported', '2024-06-15', 'Closed'),
(3, 'Break-in at residence', '2024-07-01', 'Under Investigation');

INSERT INTO Report VALUES 
(1, '2024-07-10', 'Anonymous', 'Suspicious activity in the neighborhood'),
(2, '2024-07-11', 'Official', 'Attempted robbery witnessed by citizen'),
(3, '2024-07-12', 'Anonymous', 'Strange car parked every night');

INSERT INTO Whistleblower VALUES 
(1, 'Maria', 'Fernandez', '3115551111', 1),
(2, 'Jorge', 'Ramirez', '3009992233', 2),
(3, 'Ana', 'Torres', '3207778899', 3);

INSERT INTO Police VALUES 
(1, 'Luis', 'Sergeant', '3110000000', 1),
(2, 'Diana', 'Lieutenant', '3101112233', 2),
(3, 'Pedro', 'Captain', '3123334444', 3);

INSERT INTO whistleblower_case VALUES 
(1, 1),
(2, 2),
(3, 3);

INSERT INTO whistleblower_report VALUES 
(1, 1),
(2, 2),
(3, 3);

GO
CREATE PROCEDURE GetOpenCases()
BEGIN
    SELECT 
        id_case,
        description,
        openingdate
    FROM 
        Case
    WHERE 
        state = 'Open';
END
EXEC GetOpenCases;

SELECT CONCAT(name, ' ', lastname) 
FROM Whistleblower;

SELECT UPPER(name) 
FROM Police;

SELECT LOWER(range) 
FROM Police;

SELECT name, LENGTH(phone) 
FROM Whistleblower;

SELECT id_case, YEAR(openingdate) 
FROM Case;

SELECT NOW() AS CurrentDateTime;

SELECT id_case, DATEDIFF(CURDATE(), openingdate) 
FROM Case;

SELECT LEFT(type, 5) 
FROM Report;

SELECT REPLACE(type, 'Anonymous', 'Anon') 
FROM Report;

SELECT state, COUNT(*) 
FROM Case 
GROUP BY state;

SELECT 
    w.name AS Whistleblower,
    t.name AS Thief
FROM Whistleblower w
JOIN Thief t ON w.id_thief = t.id_thief;

SELECT * FROM Report
WHERE type IN ('Anonymous', 'Official');

SELECT * FROM Police
WHERE name LIKE 'D%';

SELECT 
    w.name AS Whistleblower,
    c.description AS CaseDescription
FROM whistleblower_case wc
JOIN Whistleblower w ON wc.id_whistleblower = w.id_whistleblower
JOIN Case c ON wc.id_case = c.id_case;

SELECT * FROM Report
WHERE description LIKE '%robbery%';

SELECT name, lastname
FROM Thief
WHERE id_thief = (SELECT MIN(id_thief) FROM Thief);

SELECT * 
FROM Case
WHERE state = (
    SELECT state FROM Case ORDER BY id_case LIMIT 1
);

SELECT * 
FROM Report
WHERE date = (
    SELECT MAX(date) FROM Report
);

SELECT * 
FROM Police
WHERE id_whistleblower IN (
    SELECT id_whistleblower FROM Whistleblower WHERE id_thief = 2
);

SELECT * 
FROM Whistleblower
WHERE id_whistleblower IN (
    SELECT id_whistleblower 
    FROM whistleblower_case wc
    JOIN Case c ON wc.id_case = c.id_case
    WHERE c.state = 'Open'
);

ALTER TABLE Whistleblower ADD email VARCHAR(50);
ALTER TABLE Police DROP COLUMN range;
ALTER TABLE Thief ALTER COLUMN phone VARCHAR(20);
ALTER TABLE Thief ADD nationality VARCHAR(30);
ALTER TABLE Supplier DROP COLUMN address;

DELETE FROM Thief WHERE id_thief = 3;
DELETE FROM Case WHERE state = 'Closed';
DELETE FROM Whistleblower WHERE phone = '3115551111';
DELETE FROM Report WHERE type = 'Anonymous';
DELETE FROM Police WHERE phone LIKE '310%';

TRUNCATE TABLE Thief;
TRUNCATE TABLE Case;
TRUNCATE TABLE Report;
TRUNCATE TABLE Whistleblower;
TRUNCATE TABLE Police;

DROP TABLE Thief;
DROP TABLE Case;
DROP TABLE Report;
DROP TABLE whistleblower_case;
DROP DATABASE Policestation;








