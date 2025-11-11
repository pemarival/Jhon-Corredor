CREATE DATABASE Sportscentre;
USE Sportscentre;

CREATE TABLE Coach (
id_coach INT PRIMARY KEY,
name VARCHAR(50),
specialty VARCHAR(50),
);

CREATE TABLE Sportsdiscipline (
id_sportsdiscipline INT PRIMARY KEY,
name VARCHAR(15),
description TEXT,
level VARCHAR(15)
);

CREATE TABLE Groupclass(
id_groupclass INT PRIMARY KEY,
nameclass VARCHAR(15),
day VARCHAR(10),
hour TIME,
duration TIME
);

CREATE TABLE Booking (
id_booking INT PRIMARY KEY,
date DATE,
starttime TIME,
space VARCHAR(20),
id_coach INT,
FOREIGN KEY (id_coach) REFERENCES Coach (id_coach)
);

CREATE TABLE Sportsman (
id_sportsman INT PRIMARY KEY,
name VARCHAR(20),
lastname VARCHAR(10),
id_booking INT,
FOREIGN KEY (id_booking) REFERENCES Booking (id_booking)
);

CREATE TABLE booking_sportsdiscipline (
id_booking INT,
id_sportsdiscipline INT,
PRIMARY KEY (id_booking, id_sportsdiscipline),
FOREIGN KEY (id_booking) REFERENCES Booking(id_booking),
FOREIGN KEY (id_sportsdiscipline) REFERENCES Sportsdiscipline (id_sportsdiscipline)
);

CREATE TABLE booking_groupclass (
id_booking INT,
id_groupclass INT,
PRIMARY KEY (id_booking, id_groupclass),
FOREIGN KEY (id_booking) REFERENCES Booking(id_booking),
FOREIGN KEY (id_groupclass) REFERENCES Groupclass(id_groupclass)
);

INSERT INTO Coach VALUES
(1, 'Alice Johnson', 'Swimming'),
(2, 'Brian Smith', 'Tennis'),
(3, 'Carla Lopez', 'Yoga');

INSERT INTO Sportsdiscipline VALUES
(1, 'Swimming', 'Water-based sport for all ages', 'Beginner'),
(2, 'Tennis', 'Racket sport played in singles or doubles', 'Intermediate'),
(3, 'Yoga', 'Physical and mental wellness discipline', 'Advanced');

INSERT INTO Groupclass VALUES
(1, 'Morning Yoga', 'Monday', '08:00:00', '01:00:00'),
(2, 'Swim Basics', 'Wednesday', '10:00:00', '01:30:00'),
(3, 'Tennis Tactics', 'Friday', '17:00:00', '02:00:00');

INSERT INTO Booking VALUES
(1, '2025-07-10', '08:00:00', 'Pool A', 1),
(2, '2025-07-11', '10:00:00', 'Court 2', 2),
(3, '2025-07-12', '17:00:00', 'Studio 1', 3);

INSERT INTO Sportsman VALUES
(1, 'Daniel', 'Lee', 1),
(2, 'Emily', 'Wong', 2),
(3, 'George', 'Diaz', 3);

INSERT INTO booking_sportsdiscipline VALUES
(1, 1),  
(2, 2), 
(3, 3);  

INSERT INTO booking_groupclass VALUES
(1, 2),  
(2, 3), 
(3, 1); 

GO
CREATE PROCEDURE SimpleBookingList()
BEGIN
    SELECT 
        B.date, 
        C.name AS coach
    FROM Booking B
    JOIN Coach C ON B.id_coach = C.id_coach;
END
EXEC SimpleBookingList;

SELECT UPPER(name) 
FROM Coach;

SELECT LOWER(name) 
FROM Sportsdiscipline;

SELECT name, LENGTH(name) 
FROM Sportsman;

SELECT CONCAT(name, ' ', lastname) 
FROM Sportsman;

SELECT NOW() AS current_datetime;

SELECT id_booking, DATEDIFF(CURDATE(), date) 
FROM Booking;

SELECT nameclass, DAYNAME(STR_TO_DATE(day, '%W')) 
FROM Groupclass;

SELECT SUBSTRING(name, 1, 3) 
FROM Coach;

SELECT COUNT(*) 
FROM Booking;

SELECT AVG(TIME_TO_SEC(duration)) / 60 
FROM Groupclass;

SELECT B.id_booking, B.date, C.name AS coach_name
FROM Booking B
JOIN Coach C ON B.id_coach = C.id_coach;

SELECT * FROM Sportsdiscipline
WHERE name IN ('Swimming', 'Yoga');

SELECT * FROM Booking
WHERE date BETWEEN '2025-07-10' AND '2025-07-12';

SELECT * FROM Groupclass
WHERE nameclass LIKE '%Yoga%';

SELECT * FROM Groupclass
WHERE hour IS NULL;

SELECT name, lastname
FROM Sportsman
WHERE id_booking IN (
    SELECT id_booking
    FROM Booking
    WHERE id_coach = (
        SELECT id_coach FROM Coach WHERE name = 'Alice Johnson'
    )
);

SELECT name
FROM Sportsdiscipline
WHERE level = (
    SELECT MAX(level) FROM Sportsdiscipline
);

SELECT * FROM Booking
WHERE starttime >= (
    SELECT MIN(hour) FROM Groupclass
);

SELECT name
FROM Coach
WHERE id_coach IN (
    SELECT id_coach
    FROM Booking
    GROUP BY id_coach
    HAVING COUNT(*) > 1
);

SELECT * FROM Booking
WHERE date = (
    SELECT MIN(date) FROM Booking
);

ALTER TABLE Coach ADD email VARCHAR(50);
ALTER TABLE Sportsdiscipline DROP COLUMN level;
ALTER TABLE Sportsman ALTER COLUMN lastname VARCHAR(30);
ALTER TABLE Sportsman ADD phone CHAR(10);
ALTER TABLE Sportsdiscipline DROP COLUMN description;

DELETE FROM Coach WHERE name = 'Brian Smith';
DELETE FROM Booking WHERE id_booking = 2;
DELETE FROM Sportsman WHERE lastname = 'Diaz';
DELETE FROM Groupclass WHERE day = 'Friday';
DELETE FROM Sportsdiscipline WHERE name = 'Yoga';

TRUNCATE TABLE Coach;
TRUNCATE TABLE Sportsdiscipline;
TRUNCATE TABLE Groupclass;
TRUNCATE TABLE Booking;
TRUNCATE TABLE Sportsman;

DROP TABLE Coach;
DROP TABLE Sportsdiscipline;
DROP TABLE Groupclass;
DROP TABLE Booking;
DROP TABLE Sportsman;

