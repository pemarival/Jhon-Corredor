-- CREAR SCHEMAS = BASES DE DATOS

CREATE SCHEMA seguridad;
CREATE SCHEMA salas;
CREATE SCHEMA ubicacion;

-- SEGURIDAD

USE seguridad;
CREATE TABLE seguridad.Persona (
    id_persona INT PRIMARY KEY,
    nombre VARCHAR(100),
    apellido VARCHAR(100),
    dni VARCHAR(100),
    correo VARCHAR(50),
    telefono VARCHAR(50)
);

-- SALAS

USE salas;
CREATE TABLE salas.charla (
    id_charla INT PRIMARY KEY,
    nombre VARCHAR(100)
);

-- UBICACION

USE ubicacion;
CREATE TABLE ubicacion.feria (
    id_feria INT PRIMARY KEY,
    ciudad VARCHAR(100),
    fecha_inicio DATE,
    fecha_fin DATE
);

-- INSERTS

USE seguridad;
INSERT INTO seguridad.Persona (id_persona, nombre, apellido, dni, correo, telefono)
VALUES (1, 'Mariana', 'Valenzuela', '123456789', 'mariana@example.com', '3101234567');

USE salas;
INSERT INTO salas.charla (id_charla, nombre)
VALUES (1, 'Charla de Seguridad Informática');

USE ubicacion;
INSERT INTO ubicacion.feria (id_feria, ciudad, fecha_inicio, fecha_fin)
VALUES (1, 'Bogotá', '2025-10-01', '2025-10-05');

-- CREAR USUARIOS NORMALES

CREATE USER 'motita'@'localhost' IDENTIFIED BY '12345';
CREATE USER 'pirulo'@'localhost' IDENTIFIED BY '12345';
CREATE USER 'bruno'@'localhost' IDENTIFIED BY '12345';

-- CREAR USUARIO ADMIN

CREATE USER 'administrador'@'localhost' IDENTIFIED BY '12345';
CREATE USER 'administrador'@'localhost' IDENTIFIED BY '';
CREATE USER 'administrador'@'%' IDENTIFIED BY '';

-- PERMISOS

GRANT ALL PRIVILEGES ON *.* TO 'administrador'@'localhost';
GRANT ALL PRIVILEGES ON *.* TO 'administrador'@'localhost' WITH GRANT OPTION;

-- PERMISOS ESPECÍFICOS PARA USUARIOS NORMALES

GRANT SELECT, INSERT, UPDATE, DELETE ON seguridad.* TO 'motita'@'localhost';
GRANT SELECT, INSERT, UPDATE, DELETE ON salas.* TO 'pirulo'@'localhost';
GRANT SELECT, INSERT, UPDATE, DELETE ON ubicacion.* TO 'bruno'@'localhost';

-- APLICAR CAMBIOS

FLUSH PRIVILEGES;

-- MOSTRAR PERMISOS

SHOW GRANTS FOR 'administrador'@'localhost';

-- CAMBIAR CONTRASEÑA

ALTER USER 'administrador'@'localhost' IDENTIFIED BY 'nueva_clave';

-- VER ESQUEMA 

select * from seguridad.persona;