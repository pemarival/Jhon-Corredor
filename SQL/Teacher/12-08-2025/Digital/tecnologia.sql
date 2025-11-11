CREATE DATABASE tecnologia
USE tecnologia;

CREATE TABLE Feria (
id_feria INT PRIMARY KEY,
ciudad VARCHAR(50),
fechaInicio DATE,
fechaFin DATE
);

CREATE TABLE Pabellon (
id_pabellon INT PRIMARY KEY,
limiteStand INT,
tematica VARCHAR(50), 
id_feria INT,
FOREIGN KEY (id_feria) REFERENCES Feria(id_feria)
);

CREATE TABLE Empresa (
id_empresa INT PRIMARY KEY,
nombre VARCHAR(100),
campo VARCHAR(100),
contacto VARCHAR(100)
);

CREATE TABLE Stand (
id_stand INT PRIMARY KEY,
id_empresa INT,
id_pabellon INT,
FOREIGN KEY (id_empresa) REFERENCES Empresa(id_empresa),
FOREIGN KEY (id_pabellon) REFERENCES Pabellon(id_pabellon)
);

CREATE TABLE Producto (
id_producto INT PRIMARY KEY,
nombre VARCHAR(100), 
id_stand INT,
FOREIGN KEY (id_stand) REFERENCES Stand(id_stand)
);

CREATE TABLE Responsable (
id_responsable INT PRIMARY KEY,
nombre VARCHAR(100),
contacto VARCHAR(100),
id_producto INT,
FOREIGN KEY (id_producto) REFERENCES Producto(id_producto)
);

CREATE TABLE Visitante (
id_visitante INT PRIMARY KEY,
modoRegistro VARCHAR(20),
tipoEntrada VARCHAR(20), 
evento VARCHAR(20)
);

CREATE TABLE Charla (
id_charla INT PRIMARY KEY,
ponentePrincipal VARCHAR(100),
id_empresa INT,
FOREIGN KEY (id_empresa) REFERENCES Empresa(id_empresa)
);

CREATE TABLE Demostracion (
id_demostracion INT PRIMARY KEY,
id_producto INT,
FOREIGN KEY (id_producto) REFERENCES Producto(id_producto)
);

CREATE TABLE AsistenciaCharla (
id_visitante INT,
id_charla INT,
PRIMARY KEY (id_visitante, id_charla),
FOREIGN KEY (id_visitante) REFERENCES Visitante(id_visitante),
FOREIGN KEY (id_charla) REFERENCES Charla(id_charla)
);

CREATE TABLE AsistenciaDemostracion (
id_visitante INT,
id_demostracion INT,
PRIMARY KEY (id_visitante, id_demostracion),
FOREIGN KEY (id_visitante) REFERENCES Visitante(id_visitante),
FOREIGN KEY (id_demostracion) REFERENCES Demostracion(id_demostracion)
);

INSERT INTO Feria VALUES 
(1, 'Bogota', '2025-08-01', '2025-08-05'),
(2, 'Medellin', '2025-10-01', '2025-10-05');

INSERT INTO Pabellon VALUES 
(1, 10, 'Inteligencia Artificial', 1),
(2, 8, 'Robótica', 1);

INSERT INTO Empresa VALUES 
(1, 'TechNova', 'Inteligencia Artificial', 'contacto@technova.com'),
(2, 'RoboCorp', 'Robótica', 'info@robocorp.com');

INSERT INTO Stand VALUES 
(1, 1, 1), 
(2, 2, 2);  

INSERT INTO Producto VALUES 
(1, 'Asistente Virtual AV-X', 1),
(2, 'Robot Multifunción R2', 2);

INSERT INTO Responsable VALUES 
(1, 'Laura Gómez', 'laura@technova.com', 1),
(2, 'Carlos Pérez', 'carlos@robocorp.com', 2);

INSERT INTO Visitante VALUES 
(1, 'Online', 'General', 'FeriaTech'),
(2, 'Presencial', 'VIP', 'FeriaTech');

INSERT INTO Charla VALUES 
(1, 'Dr. Ana Torres', 1),
(2, 'Ing. Marco Díaz', 2);

INSERT INTO Demostracion VALUES 
(1, 1),  
(2, 2); 

INSERT INTO AsistenciaCharla VALUES 
(1, 1), 
(2, 2);

INSERT INTO AsistenciaDemostracion VALUES 
(1, 1),
(2, 2);

UPDATE Responsable SET nombre = 'Carlos Andrés Pérez'WHERE id_responsable = 2;
UPDATE Feria SET ciudad = 'Cali' WHERE id_feria = 2;

ALTER TABLE Empresa ADD direccion VARCHAR(150);
ALTER TABLE Pabellon ALTER COLUMN tematica VARCHAR(100);

DELETE FROM AsistenciaCharla WHERE id_visitante = 1;
DELETE FROM AsistenciaDemostracion WHERE id_visitante = 1;

TRUNCATE TABLE Empresa;
TRUNCATE TABLE Visitante;

DROP TABLE Stand;
DROP TABLE Producto;
