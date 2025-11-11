CREATE OR ALTER PROCEDURE sp_CrearGestionProyectosDB
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'GestionProyectosDB')
    BEGIN
        EXEC('CREATE DATABASE GestionProyectosDB');
    END;

    USE GestionProyectosDB;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Clientes')
    BEGIN
        CREATE TABLE Clientes (
            IdCliente INT PRIMARY KEY IDENTITY(1,1),
            Nombre VARCHAR(100),
            Correo VARCHAR(100) UNIQUE,
            Telefono VARCHAR(20)
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Departamentos')
    BEGIN
        CREATE TABLE Departamentos (
            IdDepartamento INT PRIMARY KEY IDENTITY(1,1),
            NombreDepartamento VARCHAR(100) UNIQUE
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Empleados')
    BEGIN
        CREATE TABLE Empleados (
            IdEmpleado INT PRIMARY KEY IDENTITY(1,1),
            Nombre VARCHAR(100),
            Cargo VARCHAR(50),
            IdDepartamento INT,
            FOREIGN KEY (IdDepartamento) REFERENCES Departamentos(IdDepartamento)
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Proyectos')
    BEGIN
        CREATE TABLE Proyectos (
            IdProyecto INT PRIMARY KEY IDENTITY(1,1),
            NombreProyecto VARCHAR(100),
            IdCliente INT,
            FechaInicio DATE,
            FechaFin DATE,
            Presupuesto DECIMAL(15,2),
            FOREIGN KEY (IdCliente) REFERENCES Clientes(IdCliente)
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'EstadosTarea')
    BEGIN
        CREATE TABLE EstadosTarea (
            IdEstado INT PRIMARY KEY IDENTITY(1,1),
            NombreEstado VARCHAR(50) UNIQUE
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Tareas')
    BEGIN
        CREATE TABLE Tareas (
            IdTarea INT PRIMARY KEY IDENTITY(1,1),
            IdProyecto INT,
            Descripcion VARCHAR(255),
            FechaInicio DATE,
            FechaFin DATE,
            IdEstado INT,
            FOREIGN KEY (IdProyecto) REFERENCES Proyectos(IdProyecto),
            FOREIGN KEY (IdEstado) REFERENCES EstadosTarea(IdEstado)
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Asignaciones')
    BEGIN
        CREATE TABLE Asignaciones (
            IdAsignacion INT PRIMARY KEY IDENTITY(1,1),
            IdTarea INT,
            IdEmpleado INT,
            FechaAsignacion DATE,
            FOREIGN KEY (IdTarea) REFERENCES Tareas(IdTarea),
            FOREIGN KEY (IdEmpleado) REFERENCES Empleados(IdEmpleado)
        );
    END;

    IF NOT EXISTS (SELECT 1 FROM Clientes)
    BEGIN
        INSERT INTO Clientes (Nombre, Correo, Telefono) VALUES
        ('Empresa Alfa','contacto@alfa.com','3101111111'),
        ('Empresa Beta','contacto@beta.com','3102222222'),
        ('Empresa Gamma','contacto@gamma.com','3103333333'),
        ('Empresa Delta','contacto@delta.com','3104444444'),
        ('Empresa Epsilon','contacto@epsilon.com','3105555555'),
        ('Empresa Zeta','contacto@zeta.com','3106666666'),
        ('Empresa Eta','contacto@eta.com','3107777777'),
        ('Empresa Theta','contacto@theta.com','3108888888'),
        ('Empresa Iota','contacto@iota.com','3109999999'),
        ('Empresa Kappa','contacto@kappa.com','3110000000');
    END;

    IF NOT EXISTS (SELECT 1 FROM Departamentos)
    BEGIN
        INSERT INTO Departamentos (NombreDepartamento) VALUES
        ('Desarrollo'),('Marketing'),('Ventas'),('Recursos Humanos'),
        ('Finanzas'),('Soporte Técnico'),('Operaciones'),
        ('Investigación'),('Producción'),('Logística');
    END;

    IF NOT EXISTS (SELECT 1 FROM Empleados)
    BEGIN
        INSERT INTO Empleados (Nombre, Cargo, IdDepartamento) VALUES
        ('Ana Torres','Desarrolladora',1),
        ('Carlos Gómez','Analista',1),
        ('Laura Méndez','Gerente de Marketing',2),
        ('Pedro Sánchez','Ejecutivo de Ventas',3),
        ('María López','Reclutadora',4),
        ('Luis Rodríguez','Contador',5),
        ('Sofía Vargas','Soporte Técnico',6),
        ('Andrés Ramírez','Coordinador Operaciones',7),
        ('Ricardo Silva','Investigador',8),
        ('Claudia Fernández','Supervisora Producción',9);
    END;

    IF NOT EXISTS (SELECT 1 FROM Proyectos)
    BEGIN
        INSERT INTO Proyectos (NombreProyecto, IdCliente, FechaInicio, FechaFin, Presupuesto) VALUES
        ('Sistema de Facturación',1,'2024-01-01','2024-06-30',50000),
        ('App Móvil',2,'2024-02-01','2024-07-31',80000),
        ('Campaña Publicitaria',3,'2024-03-01','2024-08-15',30000),
        ('CRM Empresarial',4,'2024-04-01','2024-09-30',120000),
        ('Portal Web',5,'2024-05-01','2024-10-31',45000),
        ('Optimización Procesos',6,'2024-06-01','2024-11-30',60000),
        ('Estudio de Mercado',7,'2024-07-01','2024-12-15',25000),
        ('Automatización Producción',8,'2024-08-01','2025-01-31',95000),
        ('Soporte Integral',9,'2024-09-01','2025-02-28',40000),
        ('Migración Servidores',10,'2024-10-01','2025-03-31',70000);
    END;

    IF NOT EXISTS (SELECT 1 FROM EstadosTarea)
    BEGIN
        INSERT INTO EstadosTarea (NombreEstado) VALUES
        ('Pendiente'),('En Progreso'),('Completada'),('Bloqueada'),
        ('Cancelada'),('Revisada'),('Planificada'),('Asignada'),
        ('En Pruebas'),('Finalizada');
    END;

    IF NOT EXISTS (SELECT 1 FROM Tareas)
    BEGIN
        INSERT INTO Tareas (IdProyecto, Descripcion, FechaInicio, FechaFin, IdEstado) VALUES
        (1,'Análisis de Requerimientos','2024-01-01','2024-01-15',2),
        (1,'Diseño del Sistema','2024-01-16','2024-02-15',2),
        (2,'Desarrollo Backend','2024-02-01','2024-03-15',2),
        (2,'Desarrollo Frontend','2024-03-16','2024-05-01',2),
        (3,'Diseño Campaña','2024-03-01','2024-04-01',2),
        (4,'Implementación CRM','2024-04-01','2024-07-01',2),
        (5,'Maquetación Web','2024-05-01','2024-06-15',2),
        (6,'Optimización Procesos Financieros','2024-06-01','2024-07-30',2),
        (7,'Estudio Competencia','2024-07-01','2024-08-15',2),
        (8,'Automatización Planta','2024-08-01','2024-12-31',2);
    END;

    IF NOT EXISTS (SELECT 1 FROM Asignaciones)
    BEGIN
        INSERT INTO Asignaciones (IdTarea, IdEmpleado, FechaAsignacion) VALUES
        (1,1,'2024-01-01'),
        (2,2,'2024-01-16'),
        (3,3,'2024-02-01'),
        (4,4,'2024-03-16'),
        (5,5,'2024-03-01'),
        (6,6,'2024-04-01'),
        (7,7,'2024-05-01'),
        (8,8,'2024-06-01'),
        (9,9,'2024-07-01'),
        (10,10,'2024-08-01');
    END;

EXEC sp_CrearGestionProyectosDB;

