CREATE OR ALTER PROCEDURE sp_CrearVentasComercialesDB
AS
BEGIN
    SET NOCOUNT ON;

    -- Crear base de datos si no existe
    IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'VentasComercialesDB')
    BEGIN
        EXEC('CREATE DATABASE VentasComercialesDB');
    END;

    USE VentasComercialesDB;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Sucursales')
    BEGIN
        CREATE TABLE Sucursales (
            IdSucursal INT PRIMARY KEY IDENTITY(1,1),
            Nombre VARCHAR(100) NOT NULL UNIQUE,
            Ciudad VARCHAR(50) NOT NULL
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Empleados')
    BEGIN
        CREATE TABLE Empleados (
            IdEmpleado INT PRIMARY KEY IDENTITY(1,1),
            Nombre VARCHAR(100) NOT NULL,
            Cargo VARCHAR(50) NOT NULL,
            SucursalID INT NOT NULL,
            FOREIGN KEY (SucursalID) REFERENCES Sucursales(IdSucursal)
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Clientes')
    BEGIN
        CREATE TABLE Clientes (
            IdCliente INT PRIMARY KEY IDENTITY(1,1),
            Nombre VARCHAR(100) NOT NULL,
            Correo VARCHAR(100) NOT NULL UNIQUE,
            Telefono VARCHAR(20) NULL
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'CategoriasProducto')
    BEGIN
        CREATE TABLE CategoriasProducto (
            IdCategoria INT PRIMARY KEY IDENTITY(1,1),
            NombreCategoria VARCHAR(100) NOT NULL UNIQUE
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Productos')
    BEGIN
        CREATE TABLE Productos (
            IdProducto INT PRIMARY KEY IDENTITY(1,1),
            NombreProducto VARCHAR(100) NOT NULL,
            Precio DECIMAL(10,2) NOT NULL CHECK (Precio>0),
            IdCategoria INT NOT NULL,
            FOREIGN KEY (IdCategoria) REFERENCES CategoriasProducto(IdCategoria)
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Ventas')
    BEGIN
        CREATE TABLE Ventas (
            IdVenta INT PRIMARY KEY IDENTITY(1,1),
            Fecha DATE NOT NULL DEFAULT GETDATE(),
            IdCliente INT NOT NULL,
            IdEmpleado INT NOT NULL,
            MetodoPago VARCHAR(50) NOT NULL,
            Total DECIMAL(10,2) NOT NULL CHECK (Total>=0),
            FOREIGN KEY (IdCliente) REFERENCES Clientes(IdCliente),
            FOREIGN KEY (IdEmpleado) REFERENCES Empleados(IdEmpleado)
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'DetallesVenta')
    BEGIN
        CREATE TABLE DetallesVenta (
            IdDetalle INT PRIMARY KEY IDENTITY(1,1),
            IdVenta INT NOT NULL,
            IdProducto INT NOT NULL,
            Cantidad INT NOT NULL CHECK (Cantidad>0),
            PrecioUnitario DECIMAL(10,2) NOT NULL CHECK (PrecioUnitario>0),
            Subtotal AS (Cantidad * PrecioUnitario) PERSISTED,
            FOREIGN KEY (IdVenta) REFERENCES Ventas(IdVenta),
            FOREIGN KEY (IdProducto) REFERENCES Productos(IdProducto)
        );
    END;

    IF NOT EXISTS (SELECT 1 FROM Sucursales)
    BEGIN
        INSERT INTO Sucursales (Nombre, Ciudad) VALUES
        ('Central','Bogotá'),
        ('Norte','Medellín'),
        ('Sur','Cali'),
        ('Oriente','Barranquilla'),
        ('Occidente','Cartagena'),
        ('Centro','Bucaramanga'),
        ('Universitaria','Manizales'),
        ('Industrial','Pereira'),
        ('Rural','Tunja'),
        ('Virtual','Online');
    END;

    IF NOT EXISTS (SELECT 1 FROM Empleados)
    BEGIN
        INSERT INTO Empleados (Nombre, Cargo, SucursalID) VALUES
        ('Juan Pérez','Vendedor',1),
        ('María Gómez','Cajera',2),
        ('Carlos Ruiz','Vendedor',3),
        ('Ana Torres','Asistente',4),
        ('Luis Díaz','Vendedor',5),
        ('Laura Sánchez','Cajera',6),
        ('Pedro Morales','Vendedor',7),
        ('Sofía Herrera','Asistente',8),
        ('Andrés Ramírez','Vendedor',9),
        ('Claudia Castro','Cajera',10);
    END;

    IF NOT EXISTS (SELECT 1 FROM Clientes)
    BEGIN
        INSERT INTO Clientes (Nombre, Correo, Telefono) VALUES
        ('Juan López','juanl@gmail.com','3001111111'),
        ('María Torres','mariat@gmail.com','3002222222'),
        ('Carlos Gómez','carlosg@gmail.com','3003333333'),
        ('Ana Ruiz','anar@gmail.com','3004444444'),
        ('Luis Fernández','luisf@gmail.com','3005555555'),
        ('Laura Díaz','laurad@gmail.com','3006666666'),
        ('Pedro Díaz','pedrod@gmail.com','3007777777'),
        ('Sofía Herrera','sofiah@gmail.com','3008888888'),
        ('Andrés Morales','andresm@gmail.com','3009999999'),
        ('Claudia Ramírez','claudiar@gmail.com','3010000000');
    END;

    IF NOT EXISTS (SELECT 1 FROM CategoriasProducto)
    BEGIN
        INSERT INTO CategoriasProducto (NombreCategoria) VALUES
        ('Electrónica'),('Ropa'),('Calzado'),('Hogar'),('Deportes'),
        ('Juguetes'),('Alimentos'),('Bebidas'),('Accesorios'),('Papelería');
    END;

    IF NOT EXISTS (SELECT 1 FROM Productos)
    BEGIN
        INSERT INTO Productos (NombreProducto, Precio, IdCategoria) VALUES
        ('Televisor',1500,1),
        ('Camisa',50,2),
        ('Zapatos',80,3),
        ('Sofá',600,4),
        ('Balón',30,5),
        ('Muñeca',25,6),
        ('Arroz',10,7),
        ('Jugo',5,8),
        ('Cartera',40,9),
        ('Cuaderno',7,10);
    END;

    IF NOT EXISTS (SELECT 1 FROM Ventas)
    BEGIN
        INSERT INTO Ventas (Fecha, IdCliente, IdEmpleado, MetodoPago, Total) VALUES
        ('2025-09-01',1,1,'Efectivo',1500),
        ('2025-09-02',2,2,'Tarjeta',50),
        ('2025-09-03',3,3,'Efectivo',80),
        ('2025-09-04',4,4,'Tarjeta',600),
        ('2025-09-05',5,5,'Efectivo',30),
        ('2025-09-06',6,6,'Tarjeta',25),
        ('2025-09-07',7,7,'Efectivo',10),
        ('2025-09-08',8,8,'Tarjeta',5),
        ('2025-09-09',9,9,'Efectivo',40),
        ('2025-09-10',10,10,'Tarjeta',7);
    END;

    IF NOT EXISTS (SELECT 1 FROM DetallesVenta)
    BEGIN
        INSERT INTO DetallesVenta (IdVenta, IdProducto, Cantidad, PrecioUnitario) VALUES
        (1,1,1,1500),
        (2,2,1,50),
        (3,3,1,80),
        (4,4,1,600),
        (5,5,1,30),
        (6,6,1,25),
        (7,7,1,10),
        (8,8,1,5),
        (9,9,1,40),
        (10,10,1,7);
    END;

EXEC sp_CrearVentasComercialesDB;


