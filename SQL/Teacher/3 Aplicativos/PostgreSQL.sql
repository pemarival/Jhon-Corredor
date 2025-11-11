-- ESQUEMAS

CREATE SCHEMA seguridad;
CREATE SCHEMA salas;
CREATE SCHEMA ubicacion;

-- SEGURIDAD

CREATE TABLE seguridad.persona (
    id_persona INT PRIMARY KEY,
    nombre VARCHAR(100),
    apellido VARCHAR(100),
    dni VARCHAR(100),
    correo VARCHAR(50),
    telefono VARCHAR(50)
);

-- SALAS

CREATE TABLE salas.charla (
    id_charla INT PRIMARY KEY,
    nombre VARCHAR(100)
);

-- UBICACION

CREATE TABLE ubicacion.feria (
    id_feria INT PRIMARY KEY,
    ciudad VARCHAR(100),
    fecha_inicio DATE,
    fecha_fin DATE
);

-- INSERTS

INSERT INTO seguridad.persona (id_persona, nombre, apellido, dni, correo, telefono)
VALUES (1, 'Mariana', 'Valenzuela', '123456789', 'mariana@example.com', '3101234567');

INSERT INTO salas.charla (id_charla, nombre)
VALUES (1, 'Charla de Seguridad Informática');

INSERT INTO ubicacion.feria (id_feria, ciudad, fecha_inicio, fecha_fin)
VALUES (1, 'Bogotá', '2025-10-01', '2025-10-05');

-- CREAR ROLES NORMALES

CREATE ROLE motita LOGIN PASSWORD '12345';
CREATE ROLE pirulo LOGIN PASSWORD '12345';
CREATE ROLE bruno LOGIN PASSWORD '12345';

-- CREAR USUARIO ADMINISTRADOR CON SUPERUSUARIO 

CREATE ROLE administrador LOGIN PASSWORD '12345';
CREATE ROLE administrador LOGIN PASSWORD '12345' SUPERUSER;

-- PERMISOS SOBRE LOS ESQUEMAS

GRANT USAGE ON SCHEMA seguridad TO motita;
GRANT USAGE ON SCHEMA salas TO pirulo;
GRANT USAGE ON SCHEMA ubicacion TO bruno;

-- PERMISOS ESPECIFICOS SOBRE LOS ESQUEMAS

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA seguridad TO motita;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA salas TO pirulo;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA ubicacion TO bruno;

-- CAMBIAR CONTRASEÑA 

ALTER ROLE motita WITH PASSWORD 'NuevaClave';

-- Opción 2: para validar contraseña anterior, deberías hacerlo desde la app cliente
-- PostgreSQL no permite cambiar la contraseña condicionada al valor anterior directamente desde SQL

-- VER ESQUEMA

select * from seguridad.persona;

