CREATE OR ALTER PROCEDURE sp_CrearSistemaEscolarDB
AS
BEGIN
    SET NOCOUNT ON;

    -- Crear base de datos si no existe
    IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'SistemaEscolarDB')
    BEGIN
        EXEC('CREATE DATABASE SistemaEscolarDB');
    END;

    USE SistemaEscolarDB;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Departamentos')
    BEGIN
        CREATE TABLE Departamentos (
            IdDepartamento INT PRIMARY KEY IDENTITY(1,1),
            NombreDepartamento VARCHAR(100) NOT NULL UNIQUE
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Profesores')
    BEGIN
        CREATE TABLE Profesores (
            IdProfesor INT PRIMARY KEY IDENTITY(1,1),
            Nombre VARCHAR(100) NOT NULL,
            Especialidad VARCHAR(100) NOT NULL,
            IdDepartamento INT NOT NULL,
            FOREIGN KEY (IdDepartamento) REFERENCES Departamentos(IdDepartamento)
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Estudiantes')
    BEGIN
        CREATE TABLE Estudiantes (
            IdEstudiante INT PRIMARY KEY IDENTITY(1,1),
            Nombre VARCHAR(100) NOT NULL,
            FechaNacimiento DATE NOT NULL,
            Genero CHAR(1) NOT NULL CHECK (Genero IN ('M','F')),
            Correo VARCHAR(100) NOT NULL UNIQUE
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Cursos')
    BEGIN
        CREATE TABLE Cursos (
            IdCurso INT PRIMARY KEY IDENTITY(1,1),
            NombreCurso VARCHAR(100) NOT NULL,
            Creditos INT NOT NULL CHECK (Creditos > 0),
            IdDepartamento INT NOT NULL,
            FOREIGN KEY (IdDepartamento) REFERENCES Departamentos(IdDepartamento)
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Aulas')
    BEGIN
        CREATE TABLE Aulas (
            IdAula INT PRIMARY KEY IDENTITY(1,1),
            Numero VARCHAR(10) NOT NULL UNIQUE,
            Capacidad INT NOT NULL CHECK (Capacidad > 0)
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Horarios')
    BEGIN
        CREATE TABLE Horarios (
            IdHorario INT PRIMARY KEY IDENTITY(1,1),
            IdCurso INT NOT NULL,
            IdProfesor INT NOT NULL,
            IdAula INT NOT NULL,
            DiaSemana VARCHAR(15) NOT NULL,
            HoraInicio TIME NOT NULL,
            HoraFin TIME NOT NULL,
            FOREIGN KEY (IdCurso) REFERENCES Cursos(IdCurso),
            FOREIGN KEY (IdProfesor) REFERENCES Profesores(IdProfesor),
            FOREIGN KEY (IdAula) REFERENCES Aulas(IdAula)
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Inscripciones')
    BEGIN
        CREATE TABLE Inscripciones (
            IdInscripcion INT PRIMARY KEY IDENTITY(1,1),
            IdEstudiante INT NOT NULL,
            IdCurso INT NOT NULL,
            FechaInscripcion DATE NOT NULL DEFAULT GETDATE(),
            FOREIGN KEY (IdEstudiante) REFERENCES Estudiantes(IdEstudiante),
            FOREIGN KEY (IdCurso) REFERENCES Cursos(IdCurso)
        );
    END;

    IF NOT EXISTS (SELECT 1 FROM Departamentos)
    BEGIN
        INSERT INTO Departamentos (NombreDepartamento) VALUES
        ('Matemáticas'),('Ciencias'),('Lengua y Literatura'),
        ('Historia'),('Educación Física'),('Arte'),
        ('Música'),('Tecnología'),('Idiomas'),('Filosofía');
    END;

    IF NOT EXISTS (SELECT 1 FROM Profesores)
    BEGIN
        INSERT INTO Profesores (Nombre, Especialidad, IdDepartamento) VALUES
        ('Juan Pérez','Álgebra',1),
        ('María Gómez','Física',2),
        ('Carlos Rodríguez','Literatura',3),
        ('Ana Torres','Historia Moderna',4),
        ('Luis Sánchez','Educación Física',5),
        ('Laura Díaz','Pintura',6),
        ('Pedro Morales','Canto',7),
        ('Sofía Ramírez','Programación',8),
        ('Andrés Herrera','Inglés',9),
        ('Claudia Castro','Filosofía Contemporánea',10);
    END;

    IF NOT EXISTS (SELECT 1 FROM Estudiantes)
    BEGIN
        INSERT INTO Estudiantes (Nombre, FechaNacimiento, Genero, Correo) VALUES
        ('Juan López','2005-03-12','M','juanl@gmail.com'),
        ('María Torres','2004-07-22','F','mariat@gmail.com'),
        ('Carlos Gómez','2005-11-05','M','carlosg@gmail.com'),
        ('Ana Ruiz','2004-01-15','F','anar@gmail.com'),
        ('Luis Fernández','2005-06-18','M','luisf@gmail.com'),
        ('Laura Sánchez','2004-09-20','F','lauras@gmail.com'),
        ('Pedro Díaz','2005-02-10','M','pedrod@gmail.com'),
        ('Sofía Herrera','2004-12-01','F','sofiah@gmail.com'),
        ('Andrés Morales','2005-08-25','M','andresm@gmail.com'),
        ('Claudia Ramírez','2004-05-30','F','claudiar@gmail.com');
    END;

    IF NOT EXISTS (SELECT 1 FROM Cursos)
    BEGIN
        INSERT INTO Cursos (NombreCurso, Creditos, IdDepartamento) VALUES
        ('Álgebra I',4,1),
        ('Física I',4,2),
        ('Literatura Española',3,3),
        ('Historia Universal',3,4),
        ('Educación Física',2,5),
        ('Dibujo',2,6),
        ('Música Coral',2,7),
        ('Programación Básica',3,8),
        ('Inglés I',3,9),
        ('Filosofía I',3,10);
    END;

    IF NOT EXISTS (SELECT 1 FROM Aulas)
    BEGIN
        INSERT INTO Aulas (Numero, Capacidad) VALUES
        ('A101',30),('A102',25),('B201',40),('B202',35),
        ('C301',20),('C302',25),('D401',30),('D402',28),
        ('E501',32),('E502',26);
    END;

    IF NOT EXISTS (SELECT 1 FROM Horarios)
    BEGIN
        INSERT INTO Horarios (IdCurso, IdProfesor, IdAula, DiaSemana, HoraInicio, HoraFin) VALUES
        (1,1,1,'Lunes','08:00','10:00'),
        (2,2,2,'Martes','10:00','12:00'),
        (3,3,3,'Miércoles','08:00','10:00'),
        (4,4,4,'Jueves','10:00','12:00'),
        (5,5,5,'Viernes','08:00','09:30'),
        (6,6,6,'Lunes','10:00','11:30'),
        (7,7,7,'Martes','12:00','13:30'),
        (8,8,8,'Miércoles','10:00','12:00'),
        (9,9,9,'Jueves','08:00','09:30'),
        (10,10,10,'Viernes','10:00','11:30');
    END;

    IF NOT EXISTS (SELECT 1 FROM Inscripciones)
    BEGIN
        INSERT INTO Inscripciones (IdEstudiante, IdCurso, FechaInscripcion) VALUES
        (1,1,'2025-09-01'),
        (2,2,'2025-09-02'),
        (3,3,'2025-09-03'),
        (4,4,'2025-09-04'),
        (5,5,'2025-09-05'),
        (6,6,'2025-09-06'),
        (7,7,'2025-09-07'),
        (8,8,'2025-09-08'),
        (9,9,'2025-09-09'),
        (10,10,'2025-09-10');
    END;

EXEC sp_CrearSistemaEscolarDB;


