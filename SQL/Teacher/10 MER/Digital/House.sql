CREATE DATABASE House;
USE House;

CREATE TABLE Room (
id_room INT PRIMARY KEY,
name VARCHAR(50),
location VARCHAR(30)
);

CREATE TABLE Smarthdevice (
id_smarthdevice INT PRIMARY KEY,
namedevice VARCHAR(20),
type VARCHAR(40),
brand VARCHAR(35)
);

CREATE TABLE Spent (
id_spent INT PRIMARY KEY,
description TEXT,
amount DECIMAL(10, 2)
);

CREATE TABLE Housework (
id_housework INT PRIMARY KEY,
description TEXT,
frequency VARCHAR(20),
id_room INT,
FOREIGN KEY (id_room) REFERENCES Room (id_room)
);

CREATE TABLE Inhabitant (
id_inthabitant INT PRIMARY KEY,
age INT,
role VARCHAR(50),
id_housework INT,
FOREIGN KEY (id_housework) REFERENCES Housework (id_housework)
);

CREATE TABLE housework_smarthdevice (
id_housework INT,
id_smarthdevice INT,
PRIMARY KEY (id_housework, id_smarthdevice),
FOREIGN KEY (id_housework) REFERENCES Housework (id_housework),
FOREIGN KEY (id_smarthdevice) REFERENCES Smarthdevice (id_smarthdevice)
);

CREATE TABLE housework_spent (
id_housework INT,
id_spent INT,
PRIMARY KEY (id_housework, id_spent),
FOREIGN KEY (id_housework) REFERENCES Housework(id_housework),
FOREIGN KEY (id_spent) REFERENCES Spent (id_spent)
);

INSERT INTO Room VALUES
(1, 'Living Room', 'First Floor'),
(2, 'Kitchen', 'First Floor'),
(3, 'Bedroom', 'Second Floor');

INSERT INTO Smarthdevice VALUES
(1, 'Smart TV', 'Entertainment', 'Samsung'),
(2, 'Smart Bulb', 'Lighting', 'Philips'),
(3, 'Vacuum Robot', 'Cleaning', 'iRobot');

INSERT INTO Spent VALUES
(1, 'Dish soap and sponge', 12.50),
(2, 'Electricity bill', 100.00),
(3, 'Smart bulb replacement', 22.99);

INSERT INTO Housework VALUES
(1, 'Clean the floor', 'Weekly', 1),
(2, 'Wash dishes', 'Daily', 2),
(3, 'Organize clothes', 'Weekly', 3);

INSERT INTO Inhabitant VALUES
(1, 35, 'Dad', 1),
(2, 33, 'Mom', 2),
(3, 12, 'Son', 3);

INSERT INTO housework_smarthdevice VALUES
(1, 3), 
(2, 2),
(3, 1);

INSERT INTO housework_spent VALUES
(1, 1), -
(2, 2), 
(3, 3);

GO
CREATE PROCEDURE GetInhabitantsByMinAge(IN min_age INT)
BEGIN
    SELECT 
        id_inthabitant,
        role,
        age
    FROM Inhabitant
    WHERE age >= min_age;
END 
EXEC GetInhabitantsByMinAge;

SELECT COUNT(*)  
FROM Housework;

SELECT AVG(age) 
FROM Inhabitant;

SELECT SUM(amount) 
FROM Spent;

SELECT description, LENGTH(description)
FROM Housework;

SELECT UPPER(role) 
FROM Inhabitant;

SELECT LOWER(brand) 
FROM Smarthdevice;

SELECT description, ROUND(amount, 0)  
FROM Spent;

SELECT MAX(amount) 
FROM Spent;

SELECT MIN(age) 
FROM Inhabitant;

SELECT CONCAT(description, ' (', frequency, ')') 
FROM Housework;

SELECT H.description AS task, R.name AS room
FROM Housework H
JOIN Room R ON H.id_room = R.id_room;

SELECT * FROM Smarthdevice
WHERE brand IN ('iRobot', 'Philips');

SELECT * FROM Spent
WHERE amount BETWEEN 15 AND 100;

SELECT * FROM Inhabitant
WHERE id_housework IS NULL;

SELECT * FROM Housework
WHERE id_room IS NOT NULL;

SELECT description FROM Housework
WHERE id_room = (
    SELECT id_room FROM Room WHERE name = 'Kitchen'
);

SELECT age FROM Inhabitant
WHERE role = (
    SELECT role FROM Inhabitant WHERE role = 'Mom'
);

SELECT description FROM Spent
WHERE amount = (
    SELECT MAX(amount) FROM Spent
);

SELECT name FROM Room
WHERE id_room = (
    SELECT id_room FROM Housework WHERE description = 'Clean the floor'
);

SELECT brand FROM Smarthdevice
WHERE namedevice = (
    SELECT namedevice FROM Smarthdevice WHERE namedevice = 'Vacuum Robot'
);

ALTER TABLE Room ADD capacity VARCHAR(10);
ALTER TABLE Housework DROP COLUMN frequency;
ALTER TABLE Spent ALTER COLUMN amount DECIMAL(12, 2);
ALTER TABLE Inhabitant ADD email VARCHAR(100);
ALTER TABLE Smarthdevice DROP COLUMN brand;

DELETE FROM Inhabitant WHERE id_inthabitant = 3;
DELETE FROM Smarthdevice WHERE namedevice = 'Smart Bulb';
DELETE FROM Spent WHERE amount < 20;
DELETE FROM housework_smarthdevice WHERE id_housework = 2;
DELETE FROM Housework WHERE id_room IS NULL;

TRUNCATE TABLE Inhabitant;
TRUNCATE TABLE Housework;
TRUNCATE TABLE Spent;
TRUNCATE TABLE Smarthdevice;
TRUNCATE TABLE housework_smarthdevice;

DROP TABLE Inhabitant;
DROP TABLE Housework;
DROP TABLE Spent;
DROP TABLE Smarthdevice;
DROP TABLE housework_smarthdevice;