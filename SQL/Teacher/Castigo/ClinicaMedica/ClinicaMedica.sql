CREATE OR ALTER PROCEDURE sp_CrearClinicaMedica
AS
BEGIN
    SET NOCOUNT ON;


    IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'ClinicaMedicaDB')
    BEGIN
        EXEC('CREATE DATABASE ClinicaMedicaDB');
    END;


    USE ClinicaMedicaDB;


    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Especialidades')
    BEGIN
        CREATE TABLE Especialidades (
            IdEspecialidad INT PRIMARY KEY IDENTITY(1,1),
            NombreEspecialidad VARCHAR(100) NOT NULL UNIQUE
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Doctores')
    BEGIN
        CREATE TABLE Doctores (
            IdDoctor INT PRIMARY KEY IDENTITY(1,1),
            Nombre VARCHAR(100) NOT NULL,
            IdEspecialidad INT NOT NULL,
            FOREIGN KEY (IdEspecialidad) REFERENCES Especialidades(IdEspecialidad)
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Consultorios')
    BEGIN
        CREATE TABLE Consultorios (
            IdConsultorio INT PRIMARY KEY IDENTITY(1,1),
            Numero VARCHAR(10) NOT NULL UNIQUE,
            Piso INT NOT NULL CHECK (Piso > 0)
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Pacientes')
    BEGIN
        CREATE TABLE Pacientes (
            IdPaciente INT PRIMARY KEY IDENTITY(1,1),
            Nombre VARCHAR(100) NOT NULL,
            FechaNacimiento DATE NOT NULL,
            Sexo CHAR(1) NOT NULL CHECK (Sexo IN ('M','F')),
            Telefono VARCHAR(20) NULL
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Citas')
    BEGIN
        CREATE TABLE Citas (
            IdCita INT PRIMARY KEY IDENTITY(1,1),
            Fecha DATE NOT NULL DEFAULT GETDATE(),
            Hora TIME NOT NULL,
            IdPaciente INT NOT NULL,
            IdDoctor INT NOT NULL,
            IdConsultorio INT NOT NULL,
            Motivo VARCHAR(255) NOT NULL,
            FOREIGN KEY (IdPaciente) REFERENCES Pacientes(IdPaciente),
            FOREIGN KEY (IdDoctor) REFERENCES Doctores(IdDoctor),
            FOREIGN KEY (IdConsultorio) REFERENCES Consultorios(IdConsultorio)
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Tratamientos')
    BEGIN
        CREATE TABLE Tratamientos (
            IdTratamiento INT PRIMARY KEY IDENTITY(1,1),
            IdCita INT NOT NULL,
            Descripcion TEXT NOT NULL,
            Costo DECIMAL(10,2) NOT NULL CHECK (Costo >= 0),
            FOREIGN KEY (IdCita) REFERENCES Citas(IdCita)
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'RecetasMedicas')
    BEGIN
        CREATE TABLE RecetasMedicas (
            IdReceta INT PRIMARY KEY IDENTITY(1,1),
            IdCita INT NOT NULL,
            Medicamento VARCHAR(100) NOT NULL,
            Dosis VARCHAR(100) NOT NULL,
            Duracion VARCHAR(100) NOT NULL,
            FOREIGN KEY (IdCita) REFERENCES Citas(IdCita)
        );
    END;


    IF NOT EXISTS (SELECT 1 FROM Especialidades)
    BEGIN
        INSERT INTO Especialidades (NombreEspecialidad) VALUES
        ('Cardiología'), ('Pediatría'), ('Dermatología'),
        ('Neurología'), ('Ginecología'), ('Oftalmología'),
        ('Ortopedia'), ('Oncología'), ('Psiquiatría'),
        ('Medicina General');
    END;

    IF NOT EXISTS (SELECT 1 FROM Doctores)
    BEGIN
        INSERT INTO Doctores (Nombre, IdEspecialidad) VALUES
        ('Dr. Juan Pérez', 1), ('Dr. Ana López', 2), ('Dr. Carlos Ruiz', 3),
        ('Dr. Marta Gómez', 4), ('Dr. José Fernández', 5), ('Dr. Laura Ramírez', 6),
        ('Dr. Andrés Torres', 7), ('Dr. Sofía Herrera', 8), ('Dr. Miguel Castro', 9),
        ('Dr. Paula Jiménez', 10);
    END;

    IF NOT EXISTS (SELECT 1 FROM Consultorios)
    BEGIN
        INSERT INTO Consultorios (Numero, Piso) VALUES
        ('101', 1), ('102', 1), ('201', 2), ('202', 2), ('301', 3),
        ('302', 3), ('401', 4), ('402', 4), ('501', 5), ('502', 5);
    END;

    IF NOT EXISTS (SELECT 1 FROM Pacientes)
    BEGIN
        INSERT INTO Pacientes (Nombre, FechaNacimiento, Sexo, Telefono) VALUES
        ('Luis Martínez', '1980-05-10', 'M', '3001234567'),
        ('María Rodríguez', '1992-08-15', 'F', '3002345678'),
        ('Carlos Sánchez', '1985-11-20', 'M', '3003456789'),
        ('Laura Gómez', '1990-02-25', 'F', '3004567890'),
        ('Andrés López', '1975-07-30', 'M', '3005678901'),
        ('Paula Torres', '1988-09-05', 'F', '3006789012'),
        ('Felipe Herrera', '1995-12-12', 'M', '3007890123'),
        ('Claudia Díaz', '1983-03-18', 'F', '3008901234'),
        ('Jorge Ramírez', '1978-06-22', 'M', '3009012345'),
        ('Camila Castro', '1999-01-14', 'F', '3010123456');
    END;

    IF NOT EXISTS (SELECT 1 FROM Citas)
    BEGIN
        INSERT INTO Citas (Fecha, Hora, IdPaciente, IdDoctor, IdConsultorio, Motivo) VALUES
        ('2025-09-01','09:00',1,1,1,'Chequeo general'),
        ('2025-09-02','10:00',2,2,2,'Consulta pediátrica'),
        ('2025-09-03','11:00',3,3,3,'Revisión dermatológica'),
        ('2025-09-04','14:00',4,4,4,'Consulta neurológica'),
        ('2025-09-05','15:00',5,5,5,'Chequeo ginecológico'),
        ('2025-09-06','16:00',6,6,6,'Examen oftalmológico'),
        ('2025-09-07','09:30',7,7,7,'Dolor de rodilla'),
        ('2025-09-08','10:30',8,8,8,'Tratamiento oncológico'),
        ('2025-09-09','11:30',9,9,9,'Consulta psiquiátrica'),
        ('2025-09-10','12:30',10,10,10,'Revisión médica general');
    END;

    IF NOT EXISTS (SELECT 1 FROM Tratamientos)
    BEGIN
        INSERT INTO Tratamientos (IdCita, Descripcion, Costo) VALUES
        (1,'Examen de sangre',50000),(2,'Vacunación',30000),(3,'Tratamiento para acné',80000),
        (4,'Terapia neurológica',120000),(5,'Ecografía',70000),(6,'Examen de visión',40000),
        (7,'Terapia física',100000),(8,'Quimioterapia',500000),(9,'Terapia psicológica',90000),
        (10,'Control médico general',60000);
    END;

    IF NOT EXISTS (SELECT 1 FROM RecetasMedicas)
    BEGIN
        INSERT INTO RecetasMedicas (IdCita, Medicamento, Dosis, Duracion) VALUES
        (1,'Paracetamol','500mg cada 8h','5 días'),
        (2,'Amoxicilina','500mg cada 12h','7 días'),
        (3,'Crema dermatológica','Aplicar 2 veces al día','10 días'),
        (4,'Antiepiléptico','200mg al día','30 días'),
        (5,'Ácido fólico','1 tableta diaria','3 meses'),
        (6,'Gotas oftálmicas','2 gotas cada 6h','15 días'),
        (7,'Analgésico','1 tableta cada 12h','7 días'),
        (8,'Ciclo de quimioterapia','Según protocolo','6 meses'),
        (9,'Ansiolítico','1 tableta diaria','20 días'),
        (10,'Complejo vitamínico','1 tableta diaria','1 mes');
    END;
    
EXEC sp_CrearClinicaMedica;
