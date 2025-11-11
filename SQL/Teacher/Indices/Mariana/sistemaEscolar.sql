CREATE DATABASE SistemaEscolarDB;
USE SistemaEscolarDB;

CREATE TABLE Departamentos (
    IdDepartamento INT PRIMARY KEY IDENTITY(1,1),
    NombreDepartamento VARCHAR(100)
);

CREATE TABLE Profesores (
    IdProfesor INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(100),
    Especialidad VARCHAR(100),
    IdDepartamento INT,
    FOREIGN KEY (IdDepartamento) REFERENCES Departamentos(IdDepartamento)
);

CREATE TABLE Estudiantes (
    IdEstudiante INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(100),
    FechaNacimiento DATE,
    Genero CHAR(1),
    Correo VARCHAR(100)
);

CREATE TABLE Cursos (
    IdCurso INT PRIMARY KEY IDENTITY(1,1),
    NombreCurso VARCHAR(100),
    Creditos INT,
    IdDepartamento INT,
    FOREIGN KEY (IdDepartamento) REFERENCES Departamentos(IdDepartamento)
);

CREATE TABLE Aulas (
    IdAula INT PRIMARY KEY IDENTITY(1,1),
    Numero VARCHAR(10),
    Capacidad INT
);

CREATE TABLE Horarios (
    IdHorario INT PRIMARY KEY IDENTITY(1,1),
    IdCurso INT,
    IdProfesor INT,
    IdAula INT,
    DiaSemana VARCHAR(15),
    HoraInicio TIME,
    HoraFin TIME,
    FOREIGN KEY (IdCurso) REFERENCES Cursos(IdCurso),
    FOREIGN KEY (IdProfesor) REFERENCES Profesores(IdProfesor),
    FOREIGN KEY (IdAula) REFERENCES Aulas(IdAula)
);

CREATE TABLE Inscripciones (
    IdInscripcion INT PRIMARY KEY IDENTITY(1,1),
    IdEstudiante INT,
    IdCurso INT,
    FechaInscripcion DATE,
    FOREIGN KEY (IdEstudiante) REFERENCES Estudiantes(IdEstudiante),
    FOREIGN KEY (IdCurso) REFERENCES Cursos(IdCurso)
);

INSERT INTO Departamentos (NombreDepartamento) VALUES
('Ciencias Exactas'),
('Letras'),
('Ingeniería'),
('Salud');

INSERT INTO Profesores (Nombre, Especialidad, IdDepartamento) VALUES
('Dr. Pedro Morales', 'Matemáticas', 1),
('Dra. Ana Ríos', 'Literatura', 2),
('Ing. Carlos Díaz', 'Electrónica', 3),
('Dra. Laura Méndez', 'Enfermería', 4);

INSERT INTO Estudiantes (Nombre, FechaNacimiento, Genero, Correo) VALUES
('Luis Pérez', '2002-05-15', 'M', 'luis.perez@email.com'),
('Marta Gómez', '2001-08-23', 'F', 'marta.gomez@email.com'),
('Carlos Ruiz', '2003-01-10', 'M', 'carlos.ruiz@email.com'),
('Ana Torres', '2000-12-01', 'F', 'ana.torres@email.com'),
('Diego Méndez', '2004-02-17', 'M', 'diego.mendez@email.com');

INSERT INTO Cursos (NombreCurso, Creditos, IdDepartamento) VALUES
('Álgebra Lineal', 4, 1),
('Literatura Hispanoamericana', 3, 2),
('Circuitos Eléctricos', 5, 3),
('Primeros Auxilios', 2, 4);

INSERT INTO Aulas (Numero, Capacidad) VALUES
('A101', 40),
('B202', 30),
('C303', 25),
('D404', 20);

INSERT INTO Horarios (IdCurso, IdProfesor, IdAula, DiaSemana, HoraInicio, HoraFin) VALUES
(1, 1, 1, 'Lunes', '08:00', '10:00'),
(2, 2, 2, 'Martes', '10:00', '12:00'),
(3, 3, 3, 'Miércoles', '13:00', '15:00'),
(4, 4, 4, 'Jueves', '09:00', '11:00');

INSERT INTO Inscripciones (IdEstudiante, IdCurso, FechaInscripcion) VALUES
(1, 1, '2025-08-01'),
(2, 2, '2025-08-01'),
(3, 3, '2025-08-01'),
(4, 4, '2025-08-01'),
(5, 1, '2025-08-02');

CREATE INDEX I_Estudiantes_Correo --busca el correo de los estudiantes
ON Estudiantes(Correo);

CREATE INDEX I_Profesores_Departamento --busca el id del departamentos de los profesores
ON Profesores(IdDepartamento);

CREATE INDEX I_Cursos_Departamento -- busca el id del estudiante de los cursos
ON Cursos(IdDepartamento);

CREATE INDEX I_Inscripciones_Estudiante-- busca el id del estudiante de las inscripciones
ON Inscripciones(IdEstudiante);

CREATE INDEX I_Horarios_DiaCurso --busca el dia de la semana y el id del curso en los horarios
ON Horarios(DiaSemana, IdCurso);
