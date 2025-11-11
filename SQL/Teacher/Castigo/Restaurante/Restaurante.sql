CREATE OR ALTER PROCEDURE sp_CrearRestauranteDB
AS
BEGIN
    SET NOCOUNT ON;

    -- Crear base de datos si no existe
    IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'RestauranteDB')
    BEGIN
        EXEC('CREATE DATABASE RestauranteDB');
    END;

    USE RestauranteDB;

    -- Crear tablas si no existen
    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Clientes')
    BEGIN
        CREATE TABLE Clientes (
            IdCliente INT PRIMARY KEY IDENTITY(1,1),
            Nombre VARCHAR(100) NOT NULL,
            Telefono VARCHAR(20) NULL,
            Email VARCHAR(100) NOT NULL UNIQUE
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Mesas')
    BEGIN
        CREATE TABLE Mesas (
            IdMesa INT PRIMARY KEY IDENTITY(1,1),
            NumeroMesa INT NOT NULL UNIQUE,
            Capacidad INT NOT NULL CHECK (Capacidad > 0)
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Empleados')
    BEGIN
        CREATE TABLE Empleados (
            IdEmpleado INT PRIMARY KEY IDENTITY(1,1),
            Nombre VARCHAR(100) NOT NULL,
            Cargo VARCHAR(50) NOT NULL,
            FechaIngreso DATE NOT NULL DEFAULT GETDATE()
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'CategoriasPlatos')
    BEGIN
        CREATE TABLE CategoriasPlatos (
            IdCategoria INT PRIMARY KEY IDENTITY(1,1),
            NombreCategoria VARCHAR(50) NOT NULL UNIQUE
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Platos')
    BEGIN
        CREATE TABLE Platos (
            IdPlato INT PRIMARY KEY IDENTITY(1,1),
            NombrePlato VARCHAR(100) NOT NULL,
            Precio DECIMAL(7,2) NOT NULL CHECK (Precio >= 0),
            IdCategoria INT NOT NULL,
            FOREIGN KEY (IdCategoria) REFERENCES CategoriasPlatos(IdCategoria)
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Pedidos')
    BEGIN
        CREATE TABLE Pedidos (
            IdPedido INT PRIMARY KEY IDENTITY(1,1),
            IdCliente INT NOT NULL,
            IdMesa INT NOT NULL,
            IdEmpleado INT NOT NULL,
            FechaPedido DATETIME NOT NULL DEFAULT GETDATE(),
            FOREIGN KEY (IdCliente) REFERENCES Clientes(IdCliente),
            FOREIGN KEY (IdMesa) REFERENCES Mesas(IdMesa),
            FOREIGN KEY (IdEmpleado) REFERENCES Empleados(IdEmpleado)
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Facturas')
    BEGIN
        CREATE TABLE Facturas (
            IdFactura INT PRIMARY KEY IDENTITY(1,1),
            IdPedido INT NOT NULL,
            Total DECIMAL(10,2) NOT NULL CHECK (Total >= 0),
            FechaFactura DATE NOT NULL DEFAULT GETDATE(),
            FOREIGN KEY (IdPedido) REFERENCES Pedidos(IdPedido)
        );
    END;

    -- Insertar registros si no existen
    IF NOT EXISTS (SELECT 1 FROM Clientes)
    BEGIN
        INSERT INTO Clientes (Nombre, Telefono, Email) VALUES
        ('Juan Pérez','3101111111','juan@mail.com'),
        ('María Gómez','3102222222','maria@mail.com'),
        ('Carlos Rodríguez','3103333333','carlos@mail.com'),
        ('Ana Torres','3104444444','ana@mail.com'),
        ('Luis Sánchez','3105555555','luis@mail.com'),
        ('Laura Díaz','3106666666','laura@mail.com'),
        ('Pedro Morales','3107777777','pedro@mail.com'),
        ('Sofía Ramírez','3108888888','sofia@mail.com'),
        ('Andrés Herrera','3109999999','andres@mail.com'),
        ('Claudia Castro','3110000000','claudia@mail.com');
    END;

    IF NOT EXISTS (SELECT 1 FROM Mesas)
    BEGIN
        INSERT INTO Mesas (NumeroMesa, Capacidad) VALUES
        (1,4),(2,2),(3,6),(4,4),(5,2),(6,8),(7,4),(8,6),(9,2),(10,4);
    END;

    IF NOT EXISTS (SELECT 1 FROM Empleados)
    BEGIN
        INSERT INTO Empleados (Nombre, Cargo, FechaIngreso) VALUES
        ('Juan Pérez','Cocinero','2023-01-01'),
        ('María Gómez','Mesera','2023-02-01'),
        ('Carlos Rodríguez','Cajero','2023-03-01'),
        ('Ana Torres','Gerente','2023-04-01'),
        ('Luis Sánchez','Mesero','2023-05-01'),
        ('Laura Díaz','Cocinera','2023-06-01'),
        ('Pedro Morales','Mesero','2023-07-01'),
        ('Sofía Ramírez','Cajera','2023-08-01'),
        ('Andrés Herrera','Cocinero','2023-09-01'),
        ('Claudia Castro','Mesera','2023-10-01');
    END;

    IF NOT EXISTS (SELECT 1 FROM CategoriasPlatos)
    BEGIN
        INSERT INTO CategoriasPlatos (NombreCategoria) VALUES
        ('Entradas'),('Platos Fuertes'),('Postres'),('Bebidas'),('Sopas'),
        ('Ensaladas'),('Mariscos'),('Carnes'),('Vegetariano'),('Especiales');
    END;

    IF NOT EXISTS (SELECT 1 FROM Platos)
    BEGIN
        INSERT INTO Platos (NombrePlato, Precio, IdCategoria) VALUES
        ('Ensalada César',20,6),
        ('Sopa de Pollo',15,5),
        ('Filete de Res',50,8),
        ('Camarones al Ajillo',60,7),
        ('Pastel de Chocolate',25,3),
        ('Jugo Natural',10,4),
        ('Pizza Margarita',35,2),
        ('Tacos de Pollo',30,2),
        ('Helado Vainilla',15,3),
        ('Ceviche',45,7);
    END;

    IF NOT EXISTS (SELECT 1 FROM Pedidos)
    BEGIN
        INSERT INTO Pedidos (IdCliente, IdMesa, IdEmpleado, FechaPedido) VALUES
        (1,1,2,'2023-01-10'),
        (2,2,5,'2023-01-11'),
        (3,3,8,'2023-01-12'),
        (4,4,4,'2023-01-13'),
        (5,5,2,'2023-01-14'),
        (6,6,6,'2023-01-15'),
        (7,7,7,'2023-01-16'),
        (8,8,8,'2023-01-17'),
        (9,9,9,'2023-01-18'),
        (10,10,10,'2023-01-19');
    END;

    IF NOT EXISTS (SELECT 1 FROM Facturas)
    BEGIN
        INSERT INTO Facturas (IdPedido, Total, FechaFactura) VALUES
        (1,50,'2023-01-10'),
        (2,40,'2023-01-11'),
        (3,60,'2023-01-12'),
        (4,70,'2023-01-13'),
        (5,45,'2023-01-14'),
        (6,55,'2023-01-15'),
        (7,65,'2023-01-16'),
        (8,75,'2023-01-17'),
        (9,35,'2023-01-18'),
        (10,80,'2023-01-19');
    END;

EXEC sp_CrearRestauranteDB;
