CREATE DATABASE ClinicaMedicaDB;
USE ClinicaMedicaDB;

CREATE TABLE Especialidades (
    IdEspecialidad INT PRIMARY KEY IDENTITY(1,1),
    NombreEspecialidad VARCHAR(100) NOT NULL
);

CREATE TABLE Doctores (
    IdDoctor INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(100),
    IdEspecialidad INT,
    FOREIGN KEY (IdEspecialidad) REFERENCES Especialidades(IdEspecialidad)
);

CREATE TABLE Consultorios (
    IdConsultorio INT PRIMARY KEY IDENTITY(1,1),
    Numero VARCHAR(10),
    Piso INT
);

CREATE TABLE Pacientes (
    IdPaciente INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(100),
    FechaNacimiento DATE,
    Sexo CHAR(1),
    Telefono VARCHAR(20)
);

CREATE TABLE Citas (
    IdCita INT PRIMARY KEY IDENTITY(1,1),
    Fecha DATE,
    Hora TIME,
    IdPaciente INT,
    IdDoctor INT,
    IdConsultorio INT,
    Motivo VARCHAR(255),
    FOREIGN KEY (IdPaciente) REFERENCES Pacientes(IdPaciente),
    FOREIGN KEY (IdDoctor) REFERENCES Doctores(IdDoctor),
    FOREIGN KEY (IdConsultorio) REFERENCES Consultorios(IdConsultorio)
);

CREATE TABLE Tratamientos (
    IdTratamiento INT PRIMARY KEY IDENTITY(1,1),
    IdCita INT,
    Descripcion TEXT,
    Costo DECIMAL(10,2),
    FOREIGN KEY (IdCita) REFERENCES Citas(IdCita)
);

CREATE TABLE RecetasMedicas (
    IdReceta INT PRIMARY KEY IDENTITY(1,1),
    IdCita INT,
    Medicamento VARCHAR(100),
    Dosis VARCHAR(100),
    Duracion VARCHAR(100),
    FOREIGN KEY (IdCita) REFERENCES Citas(IdCita)
);

INSERT INTO Especialidades (NombreEspecialidad) VALUES
('Medicina General'),
('Pediatría'),
('Cardiología'),
('Dermatología');

INSERT INTO Doctores (Nombre, IdEspecialidad) VALUES
('Dr. Juan Pérez', 1),
('Dra. Ana Torres', 2),
('Dr. Carlos Gómez', 3),
('Dra. Laura Méndez', 4);

INSERT INTO Consultorios (Numero, Piso) VALUES
('101', 1),
('202', 2),
('303', 3),
('404', 4);

INSERT INTO Pacientes (Nombre, FechaNacimiento, Sexo, Telefono) VALUES
('Luis Ramírez', '1985-03-21', 'M', '123456789'),
('Marta López', '1990-07-15', 'F', '987654321'),
('Carlos Ruiz', '1975-01-10', 'M', '456123789'),
('Ana Torres', '2000-12-01', 'F', '789456123'),
('Diego Méndez', '2010-05-05', 'M', '321654987');

INSERT INTO Citas (Fecha, Hora, IdPaciente, IdDoctor, IdConsultorio, Motivo) VALUES
('2025-09-01', '09:00', 1, 1, 1, 'Chequeo general'),
('2025-09-01', '10:00', 2, 2, 2, 'Revisión pediátrica'),
('2025-09-02', '11:30', 3, 3, 3, 'Dolor en el pecho'),
('2025-09-03', '13:00', 4, 4, 4, 'Erupción en la piel'),
('2025-09-03', '14:30', 5, 1, 1, 'Control de presión');

INSERT INTO Tratamientos (IdCita, Descripcion, Costo) VALUES
(1, 'Examen físico completo', 80.00),
(2, 'Revisión pediátrica básica', 60.00),
(3, 'Electrocardiograma', 120.00),
(4, 'Tratamiento para dermatitis', 90.00),
(5, 'Control de presión arterial', 50.00);

INSERT INTO RecetasMedicas (IdCita, Medicamento, Dosis, Duracion) VALUES
(1, 'Paracetamol', '500mg cada 8h', '5 días'),
(2, 'Multivitamínico infantil', '1 diaria', '30 días'),
(3, 'Aspirina', '100mg diaria', '15 días'),
(4, 'Crema antifúngica', '2 veces al día', '7 días'),
(5, 'Losartán', '50mg diaria', '30 días');

CREATE INDEX I_Pacientes_Telefono --valdar telefono
ON Pacientes(Telefono);

CREATE INDEX I_Doctor_Especialidad --muestra todas las especialidades
ON Doctores(IdEspecialidad); 

CREATE INDEX I_Citas_FechaHora --busca citas en un una fecha y horario especifico
ON Citas(Fecha, Hora);

CREATE INDEX I_Citas_Doctor --busca el id del doctor encargado de la cita
ON Citas(IdDoctor);

CREATE INDEX I_Tratamientos_Cita --busca el id de la cita
ON Tratamientos(IdCita);
