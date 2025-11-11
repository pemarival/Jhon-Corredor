CREATE DATABASE UniversidadDB;
USE UniversidadDB;

CREATE TABLE Departamentos (
    IdDepartamento INT PRIMARY KEY IDENTITY(1,1),
    NombreDepartamento VARCHAR(100),
    Edificio VARCHAR(50)
);

CREATE TABLE Profesores (
    IdProfesor INT PRIMARY KEY IDENTITY(1,1),
    NombreProfesor VARCHAR(100),
    IdDepartamento INT,
    Email VARCHAR(100),
    FOREIGN KEY (IdDepartamento) REFERENCES Departamentos(IdDepartamento)
);

CREATE TABLE Aulas (
    IdAula INT PRIMARY KEY IDENTITY(1,1),
    NumeroAula VARCHAR(20),
    Capacidad INT,
    Edificio VARCHAR(50)
);

CREATE TABLE Cursos (
    IdCurso INT PRIMARY KEY IDENTITY(1,1),
    NombreCurso VARCHAR(100),
    IdDepartamento INT,
    IdProfesor INT,
    IdAula INT,
    Creditos INT,
    FOREIGN KEY (IdDepartamento) REFERENCES Departamentos(IdDepartamento),
    FOREIGN KEY (IdProfesor) REFERENCES Profesores(IdProfesor),
    FOREIGN KEY (IdAula) REFERENCES Aulas(IdAula)
);

CREATE TABLE Estudiantes (
    IdEstudiante INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(100),
    Apellido VARCHAR(100),
    FechaNacimiento DATE,
    Email VARCHAR(100)
);

CREATE TABLE Matriculas (
    IdMatricula INT PRIMARY KEY IDENTITY(1,1),
    IdEstudiante INT,
    IdCurso INT,
    FechaMatricula DATE,
    FOREIGN KEY (IdEstudiante) REFERENCES Estudiantes(IdEstudiante),
    FOREIGN KEY (IdCurso) REFERENCES Cursos(IdCurso)
);

CREATE TABLE Calificaciones (
    IdCalificacion INT PRIMARY KEY IDENTITY(1,1),
    IdMatricula INT,
    Nota DECIMAL(3,2),
    FechaCalificacion DATE,
    FOREIGN KEY (IdMatricula) REFERENCES Matriculas(IdMatricula)
);

INSERT INTO Departamentos (NombreDepartamento, Edificio) VALUES
('Matemáticas', 'Edificio A'),
('Física', 'Edificio B'),
('Química', 'Edificio C'),
('Biología', 'Edificio D'),
('Historia', 'Edificio E'),
('Literatura', 'Edificio F'),
('Informática', 'Edificio G'),
('Economía', 'Edificio H'),
('Psicología', 'Edificio I'),
('Derecho', 'Edificio J');

INSERT INTO Profesores (NombreProfesor, IdDepartamento, Email) VALUES
('Ana Martínez', 1, 'ana.martinez@uni.edu'),
('Carlos Gómez', 2, 'carlos.gomez@uni.edu'),
('Laura Fernández', 3, 'laura.fernandez@uni.edu'),
('Pedro Sánchez', 4, 'pedro.sanchez@uni.edu'),
('María Rodríguez', 5, 'maria.rodriguez@uni.edu'),
('Luis Pérez', 6, 'luis.perez@uni.edu'),
('Sofía Torres', 7, 'sofia.torres@uni.edu'),
('Jorge Díaz', 8, 'jorge.diaz@uni.edu'),
('Elena Castro', 9, 'elena.castro@uni.edu'),
('Diego Morales', 10, 'diego.morales@uni.edu');

INSERT INTO Aulas (NumeroAula, Capacidad, Edificio) VALUES
('A101', 50, 'Edificio A'),
('B202', 40, 'Edificio B'),
('C303', 30, 'Edificio C'),
('D404', 60, 'Edificio D'),
('E505', 25, 'Edificio E'),
('F606', 35, 'Edificio F'),
('G707', 45, 'Edificio G'),
('H808', 55, 'Edificio H'),
('I909', 20, 'Edificio I'),
('J010', 70, 'Edificio J');

INSERT INTO Cursos (NombreCurso, IdDepartamento, IdProfesor, IdAula, Creditos) VALUES
('Cálculo I', 1, 1, 1, 5),
('Física General', 2, 2, 2, 4),
('Química Orgánica', 3, 3, 3, 4),
('Biología Molecular', 4, 4, 4, 5),
('Historia Universal', 5, 5, 5, 3),
('Literatura Moderna', 6, 6, 6, 3),
('Programación I', 7, 7, 7, 5),
('Microeconomía', 8, 8, 8, 4),
('Psicología Social', 9, 9, 9, 3),
('Derecho Constitucional', 10, 10, 10, 4);

INSERT INTO Estudiantes (Nombre, Apellido, FechaNacimiento, Email) VALUES
('Luis', 'Pérez', '2000-01-15', 'luis.perez@estudiante.edu'),
('Marta', 'Gómez', '1999-03-22', 'marta.gomez@estudiante.edu'),
('Carlos', 'Ruiz', '2001-07-10', 'carlos.ruiz@estudiante.edu'),
('Ana', 'Torres', '2000-12-05', 'ana.torres@estudiante.edu'),
('Diego', 'Méndez', '1998-11-20', 'diego.mendez@estudiante.edu'),
('Laura', 'Castro', '2002-05-18', 'laura.castro@estudiante.edu'),
('Pedro', 'Flores', '2001-09-25', 'pedro.flores@estudiante.edu'),
('Sofía', 'Vargas', '1999-08-30', 'sofia.vargas@estudiante.edu'),
('Jorge', 'Molina', '2000-04-12', 'jorge.molina@estudiante.edu'),
('Elena', 'Reyes', '2002-06-01', 'elena.reyes@estudiante.edu');

INSERT INTO Matriculas (IdEstudiante, IdCurso, FechaMatricula) VALUES
(1, 1, '2025-01-15'),
(2, 2, '2025-01-16'),
(3, 3, '2025-01-17'),
(4, 4, '2025-01-18'),
(5, 5, '2025-01-19'),
(6, 6, '2025-01-20'),
(7, 7, '2025-01-21'),
(8, 8, '2025-01-22'),
(9, 9, '2025-01-23'),
(10, 10, '2025-01-24');

INSERT INTO Calificaciones (IdMatricula, Nota, FechaCalificacion) VALUES
(1, 8.5, '2025-06-15'),
(2, 9.0, '2025-06-16'),
(3, 7.8, '2025-06-17'),
(4, 8.2, '2025-06-18'),
(5, 6.9, '2025-06-19'),
(6, 7.5, '2025-06-20'),
(7, 9.1, '2025-06-21'),
(8, 8.7, '2025-06-22'),
(9, 7.3, '2025-06-23'),
(10, 8.0, '2025-06-24');

CREATE INDEX I_Profesores_Departamento --busca el id del departamento de los profesores
ON Profesores(IdDepartamento);

CREATE INDEX I_Cursos_Departamento --busca el id del departamento de los cursos
ON Cursos(IdDepartamento);

CREATE INDEX I_Cursos_Profesor --busca el id del profesor de los cursos
ON Cursos(IdProfesor);

CREATE INDEX I_Matriculas_Estudiante --busca el id del estudiante en las matriculas
ON Matriculas(IdEstudiante);

CREATE INDEX I_Calificaciones_Matricula --busca el id de la matricula en la calificaciones
ON Calificaciones(IdMatricula);
