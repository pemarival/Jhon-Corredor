-- ESQUEMAS

CREATE SCHEMA seguridad;
CREATE SCHEMA salas;
CREATE SCHEMA ubicacion;

-- SEGURIDAD

CREATE TABLE seguridad.Persona(
id_persona INT PRIMARY KEY,
nombre VARCHAR(100),
apellido VARCHAR(100),
dni VARCHAR(100),
correo VARCHAR(50),
telefono VARCHAR(50)
);

-- SALAS

CREATE TABLE salas.charla(
id_charla INT PRIMARY KEY,
nombre VARCHAR(100),
);

-- UBICACION

CREATE TABLE ubicacion.feria(
id_feria INT PRIMARY KEY,
ciudad VARCHAR(100),
fecha_inicio DATE,
fecha_fin DATE,
);

-- INSERT

INSERT INTO seguridad.Persona (id_persona, nombre, apellido, dni, correo, telefono)
VALUES (1, 'Mariana', 'Valenzuela', '123456789', 'mariana@example.com', '3101234567');

INSERT INTO salas.charla (id_charla, nombre)
VALUES (1, 'Charla de Seguridad Informática');

INSERT INTO ubicacion.feria (id_feria, ciudad, fecha_inicio, fecha_fin)
VALUES (1, 'Bogotá', '2025-10-01', '2025-10-05');

-- USUARIO NORMAL

CREATE LOGIN motitaseguridad WITH PASSWORD = '12345';
CREATE USER motita FOR LOGIN motitaseguridad;

CREATE LOGIN pirulosalas WITH PASSWORD = '12345';
CREATE USER pirulo FOR LOGIN pirulosalas;

CREATE LOGIN brunoubicacion WITH PASSWORD = '12345';
CREATE USER bruno FOR LOGIN brunoubicacion;

-- USUARIO ADMIN 

CREATE LOGIN jefeadministrador WITH PASSWORD = '12345';
CREATE USER administrador FOR LOGIN jefeadministrador;
ALTER SERVER ROLE sysadmin ADD MEMBER jefeadministrador;

-- PERMISOS

GRANT CONTROL ON SHEMA::seguridad to motita;
GRANT CONTROL ON SHEMA::salas to pirulos;
GRANT CONTROL ON SHEMA::ubicacion to bruno;

GRANT SELECT, DELETE, UPDATE, INSERT ON SHEMA::seguridad to motita;
GRANT SELECT, DELETE, UPDATE, INSERT ON SHEMA::salas to pirulos;
GRANT SELECT, DELETE, UPDATE, INSERT ON SHEMA::ubicacion to bruno;

-- MOSTRAR PERMISOS 

EXEC sp_helpsrvrolemember;

--CAMBIAR CONTRASEÑA

ALTER LOGIN motita WITH PASSWORD = 'NuevaClave';
ALTER LOGIN motita WITH PASSWORD = 'NuevaClave' OLD_PASSWORD = 'ContraseñaAnterior';


