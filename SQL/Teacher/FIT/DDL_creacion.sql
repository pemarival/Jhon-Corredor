CREATE DATABASE DDL_creacion;
USE DDL_creacion;


CREATE TABLE Prueba(
id INT NULL, 
nombre VARCHAR(10),
fecha DATE,
cantidad NUMERIC(3,2)
);

CREATE TABLE Log(
usuario VARCHAR(30),
fecha DATE,
accion VARCHAR(50)
);

CREATE TABLE Feria(
id_feria INT PRIMARY KEY,
ciudad VARCHAR(100),
fecha_inicio DATE,
fecha_fin DATE
);

CREATE TABLE Persona(
id_persona INT PRIMARY KEY,
nombre VARCHAR(100),
apellido VARCHAR(100),
dni VARCHAR(100),
correo VARCHAR(50),
telefono VARCHAR(50)
);

CREATE TABLE TipoVisitante(
id_tipo_visitante INT PRIMARY KEY,
entrada VARCHAR(100)
);

CREATE TABLE Tematica(
id_tematica INT PRIMARY KEY,
tipo_de_tematica VARCHAR(100)
);

CREATE TABLE Empresa(
id_empresa INT PRIMARY KEY,
nombre VARCHAR(100)
);

CREATE TABLE Demostracion(
id_demostracion INT PRIMARY KEY,
nombre VARCHAR(100)
);

CREATE TABLE Charla(
id_charla INT PRIMARY KEY,
nombre VARCHAR(100)
);

CREATE TABLE Responsable(
id_responsable INT PRIMARY KEY,
id_persona INT,
FOREIGN KEY (id_persona) REFERENCES Persona (id_persona)
);

CREATE TABLE Ponente(
id_ponente INT PRIMARY KEY,
id_persona INT,
FOREIGN KEY (id_persona) REFERENCES Persona (id_persona)
);

CREATE TABLE Visitante(
id_visitante INT PRIMARY KEY,
id_persona INT,
id_tipo_visitante INT,
FOREIGN KEY(id_persona) REFERENCES Persona(id_persona),
FOREIGN KEY(id_tipo_visitante) REFERENCES TipoVisitante (id_tipo_visitante) 
);

CREATE TABLE Pabellon(
id_pabellon INT PRIMARY KEY,
id_tematica INT,
id_feria INT,
FOREIGN KEY(id_tematica) REFERENCES Tematica (id_tematica),
FOREIGN KEY (id_feria) REFERENCES Feria (id_feria)
);

CREATE TABLE Stand(
id_stand INT PRIMARY KEY,
id_empresa INT,
id_pabellon INT,
FOREIGN KEY(id_empresa) REFERENCES Empresa(id_empresa),
FOREIGN KEY (id_pabellon) REFERENCES Pabellon (id_pabellon)
);

CREATE TABLE Producto(
id_producto INT PRIMARY KEY,
nombre VARCHAR(100),
id_stand INT,
id_responsable INT,
FOREIGN KEY(id_stand) REFERENCES Stand (id_stand),
FOREIGN KEY(id_responsable) REFERENCES Responsable (id_responsable)
);

CREATE TABLE Registro(
id_registro INT PRIMARY KEY,
en_linea VARCHAR(50),
id_feria INT,
id_charla INT,
id_visitante INT,
id_ponente INT,
id_empresa INT,
id_demostracion INT,
FOREIGN KEY(id_feria) REFERENCES Feria (id_feria),
FOREIGN KEY (id_charla) REFERENCES Charla (id_charla),
FOREIGN KEY (id_visitante) REFERENCES Visitante (id_visitante),
FOREIGN KEY(id_ponente) REFERENCES Ponente (id_ponente),
FOREIGN KEY (id_empresa) REFERENCES Empresa (id_empresa),
FOREIGN KEY (id_demostracion) REFERENCES Demostracion (id_demostracion)
);

ALTER TABLE Producto ADD cantidad INT;
ALTER TABLE Persona ALTER COLUMN correo VARCHAR(100);
ALTER TABLE Feria DROP COLUMN fecha_fin;
ALTER TABLE Pabellon ADD capacidad_maxima INT;
ALTER TABLE Pabellon ADD capacidad_maxima INT;
