CREATE DATABASE Church;
USE Church;

CREATE TABLE Priest (
id_priest INT PRIMARY KEY,
name VARCHAR(50),
lastname VARCHAR(30),
post VARCHAR(50),
);

CREATE TABLE Religiousevent (
id_religiousevent INT PRIMARY KEY,
date DATE,
hour TIME,
place VARCHAR(20)
);

CREATE TABLE Donation (
id_donation INT PRIMARY KEY,
date DATE,
amount DECIMAL(10, 2),
payment VARCHAR(15),
);

CREATE TABLE Service (
id_service INT PRIMARY KEY,
type VARCHAR (35),
date DATE,
id_priest INT,
FOREIGN KEY (id_priest) REFERENCES Priest (id_priest)
);

CREATE TABLE Parishioner (
id_parishioner INT PRIMARY KEY,
name VARCHAR(100),
lastname VARCHAR(200),
id_service INT
FOREIGN KEY (id_service) REFERENCES Service (id_service)
);

CREATE TABLE service_religiousevent (
id_service INT,
id_religiousevent INT,
PRIMARY KEY (id_service, id_religiousevent),
FOREIGN KEY (id_service) REFERENCES Service (id_service),
FOREIGN KEY (id_religiousevent) REFERENCES Religiousevent (id_religiousevent)
);

CREATE TABLE service_donation (
id_service INT,
id_donation INT,
PRIMARY KEY (id_service, id_donation),
FOREIGN KEY (id_service) REFERENCES Service(id_service),
FOREIGN KEY (id_donation) REFERENCES Donation (id_donation)
);

INSERT INTO Priest VALUES
(1, 'John', 'Smith', 'Pastor'),
(2, 'Michael', 'Brown', 'Bishop'),
(3, 'Thomas', 'Clark', 'Deacon');

INSERT INTO Religiousevent VALUES
(1, '2025-07-01', '10:00:00', 'Main Hall'),
(2, '2025-07-15', '18:30:00', 'Garden'),
(3, '2025-07-20', '09:00:00', 'Chapel');

INSERT INTO Donation VALUES
(1, '2025-07-05', 150.00, 'Cash'),
(2, '2025-07-10', 75.50, 'Card'),
(3, '2025-07-12', 200.00, 'Transfer');

INSERT INTO Service VALUES
(1, 'Sunday Mass', '2025-07-06', 1),
(2, 'Baptism', '2025-07-10', 2),
(3, 'Wedding Ceremony', '2025-07-12', 3);

INSERT INTO Parishioner VALUES
(1, 'Alice', 'Johnson', 1),
(2, 'Mark', 'Lee', 2),
(3, 'Sophie', 'Taylor', 3);

INSERT INTO service_religiousevent VALUES
(1, 1),
(2, 2),
(3, 3);

INSERT INTO service_donation VALUES
(1, 1),
(2, 2),
(3, 3);

GO
CREATE PROCEDURE ShowServicesByPriest(IN p_id_priest INT)
BEGIN
    SELECT id_service, type, date
    FROM Service
    WHERE id_priest = p_id_priest;
END 
EXEC ShowServicesByPriest;

SELECT COUNT(*)
FROM Priest;

SELECT SUM(amount) 
FROM Donation;

SELECT AVG(amount) 
FROM Donation;

SELECT MAX(amount)
FROM Donation;

SELECT MIN(amount)
FROM Donation;

SELECT UPPER(name) 
FROM Priest;

SELECT LOWER(lastname)
FROM Parishioner;

SELECT place, LENGTH(place) 
FROM Religiousevent;

SELECT NOW() AS current_datetime;

SELECT CONCAT(name, ' ', lastname)
FROM Parishioner;

SELECT * FROM Priest
WHERE post = 'Pastor';

SELECT * FROM Parishioner
WHERE id_service = 1;

SELECT type, date 
FROM Service
WHERE date > '2025-07-05'
ORDER BY date ASC;

SELECT amount, payment 
FROM Donation
WHERE amount > 100
ORDER BY amount DESC;

SELECT date, place FROM Religiousevent
WHERE place = 'Main Hall';

SELECT name FROM Priest
WHERE id_priest = (SELECT MIN(id_priest) FROM Priest);

SELECT * FROM Service
WHERE date = (SELECT date FROM Service 
ORDER BY id_service ASC LIMIT 1);

SELECT * FROM Donation
WHERE amount = (SELECT MAX(amount) FROM Donation);

SELECT * FROM Religiousevent
WHERE place = (SELECT place FROM Religiousevent 
ORDER BY id_religiousevent ASC LIMIT 1);

SELECT * FROM Parishioner
WHERE id_service = (SELECT id_service FROM Parishioner WHERE id_parishioner = 1);

ALTER TABLE Parishioner ADD email VARCHAR(100);
ALTER TABLE Religiousevent DROP COLUMN hour;
ALTER TABLE Priest ALTER COLUMN lastname VARCHAR(50);
ALTER TABLE Donation ADD note TEXT;
ALTER TABLE Donation DROP COLUMN payment;

DELETE FROM Priest WHERE id_priest = 3;
DELETE FROM Donation WHERE amount < 50;
DELETE FROM Parishioner WHERE name = 'Mark';
DELETE FROM Religiousevent WHERE place = 'Garden';
DELETE FROM Service WHERE type = 'Baptism';

TRUNCATE TABLE Parishioner;
TRUNCATE TABLE Donation;
TRUNCATE TABLE Service;
TRUNCATE TABLE Religiousevent;
TRUNCATE TABLE service_donation;

DROP TABLE service_donation;
DROP TABLE service_religiousevent;
DROP TABLE Parishioner;
DROP TABLE Religiousevent;
DROP TABLE Donation;
