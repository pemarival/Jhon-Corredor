CREATE DATABASE hospital;
USE hospital;

CREATE TABLE paciente (
id_paciente INT PRIMARY KEY,
nombre VARCHAR (50),
edad INT,
genero VARCHAR (50),
direccion VARCHAR (100)
);

CREATE TABLE medico (
id_medico INT PRIMARY KEY,
nombre VARCHAR(50),
telefono VARCHAR(20)
);

CREATE TABLE especialidad (
id_especialidad INT PRIMARY KEY,
nombre VARCHAR(50)
);

CREATE TABLE sala (
id_sala INT PRIMARY KEY,
piso VARCHAR (50),
);

CREATE TABLE tratamiento (
id_tratamiento INT PRIMARY KEY,
descripcion TEXT
);

CREATE TABLE medico_especialidad (
id_medico INT,
id_especialidad INT,
FOREIGN KEY (id_medico) REFERENCES medico (id_medico),
FOREIGN KEY (id_especialidad) REFERENCES especialidad (id_especialidad)
);

CREATE TABLE paciente_tratamiento (
id_paciente INT,
id_tratamiento INT,
FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente),
FOREIGN KEY (id_tratamiento) REFERENCES tratamiento (id_tratamiento)
);

INSERT INTO paciente (id_paciente, nombre, edad, genero, direccion) VALUES
(1, 'Laura Gómez', 34,'Femenino','Cll 45 #12-89'),
(2, 'Carlos Ruiz', 52,'Masculino','Cra 18A #96-20'),
(3, 'Ana Torres', 27,'Femenino','Av Central #33-15');

INSERT INTO medico (id_medico, nombre, telefono) VALUES
(1, 'Dr. Santiago Pérez', '3202790200'),
(2, 'Dra. Camila Herrera','3006618305'),
(3, 'Dr. Andrés Martínez','3227627062');

INSERT INTO especialidad (id_especialidad, nombre) VALUES
(1, 'Cardiología'),
(2, 'Pediatría'),
(3, 'Dermatología');

INSERT INTO sala (id_sala, piso) VALUES
(1, 'A101'),
(2, 'B202'),
(3, 'C303');

INSERT INTO Tratamiento (id_tratamiento, descripcion) VALUES
(1, 'Terapia Respiratoria'),
(2, 'Quimioterapia'),
(3, 'Rehabilitación Física');

INSERT INTO medico_especialidad (id_medico, id_especialidad) VALUES
(1, 1),  -- Dr. Santiago Pérez → Cardiología
(2, 2),  -- Dra. Camila Herrera → Pediatría
(3, 3),  -- Dr. Andrés Martínez → Dermatología
(1, 3);  -- Dr. Santiago Pérez → Dermatología también

INSERT INTO paciente_tratamiento (id_paciente, id_tratamiento) VALUES
(1, 1),  -- Laura Gómez → Terapia Respiratoria
(1, 3),  -- Laura Gómez → Rehabilitación Física
(2, 2),  -- Carlos Ruiz → Quimioterapia
(3, 1);  -- Ana Torres → Terapia Respiratoria