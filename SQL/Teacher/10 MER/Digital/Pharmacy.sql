CREATE DATABASE Pharmacy;
USE Pharmacy;

CREATE TABLE Customer (
id_customer INT PRIMARY KEY,
name VARCHAR(50),
lastname VARCHAR(50),
card CHAR(10)
);

CREATE TABLE Employee (
id_employee INT PRIMARY KEY,
name VARCHAR(20),
post VARCHAR(40),
email VARCHAR(20)
);

CREATE TABLE Supplier (
id_supplier INT PRIMARY KEY,
namecompany VARCHAR(15),
phone VARCHAR(15),
addres VARCHAR(20)
);

CREATE TABLE Sale (
id_sale INT PRIMARY KEY,
date DATE,
total DECIMAL(10, 2),
payment VARCHAR(15),
id_customer INT,
FOREIGN KEY (id_customer) REFERENCES Customer (id_customer)
);

CREATE TABLE Product (
id_product INT PRIMARY KEY,
name VARCHAR(20),
descripcion TEXT,
price DECIMAL(10, 2),
id_sale INT,
FOREIGN KEY (id_sale) REFERENCES Sale (id_sale)
);

CREATE TABLE sale_employee (
id_sale INT,
id_employee INT,
PRIMARY KEY (id_sale, id_employee),
FOREIGN KEY (id_sale) REFERENCES Sale (id_sale),
FOREIGN KEY (id_employee) REFERENCES Employee (id_employee)
);

CREATE TABLE sale_supplier (
id_sale INT,
id_supplier INT,
PRIMARY KEY (id_sale, id_supplier),
FOREIGN KEY (id_sale) REFERENCES Sale(id_sale),
FOREIGN KEY (id_supplier) REFERENCES Supplier(id_supplier)
);

INSERT INTO Customer VALUES
(1, 'Laura', 'Gomez', 'CARD123456'),
(2, 'Carlos', 'Martinez', 'CARD654321'),
(3, 'Sofia', 'Lopez', 'CARD789012');

INSERT INTO Employee VALUES
(1, 'Ana', 'Pharmacist', 'ana@email.com'),
(2, 'Luis', 'Cashier', 'luis@email.com'),
(3, 'Maria', 'Manager', 'maria@email.com');

INSERT INTO Supplier VALUES
(1, 'MediCorp', '3001234567', 'Street 45 #23'),
(2, 'HealthPlus', '3017654321', 'Avenue 10 #34'),
(3, 'BioFarm', '3029876543', 'Road 66 #11');

INSERT INTO Sale VALUES
(1, '2025-07-01', 25000.00, 'Credit', 1),
(2, '2025-07-02', 18500.00, 'Cash', 2),
(3, '2025-07-03', 32000.00, 'Debit', 3);

INSERT INTO Product VALUES
(1, 'Paracetamol', 'Pain reliever', 5000.00, 1),
(2, 'Ibuprofen', 'Anti-inflammatory', 7500.00, 2),
(3, 'Vitamin C', 'Immune booster', 6000.00, 3);

INSERT INTO sale_employee VALUES
(1, 1),
(2, 2),
(3, 3);

INSERT INTO sale_supplier VALUES
(1, 1),
(2, 2),
(3, 3);

GO
CREATE PROCEDURE GetProductsBySale(IN sale_id INT)
BEGIN
    SELECT 
        p.id_product,
        p.name,
        p.descripcion,
        p.price
    FROM 
        Product p
    WHERE 
        p.id_sale = sale_id;
END
EXEC GetProductsBySale;

SELECT COUNT(*) 
FROM Sale;

SELECT SUM(total) 
FROM Sale;

SELECT AVG(price)
FROM Product;

SELECT MAX(price), MIN(price) 
FROM Product;

SELECT CONCAT(name, ' ', lastname) 
FROM Customer;

SELECT payment, COUNT(*) 
FROM Sale
GROUP BY payment;

SELECT UPPER(name) 
FROM Product;

SELECT LEFT(name, 3) 
FROM Product;

SELECT id_sale, YEAR(date), MONTH(date) 
FROM Sale;

SELECT id_sale, DAYNAME(date)
FROM Sale;

SELECT * FROM Sale
WHERE payment IN ('Cash', 'Debit');

SELECT * FROM Product
WHERE price > 6000;

SELECT * FROM Customer
WHERE card <> 'CARD123456';

SELECT * FROM Sale
WHERE id_customer IS NULL;

SELECT * FROM Product
WHERE id_sale IS NOT NULL;

SELECT * FROM Customer
WHERE id_customer IN (
    SELECT id_customer FROM Sale
);

SELECT * FROM Product
WHERE id_sale = (
    SELECT id_sale FROM Sale
    ORDER BY total DESC
    LIMIT 1
);

SELECT * FROM Employee
WHERE id_employee IN (
    SELECT id_employee FROM sale_employee
    WHERE id_sale = 1
);

SELECT name, lastname FROM Customer
WHERE id_customer IN (
    SELECT id_customer FROM Sale
    WHERE payment = 'Cash'
);

SELECT * FROM Supplier
WHERE id_supplier IN (
    SELECT id_supplier FROM sale_supplier
);

ALTER TABLE Customer ADD phone VARCHAR(15);
ALTER TABLE Employee DROP COLUMN email;
ALTER TABLE Product ALTER COLUMN name VARCHAR(30);
ALTER TABLE Sale ADD status VARCHAR(10);
ALTER TABLE Supplier DROP COLUMN address;

DELETE FROM Customer WHERE id_customer = 3;
DELETE FROM Product WHERE price < 5000;
DELETE FROM Sale WHERE payment = 'Cash';
DELETE FROM Supplier WHERE namecompany = 'BioFarm';
DELETE FROM Employee WHERE post = 'Manager';

TRUNCATE TABLE Product;
TRUNCATE TABLE Sale;
TRUNCATE TABLE Customer;
TRUNCATE TABLE sale_employee;
TRUNCATE TABLE sale_supplier;

DROP TABLE sale_employee;
DROP TABLE sale_supplier;
DROP TABLE Supplier;
DROP DATABASE Pharmacy;
DROP TABLE Employee;

