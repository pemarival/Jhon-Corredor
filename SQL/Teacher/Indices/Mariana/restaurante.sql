CREATE DATABASE RestauranteDB;
USE RestauranteDB;

CREATE TABLE Clientes (
    IdCliente INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(100),
    Telefono VARCHAR(20),
    Email VARCHAR(100)
);

CREATE TABLE Mesas (
    IdMesa INT PRIMARY KEY IDENTITY(1,1),
    NumeroMesa INT UNIQUE,
    Capacidad INT
);

CREATE TABLE Empleados (
    IdEmpleado INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(100),
    Cargo VARCHAR(50),
    FechaIngreso DATE
);

CREATE TABLE CategoriasPlatos (
    IdCategoria INT PRIMARY KEY IDENTITY(1,1),
    NombreCategoria VARCHAR(50)
);

CREATE TABLE Platos (
    IdPlato INT PRIMARY KEY IDENTITY(1,1),
    NombrePlato VARCHAR(100),
    Precio DECIMAL(7,2),
    IdCategoria INT,
    FOREIGN KEY (IdCategoria) REFERENCES CategoriasPlatos(IdCategoria)
);

CREATE TABLE Pedidos (
    IdPedido INT PRIMARY KEY IDENTITY(1,1),
    IdCliente INT,
    IdMesa INT,
    IdEmpleado INT,
    FechaPedido DATETIME,
    FOREIGN KEY (IdCliente) REFERENCES Clientes(IdCliente),
    FOREIGN KEY (IdMesa) REFERENCES Mesas(IdMesa),
    FOREIGN KEY (IdEmpleado) REFERENCES Empleados(IdEmpleado)
);

CREATE TABLE Facturas (
    IdFactura INT PRIMARY KEY IDENTITY(1,1),
    IdPedido INT,
    Total DECIMAL(10,2),
    FechaFactura DATE,
    FOREIGN KEY (IdPedido) REFERENCES Pedidos(IdPedido)
);

INSERT INTO Clientes (Nombre, Telefono, Email) VALUES
('Ana Torres', '555-1234', 'ana.torres@mail.com'),
('Luis Fernandez', '555-5678', 'luis.fernandez@mail.com'),
('Marta Ramirez', '555-9012', 'marta.ramirez@mail.com'),
('Carlos Gomez', '555-3456', 'carlos.gomez@mail.com'),
('Sofia Martinez', '555-7890', 'sofia.martinez@mail.com'),
('Jorge Alvarez', '555-2345', 'jorge.alvarez@mail.com'),
('Elena Sanchez', '555-6789', 'elena.sanchez@mail.com'),
('Ricardo Diaz', '555-0123', 'ricardo.diaz@mail.com'),
('Patricia Castillo', '555-4567', 'patricia.castillo@mail.com'),
('Fernando Lopez', '555-8901', 'fernando.lopez@mail.com');

INSERT INTO Mesas (NumeroMesa, Capacidad) VALUES
(1, 4),
(2, 2),
(3, 6),
(4, 4),
(5, 8),
(6, 2),
(7, 4),
(8, 6),
(9, 2),
(10, 4);

INSERT INTO Empleados (Nombre, Cargo, FechaIngreso) VALUES
('Juan Perez', 'Cocinero', '2020-01-10'),
('Laura Morales', 'Mesera', '2019-05-15'),
('Pedro Sanchez', 'Cajero', '2021-03-20'),
('Ana Gomez', 'Gerente', '2018-07-30'),
('Luis Ramirez', 'Mesero', '2022-02-12'),
('Marta Torres', 'Cocinera', '2020-11-01'),
('Carlos Ruiz', 'Barista', '2019-09-18'),
('Sofia Fernandez', 'Mesera', '2021-08-25'),
('Jorge Martinez', 'Cajero', '2022-01-05'),
('Elena Diaz', 'Limpieza', '2017-04-22');

INSERT INTO CategoriasPlatos (NombreCategoria) VALUES
('Entradas'),
('Platos Fuertes'),
('Postres'),
('Bebidas'),
('Ensaladas'),
('Sopas'),
('Carnes'),
('Pescados'),
('Vegetariano'),
('Especiales');

INSERT INTO Platos (NombrePlato, Precio, IdCategoria) VALUES
('Ceviche', 8.50, 1),
('Lomo Saltado', 15.00, 2),
('Tiramisu', 6.00, 3),
('Limonada', 3.00, 4),
('Ensalada Cesar', 7.50, 5),
('Sopa de Pollo', 6.50, 6),
('Bistec a la Parrilla', 18.00, 7),
('Pescado a la Plancha', 16.00, 8),
('Hamburguesa Vegetariana', 12.00, 9),
('Paella Especial', 20.00, 10);

INSERT INTO Pedidos (IdCliente, IdMesa, IdEmpleado, FechaPedido) VALUES
(1, 1, 2, '2024-09-01 19:00'),
(2, 2, 5, '2024-09-01 19:15'),
(3, 3, 8, '2024-09-01 20:00'),
(4, 4, 2, '2024-09-02 18:30'),
(5, 5, 5, '2024-09-02 19:00'),
(6, 6, 8, '2024-09-03 20:00'),
(7, 7, 2, '2024-09-03 19:45'),
(8, 8, 5, '2024-09-04 20:15'),
(9, 9, 8, '2024-09-04 19:30'),
(10, 10, 2, '2024-09-05 18:00');

INSERT INTO Facturas (IdPedido, Total, FechaFactura) VALUES
(1, 25.00, '2024-09-01'),
(2, 30.00, '2024-09-01'),
(3, 45.50, '2024-09-01'),
(4, 22.00, '2024-09-02'),
(5, 27.50, '2024-09-02'),
(6, 40.00, '2024-09-03'),
(7, 35.00, '2024-09-03'),
(8, 50.00, '2024-09-04'),
(9, 28.00, '2024-09-04'),
(10, 18.50, '2024-09-05');

CREATE INDEX I_Clientes_Email --busca el email de los clientes
ON Clientes(Email);

CREATE INDEX I_Empleados_Cargo --busca el cargo de los empleados
ON Empleados(Cargo);

CREATE INDEX I_Pedidos_Fecha --busca la fecha del pedido en pedidos
ON Pedidos(FechaPedido);

CREATE INDEX I_Platos_Categoria --busca el id de la categoria en los platos
ON Platos(IdCategoria);

CREATE INDEX I_Facturas_Fecha --busca la fecha de factura en las facturas
ON Facturas(FechaFactura);
