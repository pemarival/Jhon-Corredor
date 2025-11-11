CREATE OR ALTER PROCEDURE sp_CrearUniversidadDB
AS
BEGIN
    SET NOCOUNT ON;

    -- Crear base de datos si no existe
    IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'UniversidadDB')
    BEGIN
        EXEC('CREATE DATABASE UniversidadDB');
    END;

    USE UniversidadDB;

    -- Crear tablas
    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Departamentos')
    BEGIN
        CREATE TABLE Departamentos (
            IdDepartamento INT PRIMARY KEY IDENTITY(1,1),
            NombreDepartamento VARCHAR(100) NOT NULL UNIQUE,
            Edificio VARCHAR(50) NOT NULL
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Profesores')
    BEGIN
        CREATE TABLE Profesores (
            IdProfesor INT PRIMARY KEY IDENTITY(1,1),
            NombreProfesor VARCHAR(100) NOT NULL,
            IdDepartamento INT NOT NULL,
            Email VARCHAR(100) NOT NULL UNIQUE,
            FOREIGN KEY (IdDepartamento) REFERENCES Departamentos(IdDepartamento)
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Aulas')
    BEGIN
        CREATE TABLE Aulas (
            IdAula INT PRIMARY KEY IDENTITY(1,1),
            NumeroAula VARCHAR(20) NOT NULL UNIQUE,
            Capacidad INT NOT NULL CHECK (Capacidad>0),
            Edificio VARCHAR(50) NOT NULL
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Cursos')
    BEGIN
        CREATE TABLE Cursos (
            IdCurso INT PRIMARY KEY IDENTITY(1,1),
            NombreCurso VARCHAR(100) NOT NULL,
            IdDepartamento INT NOT NULL,
            IdProfesor INT NOT NULL,
            IdAula INT NOT NULL,
            Creditos INT NOT NULL CHECK (Creditos>0),
            FOREIGN KEY (IdDepartamento) REFERENCES Departamentos(IdDepartamento),
            FOREIGN KEY (IdProfesor) REFERENCES Profesores(IdProfesor),
            FOREIGN KEY (IdAula) REFERENCES Aulas(IdAula)
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Estudiantes')
    BEGIN
        CREATE TABLE Estudiantes (
            IdEstudiante INT PRIMARY KEY IDENTITY(1,1),
            Nombre VARCHAR(100) NOT NULL,
            Apellido VARCHAR(100) NOT NULL,
            FechaNacimiento DATE NOT NULL,
            Email VARCHAR(100) NOT NULL UNIQUE
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Matriculas')
    BEGIN
        CREATE TABLE Matriculas (
            IdMatricula INT PRIMARY KEY IDENTITY(1,1),
            IdEstudiante INT NOT NULL,
            IdCurso INT NOT NULL,
            FechaMatricula DATE NOT NULL DEFAULT GETDATE(),
            FOREIGN KEY (IdEstudiante) REFERENCES Estudiantes(IdEstudiante),
            FOREIGN KEY (IdCurso) REFERENCES Cursos(IdCurso)
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Calificaciones')
    BEGIN
        CREATE TABLE Calificaciones (
            IdCalificacion INT PRIMARY KEY IDENTITY(1,1),
            IdMatricula INT NOT NULL,
            Nota DECIMAL(3,2) NOT NULL CHECK (Nota>=0 AND Nota<=5),
            FechaCalificacion DATE NOT NULL DEFAULT GETDATE(),
            FOREIGN KEY (IdMatricula) REFERENCES Matriculas(IdMatricula)
        );
    END;

    -- Insertar 10 registros por tabla
    IF NOT EXISTS (SELECT 1 FROM Departamentos)
    BEGIN
        INSERT INTO Departamentos (NombreDepartamento, Edificio) VALUES
        ('Matemáticas','Edificio A'),
        ('Física','Edificio B'),
        ('Literatura','Edificio C'),
        ('Historia','Edificio D'),
        ('Biología','Edificio E'),
        ('Química','Edificio F'),
        ('Arte','Edificio G'),
        ('Música','Edificio H'),
        ('Informática','Edificio I'),
        ('Filosofía','Edificio J');
    END;

    IF NOT EXISTS (SELECT 1 FROM Profesores)
    BEGIN
        INSERT INTO Profesores (NombreProfesor, IdDepartamento, Email) VALUES
        ('Juan Pérez',1,'juanp@universidad.com'),
        ('María Gómez',2,'mariag@universidad.com'),
        ('Carlos Rodríguez',3,'carlosr@universidad.com'),
        ('Ana Torres',4,'anat@universidad.com'),
        ('Luis Sánchez',5,'luiss@universidad.com'),
        ('Laura Díaz',6,'laurad@universidad.com'),
        ('Pedro Morales',7,'pedrom@universidad.com'),
        ('Sofía Ramírez',8,'sofiar@universidad.com'),
        ('Andrés Herrera',9,'andresh@universidad.com'),
        ('Claudia Castro',10,'claudiac@universidad.com');
    END;

    IF NOT EXISTS (SELECT 1 FROM Aulas)
    BEGIN
        INSERT INTO Aulas (NumeroAula, Capacidad, Edificio) VALUES
        ('A101',30,'Edificio A'),
        ('B102',25,'Edificio B'),
        ('C103',40,'Edificio C'),
        ('D104',35,'Edificio D'),
        ('E105',20,'Edificio E'),
        ('F106',25,'Edificio F'),
        ('G107',30,'Edificio G'),
        ('H108',28,'Edificio H'),
        ('I109',32,'Edificio I'),
        ('J110',26,'Edificio J');
    END;

    IF NOT EXISTS (SELECT 1 FROM Cursos)
    BEGIN
        INSERT INTO Cursos (NombreCurso, IdDepartamento, IdProfesor, IdAula, Creditos) VALUES
        ('Álgebra',1,1,1,4),
        ('Física I',2,2,2,4),
        ('Literatura Española',3,3,3,3),
        ('Historia Universal',4,4,4,3),
        ('Biología General',5,5,5,4),
        ('Química Orgánica',6,6,6,4),
        ('Pintura',7,7,7,2),
        ('Música Coral',8,8,8,2),
        ('Programación Básica',9,9,9,3),
        ('Filosofía Moderna',10,10,10,3);
    END;

    IF NOT EXISTS (SELECT 1 FROM Estudiantes)
    BEGIN
        INSERT INTO Estudiantes (Nombre, Apellido, FechaNacimiento, Email) VALUES
        ('Juan','López','2005-03-12','juanl@estudiante.com'),
        ('María','Torres','2004-07-22','mariat@estudiante.com'),
        ('Carlos','Gómez','2005-11-05','carlosg@estudiante.com'),
        ('Ana','Ruiz','2004-01-15','anar@estudiante.com'),
        ('Luis','Fernández','2005-06-18','luisf@estudiante.com'),
        ('Laura','Sánchez','2004-09-20','lauras@estudiante.com'),
        ('Pedro','Díaz','2005-02-10','pedrod@estudiante.com'),
        ('Sofía','Herrera','2004-12-01','sofiah@estudiante.com'),
        ('Andrés','Morales','2005-08-25','andresm@estudiante.com'),
        ('Claudia','Ramírez','2004-05-30','claudiar@estudiante.com');
    END;

    IF NOT EXISTS (SELECT 1 FROM Matriculas)
    BEGIN
        INSERT INTO Matriculas (IdEstudiante, IdCurso, FechaMatricula) VALUES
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

    IF NOT EXISTS (SELECT 1 FROM Calificaciones)
    BEGIN
        INSERT INTO Calificaciones (IdMatricula, Nota, FechaCalificacion) VALUES
        (1,4.5,'2025-09-15'),
        (2,3.8,'2025-09-16'),
        (3,4.2,'2025-09-17'),
        (4,3.9,'2025-09-18'),
        (5,4.7,'2025-09-19'),
        (6,3.5,'2025-09-20'),
        (7,4.0,'2025-09-21'),
        (8,4.1,'2025-09-22'),
        (9,3.6,'2025-09-23'),
        (10,4.8,'2025-09-24');
    END;

EXEC sp_CrearUniversidadDB;

