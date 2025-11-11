CREATE DATABASE Gym;
USE Gym;

CREATE TABLE Coach (
id_coach INT PRIMARY KEY,
name VARCHAR(50),
lastname VARCHAR(30),
specialty VARCHAR(50),
);

CREATE TABLE Plan (
id_plan INT PRIMARY KEY,
nameplan VARCHAR(20),
price DECIMAL(10, 2),
duration TIME
);

CREATE TABLE Pay (
id_pay INT PRIMARY KEY,
datepay DATE,
amount DECIMAL(10, 2),
payment VARCHAR(15)
);

CREATE TABLE Class (
id_class INT PRIMARY KEY,
nameclass VARCHAR (35),
shedule TIME,
place VARCHAR(30),
id_coach INT,
FOREIGN KEY (id_coach) REFERENCES Coach (id_coach)
);

CREATE TABLE Customer (
id_customer INT PRIMARY KEY,
name VARCHAR(100),
lastname VARCHAR(200),
card CHAR(10),
id_class INT
FOREIGN KEY (id_class) REFERENCES Class (id_class)
);

CREATE TABLE class_plan (
id_class INT,
id_plan INT,
PRIMARY KEY (id_class, id_plan),
FOREIGN KEY (id_class) REFERENCES Class (id_class),
FOREIGN KEY (id_plan) REFERENCES Plan (id_plan)
);

CREATE TABLE class_pay (
id_class INT,
id_pay INT,
PRIMARY KEY (id_class, id_pay),
FOREIGN KEY (id_class) REFERENCES Class(id_class),
FOREIGN KEY (id_pay) REFERENCES Pay (id_pay)
);

INSERT INTO Coach VALUES
(1, 'James', 'Smith', 'Cardio'),
(2, 'Emily', 'Johnson', 'Weights'),
(3, 'Michael', 'Brown', 'Yoga');

INSERT INTO Plan VALUES
(1, 'Basic', 100.00, '01:00:00'),
(2, 'Premium', 200.00, '01:30:00'),
(3, 'Elite', 300.00, '02:00:00');

INSERT INTO Payment VALUES
(1, '2025-07-01', 100.00, 'Cash'),
(2, '2025-07-02', 200.00, 'Card'),
(3, '2025-07-03', 300.00, 'Transfer');

INSERT INTO Class VALUES
(1, 'Cardio Class', '08:00:00', 'Room A', 1),
(2, 'Weight Training', '10:00:00', 'Room B', 2),
(3, 'Yoga Class', '12:00:00', 'Room C', 3);

INSERT INTO Customer VALUES
(1, 'John', 'Williams', '1234567890', 1),
(2, 'Olivia', 'Davis', '0987654321', 2),
(3, 'David', 'Wilson', '1122334455', 3);

INSERT INTO class_plan VALUES
(1, 1),
(2, 2),
(3, 3);

INSERT INTO class_payment VALUES
(1, 1),
(2, 2),
(3, 3);

GO
CREATE PROCEDURE register_customer_simple (
    IN p_first_name VARCHAR(100),
    IN p_last_name VARCHAR(200),
    IN p_card_number CHAR(10),
    IN p_class_id INT
)
BEGIN
    INSERT INTO Customer (first_name, last_name, card_number, class_id)
    VALUES (p_first_name, p_last_name, p_card_number, p_class_id);
END
EXEC register_customer_simple;

SELECT CONCAT(first_name, ' ', last_name) 
FROM Coach;

SELECT COUNT(*)
FROM Customer;

SELECT payment_id, DATE_FORMAT(payment_date, '%M %d, %Y')
FROM Payment
ORDER BY payment_date DESC;

SELECT coach_id, first_name, last_name, CHAR_LENGTH(first_name)
FROM Coach
ORDER BY name_length DESC
LIMIT 1;

SELECT plan_name, price, ROUND(price * 1.19, 2) 
FROM Plan;

SELECT UPPER(first_name) AS upper_first_name, UPPER(last_name) 
FROM Customer;

SELECT class_name, LENGTH(class_name) 
FROM Class;

SELECT SUM(amount)
FROM Payment;

SELECT method, LEFT(method, 5) 
FROM Payment;

SELECT class_id,
  COUNT(*)
FROM Customer
GROUP BY class_id
HAVING COUNT(*) > 1;

SELECT first_name, last_name, class_id
FROM Customer
WHERE class_id IN (1, 3);

SELECT plan_name, price
FROM Plan
WHERE price BETWEEN 150 AND 300;

SELECT coach_id, first_name, last_name
FROM Coach
WHERE first_name LIKE 'M%';

SELECT class_name, coach_id
FROM Class
WHERE coach_id IS NOT NULL;

SELECT 
  cu.first_name AS customer_name,
  cu.last_name AS customer_lastname,
  cl.class_name
FROM Customer cu
JOIN Class cl ON cu.class_id = cl.class_id;

SELECT plan_name
FROM Plan
WHERE price = (
    SELECT MIN(price) FROM Plan
);

SELECT first_name, last_name
FROM Coach
WHERE coach_id = (
    SELECT MAX(coach_id) FROM Coach
);

SELECT first_name, last_name
FROM Customer
WHERE class_id = (
    SELECT class_id FROM Customer WHERE customer_id = 1
);

SELECT class_name
FROM Class
WHERE schedule = (
    SELECT MIN(schedule) FROM Class
);

SELECT method
FROM Payment
WHERE amount > (
    SELECT AVG(amount) FROM Payment
);

ALTER TABLE Customer ADD email VARCHAR(100);
ALTER TABLE Customer DROP COLUMN card_number;
ALTER TABLE Plan ALTER COLUMN plan_name VARCHAR(50);
ALTER TABLE Coach ADD phone_number CHAR(10);
ALTER TABLE Payment ALTER COLUMN amount DECIMAL(10, 3);

DELETE FROM Customer WHERE customer_id = 1;
DELETE FROM Payment WHERE payment_date = '2025-07-01';
DELETE FROM Class WHERE location = 'Room C';
DELETE FROM Plan WHERE price < 150;
DELETE FROM Customer WHERE class_id IS NULL;

TRUNCATE TABLE Customer;
TRUNCATE TABLE Payment;
TRUNCATE TABLE Class;
TRUNCATE TABLE Coach;
TRUNCATE TABLE class_plan;

DROP TABLE Customer;
DROP TABLE class_plan;
DROP DATABASE Gym;
DROP TABLE Payment;
DROP TABLE Plan;





