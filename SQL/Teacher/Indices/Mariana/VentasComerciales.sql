CREATE DATABASE VentasComercialesDB;
USE VentasComercialesDB;

CREATE TABLE Sucursales (
    IdSucursal INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(100),
    Ciudad VARCHAR(50)
);

CREATE TABLE Empleados (
    IdEmpleado INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(100),
    Cargo VARCHAR(50),
    SucursalID INT,
    FOREIGN KEY (SucursalID) REFERENCES Sucursales(IdSucursal)
);

CREATE TABLE Clientes (
    IdCliente INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(100),
    Correo VARCHAR(100),
    Telefono VARCHAR(20)
);

CREATE TABLE CategoriasProducto (
    IdCategoria INT PRIMARY KEY IDENTITY(1,1),
    NombreCategoria VARCHAR(100)
);

CREATE TABLE Productos (
    IdProducto INT PRIMARY KEY IDENTITY(1,1),
    NombreProducto VARCHAR(100),
    Precio DECIMAL(10,2),
    IdCategoria INT,
    FOREIGN KEY (IdCategoria) REFERENCES CategoriasProducto(IdCategoria)
);

CREATE TABLE Ventas (
    IdVenta INT PRIMARY KEY IDENTITY(1,1),
    Fecha DATE NOT NULL,
    IdCliente INT,
    IdEmpleado INT,
    MetodoPago VARCHAR(50),
    Total DECIMAL(10,2),
    FOREIGN KEY (IdCliente) REFERENCES Clientes(IdCliente),
    FOREIGN KEY (IdEmpleado) REFERENCES Empleados(IdEmpleado)
);

CREATE TABLE DetallesVenta (
    IdDetalle INT PRIMARY KEY IDENTITY(1,1),
    IdVenta INT,
    IdProducto INT,
    Cantidad INT,
    PrecioUnitario DECIMAL(10,2),
    Subtotal AS (Cantidad * PrecioUnitario) PERSISTED,
    FOREIGN KEY (IdVenta) REFERENCES Ventas(IdVenta),
    FOREIGN KEY (IdProducto) REFERENCES Productos(IdProducto)
);

INSERT INTO Sucursales (Nombre, Ciudad) VALUES
('Sucursal Centro', 'Ciudad A'),
('Sucursal Norte', 'Ciudad B'),
('Sucursal Sur', 'Ciudad C');

INSERT INTO Empleados (Nombre, Cargo, SucursalID) VALUES
('Luis García', 'Vendedor', 1),
('Ana Pérez', 'Vendedor', 2),
('Carlos Rojas', 'Cajero', 3),
('Laura Medina', 'Administrador', 1),
('Pedro Díaz', 'Vendedor', 2);

INSERT INTO Clientes (Nombre, Correo, Telefono) VALUES
('Cliente A', 'a@email.com', '1111'),
('Cliente B', 'b@email.com', '2222'),
('Cliente C', 'c@email.com', '3333'),
('Cliente D', 'd@email.com', '4444'),
('Cliente E', 'e@email.com', '5555');

INSERT INTO CategoriasProducto (NombreCategoria) VALUES
('Electrónica'),
('Hogar'),
('Ropa'),
('Alimentos');

INSERT INTO Productos (NombreProducto, Precio, IdCategoria) VALUES
('Televisor', 500.00, 1),
('Licuadora', 80.00, 2),
('Camisa', 30.00, 3),
('Laptop', 1000.00, 1),
('Silla', 120.00, 2),
('Zapatos', 60.00, 3),
('Pan', 2.00, 4),
('Leche', 1.50, 4);

INSERT INTO Ventas (Fecha, IdCliente, IdEmpleado, MetodoPago, Total) VALUES
('2025-09-01', 1, 1, 'Efectivo', 560.00),
('2025-09-02', 2, 2, 'Tarjeta', 80.00),
('2025-09-03', 3, 3, 'Transferencia', 1010.00);

INSERT INTO DetallesVenta (IdVenta, IdProducto, Cantidad, PrecioUnitario) VALUES
(1, 1, 1, 500.00),
(1, 3, 2, 30.00),
(2, 2, 1, 80.00),
(3, 4, 1, 1000.00),
(3, 7, 5, 2.00);


CREATE INDEX IX_Clientes_Correo --muestra el correo de los clientes
ON Clientes(Correo);

CREATE INDEX IX_Productos_Categoria --muestra el id de las categorias de los productos
ON Productos(IdCategoria);

CREATE INDEX IX_Ventas_Fecha --muestra la fecha de las ventas
ON Ventas(Fecha);

CREATE INDEX IX_Ventas_Empleado --muestra el id del empleado en las ventas
ON Ventas(IdEmpleado);

CREATE INDEX IX_DetallesVenta_Venta_Producto --muestra el id de la venta y el id del producto de los detalles
ON DetallesVenta(IdVenta, IdProducto);

