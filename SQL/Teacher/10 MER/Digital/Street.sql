CREATE DATABASE Street;
USE Street;

CREATE TABLE Driver (
id_driver INT PRIMARY KEY,
name VARCHAR(50),
card CHAR(10),
license VARCHAR(10)
);

CREATE TABLE Trafficlight (
id_trafficlight INT PRIMARY KEY,
location VARCHAR(15),
state VARCHAR(15)
);

CREATE TABLE Event(
id_event INT PRIMARY KEY,
typeevent VARCHAR(15),
date DATE
);

CREATE TABLE Trafficcamera(
id_trafficcamera INT PRIMARY KEY,
location VARCHAR(20),
state VARCHAR(15),
id_driver INT,
FOREIGN KEY (id_driver) REFERENCES Driver (id_driver)
);

CREATE TABLE Vehicle (
id_vehicle INT PRIMARY KEY,
plate VARCHAR(6),
Type VARCHAR(10),
id_trafficcamera INT,
FOREIGN KEY (id_trafficcamera) REFERENCES Trafficcamera (id_trafficcamera)
);

CREATE TABLE trafficcamera_trafficlight (
id_trafficcamera INT,
id_trafficlight INT,
PRIMARY KEY (id_trafficcamera, id_trafficlight),
FOREIGN KEY (id_trafficcamera) REFERENCES Trafficcamera(id_trafficcamera),
FOREIGN KEY (id_trafficlight) REFERENCES Trafficlight (id_trafficlight)
);

CREATE TABLE trafficcamera_event (
id_trafficcamera INT,
id_event INT,
PRIMARY KEY (id_trafficcamera, id_event),
FOREIGN KEY (id_trafficcamera) REFERENCES Trafficcamera(id_trafficcamera),
FOREIGN KEY (id_event) REFERENCES Event(id_event)
);

INSERT INTO Driver VALUES
(1, 'John Smith', '1234567890', 'LIC123'),
(2, 'Alice Brown', '2345678901', 'LIC456'),
(3, 'David Lee', '3456789012', 'LIC789');

INSERT INTO Trafficlight VALUES
(1, 'Main St', 'Green'),
(2, '5th Ave', 'Red'),
(3, 'Elm Rd', 'Yellow');

INSERT INTO Event VALUES
(1, 'Accident', '2025-07-10'),
(2, 'Speeding', '2025-07-11'),
(3, 'Signal Jump', '2025-07-12');

INSERT INTO Trafficcamera VALUES
(1, 'Main St', 'Active', 1),
(2, '5th Ave', 'Inactive', 2),
(3, 'Elm Rd', 'Active', 3);

INSERT INTO Vehicle VALUES
(1, 'ABC123', 'Car', 1),
(2, 'XYZ456', 'Truck', 2),
(3, 'LMN789', 'Motorbike', 3);

INSERT INTO trafficcamera_trafficlight VALUES
(1, 1),
(2, 2),
(3, 3);

INSERT INTO trafficcamera_event VALUES
(1, 1),
(2, 2),
(3, 3);

GO
CREATE PROCEDURE CameraVehicles(IN cam_id INT)
BEGIN
    SELECT plate FROM Vehicle
    WHERE id_trafficcamera = cam_id;
END
EXEC CameraVehicles;

SELECT UPPER(name) 
FROM Driver;

SELECT typeevent, LENGTH(typeevent) 
FROM Event;

SELECT typeevent, YEAR(date) 
FROM Event;

SELECT CONCAT(name, ' - ', license) 
FROM Driver;

SELECT AVG(LENGTH(state)) 
FROM Trafficlight;

SELECT id_trafficcamera, 
       IF(state = 'Active', 'Working', 'Not Working')
FROM Trafficcamera;

SELECT typeevent, DAYNAME(date) 
FROM Event;

SELECT MAX(date) 
FROM Event;

SELECT LOWER(plate) 
FROM Vehicle;

SELECT plate, SUBSTRING(plate, 1, 3) 
FROM Vehicle;

SELECT * FROM Trafficcamera
WHERE state = 'Active';

SELECT * FROM Trafficlight
WHERE state = 'Red';

SELECT d.name, tc.location
FROM Driver d
JOIN Trafficcamera tc ON d.id_driver = tc.id_driver;

SELECT v.plate, tc.location
FROM Vehicle v
JOIN Trafficcamera tc ON v.id_trafficcamera = tc.id_trafficcamera;

SELECT * FROM Event
WHERE date > '2025-07-11';

SELECT name 
FROM Driver 
WHERE id_driver = (SELECT MAX(id_driver) FROM Driver);

SELECT plate 
FROM Vehicle 
WHERE id_trafficcamera IN (
    SELECT id_trafficcamera 
    FROM Trafficcamera 
    WHERE state = 'Active'
);

SELECT location 
FROM Trafficcamera 
WHERE id_trafficcamera IN (
    SELECT id_trafficcamera 
    FROM trafficcamera_event
);

SELECT * 
FROM Event 
WHERE date = (SELECT MAX(date) FROM Event);

SELECT * 
FROM Trafficlight 
WHERE state = (
    SELECT state 
    FROM Trafficlight 
    WHERE id_trafficlight = 1
);

ALTER TABLE Driver ADD email VARCHAR(50);
ALTER TABLE Driver DROP COLUMN card;
ALTER TABLE Trafficlight ALTER COLUMN location VARCHAR(30);
ALTER TABLE Vehicle ADD speed INT;
ALTER TABLE Trafficcamera DROP COLUMN state;

DELETE FROM Driver WHERE id_driver = 3;
DELETE FROM Trafficcamera WHERE location = '5th Ave';
DELETE FROM Vehicle WHERE Type = 'Truck';
DELETE FROM Event WHERE date < '2025-07-01';
DELETE FROM Trafficlight WHERE state = 'Yellow';

TRUNCATE TABLE Driver;
TRUNCATE TABLE Trafficlight;
TRUNCATE TABLE Event;
TRUNCATE TABLE Trafficcamera;
TRUNCATE TABLE Vehicle;

DROP TABLE Driver;
DROP TABLE Trafficlight;
DROP TABLE Event;
DROP TABLE Trafficcamera;
DROP DATABASE Street;
