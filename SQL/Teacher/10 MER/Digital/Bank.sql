CREATE DATABASE Bank;
USE Bank;

CREATE TABLE Account (
id_account INT PRIMARY KEY,
type_account VARCHAR(50),
accountnumber CHAR(10),
accountype VARCHAR(50),
balance DECIMAL(10, 2),
);

CREATE TABLE Branch (
id_branch INT PRIMARY KEY,
namebranch VARCHAR(50),
addrees VARCHAR(50),
phone VARCHAR(20)
);

CREATE TABLE Employee (
id_employee INT PRIMARY KEY,
name VARCHAR(25),
lastname VARCHAR(25),
post VARCHAR(15),
);

CREATE TABLE Transaction (
id_transaction INT PRIMARY KEY,
date DATE,
type VARCHAR(15),
amount DECIMAL(10, 2),
id_account INT,
FOREIGN KEY (id_account) REFERENCES Account (id_account)
);

CREATE TABLE Customer (
id_customer INT PRIMARY KEY,
name VARCHAR(100),
lastname VARCHAR(200),
card CHAR(10),
id_transaction INT
FOREIGN KEY (id_transaction) REFERENCES Transaction (id_transaction)
);

CREATE TABLE transaction_branch (
id_transaction INT,
id_branch INT,
PRIMARY KEY (id_transaction, id_branch),
FOREIGN KEY (id_transaction) REFERENCES Transaction(id_transaction),
FOREIGN KEY (id_branch) REFERENCES Branch (id_branch)
);

CREATE TABLE transaction_employee (
id_transaction INT,
id_employee INT,
PRIMARY KEY (id_transaction, id_employee),
FOREIGN KEY (id_transaction) REFERENCES Transaction(id_transaction),
FOREIGN KEY (id_employee) REFERENCES Employee (id_employee)
);

INSERT INTO Account VALUES 
(1, 'Savings', '1234567890', 'Personal', 1500.75),
(2, 'Checking', '0987654321', 'Business', 3000.00),
(3, 'Savings', '1122334455', 'Personal', 2200.50);

INSERT INTO Branch VALUES 
(1, 'Central Branch', '123 Main St', '3001234567'),
(2, 'North Branch', '456 North Ave', '3019876543'),
(3, 'South Branch', '789 South Rd', '3025557890');

INSERT INTO Employee VALUES 
(1, 'Ana', 'García', 'Manager'),
(2, 'Carlos', 'Pérez', 'Cashier'),
(3, 'Marta', 'López', 'Advisor');

INSERT INTO Transaction VALUES 
(1, '2025-07-01', 'Deposit', 500.00, 1),
(2, '2025-07-05', 'Withdrawal', 200.00, 2),
(3, '2025-07-10', 'Deposit', 750.00, 3);

INSERT INTO Customer VALUES 
(1, 'Laura', 'Martínez', '1111222233', 1),
(2, 'Diego', 'Ramírez', '3333444455', 2),
(3, 'Sofía', 'Hernández', '5555666677', 3);

INSERT INTO transaction_branch VALUES 
(1, 1),
(2, 2),
(3, 3);

INSERT INTO transaction_employee VALUES 
(1, 1),
(2, 2),
(3, 3);

GO
CREATE PROCEDURE checkaccountbalance(IN acount_id INT)
BEGIN
    SELECT 
        id_account,
        accountnumber,
        balance
    FROM Account
    WHERE id_account = account_id;
END 
EXEC checkaccountbalance;

SELECT * FROM Customer
WHERE name LIKE '%au%';

SELECT COUNT(*) AS total_customers
FROM Customer;

SELECT SUM(balance) AS total_balance
FROM Account;

SELECT MONTH(date) AS mes, COUNT(*) AS total_transaction
FROM Transaction
GROUP BY MONTH(date);

SELECT MAX(balance) AS balance_max
FROM Account;

SELECT type, MIN(amount) AS amount_min
FROM Transaction
GROUP BY type;

SELECT AVG(balance) AS avarage_saldo
FROM Account;

SELECT type_account, AVG(balance) AS avarage
FROM Account
GROUP BY type_account
HAVING AVG(balance) > 2000;

SELECT id_account, CAST(balance AS CHAR) AS balance_text
FROM Account;

SELECT id_transaction, CONVERT(date, CHAR) AS date_text
FROM Transaction;

SELECT * FROM Customer
WHERE lastname IN ('Martínez', 'Ramírez');

SELECT * FROM Account
WHERE balance > 2000;

SELECT * FROM Account
WHERE type_account <> 'Savings';

SELECT * FROM Customer
WHERE id_transaction IS NULL;

SELECT * FROM Customer
WHERE id_transaction IS NOT NULL;

SELECT CONCAT(name, ' ', lastname) 
FROM Employee;

SELECT CONCAT(c.name, ' ', c.lastname) AS customer, t.type
FROM Customer c
JOIN Transaction t ON c.id_transaction = t.id_transaction;

SELECT a.id_account, COUNT(t.id_transaction) AS total
FROM Account a
JOIN Transaction t ON a.id_account = t.id_account
GROUP BY a.id_account;

SELECT t.type, SUM(t.amount) AS total
FROM Transaction t
GROUP BY t.type;

SELECT a.id_account, MAX(t.amount) AS transaction_max
FROM Account a
JOIN Transaction t ON a.id_account = t.id_account
GROUP BY a.id_account;

SELECT (SELECT MAX(balance) 
FROM Account);

SELECT * FROM Account
WHERE balance > (SELECT AVG(balance) FROM Account);

SELECT name, lastname FROM Customer
WHERE id_transaction = (SELECT id_transaction FROM Transaction ORDER BY amount ASC LIMIT 1);

SELECT * FROM Employee
WHERE id_employee IN (SELECT id_employee FROM transaction_employee);

SELECT accountnumber FROM Account
WHERE id_account IN (
    SELECT id_account FROM Transaction WHERE type = 'Deposit'
);

ALTER TABLE Customer ADD email VARCHAR(100);
ALTER TABLE Employee DROP COLUMN post;
ALTER TABLE Employee ALTER COLUMN name VARCHAR(50);
ALTER TABLE Account ADD estatus VARCHAR(20);
ALTER TABLE Branch DROP COLUMN addrees;

DELETE FROM Customer WHERE id_customer = 3;
DELETE FROM Transaction WHERE amount < 100;
DELETE FROM Account WHERE balance = 0;
DELETE FROM Employee WHERE name = 'Carlos';
DELETE FROM Branch WHERE namebranch = 'North Branch';

TRUNCATE TABLE Customer;
TRUNCATE TABLE Transaction;
TRUNCATE TABLE Account;
TRUNCATE TABLE Employee;
TRUNCATE TABLE Branch;

DROP TABLE Customer;
DROP TABLE Transaction;
DROP TABLE Account;
DROP TABLE transaction_branch;
DROP DATABASE Bank;








