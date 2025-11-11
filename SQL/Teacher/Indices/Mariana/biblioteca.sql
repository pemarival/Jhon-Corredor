CREATE DATABASE BibliotecaDB;
USE BibliotecaDB;

CREATE TABLE Categorias (
    IdCategoria INT PRIMARY KEY IDENTITY(1,1),
    NombreCategoria VARCHAR(100)
);

CREATE TABLE Autores (
    IdAutor INT PRIMARY KEY IDENTITY(1,1),
    NombreAutor VARCHAR(100),
    Nacionalidad VARCHAR(50)
);

CREATE TABLE Libros (
    IdLibro INT PRIMARY KEY IDENTITY(1,1),
    Titulo VARCHAR(200),
    IdAutor INT,
    IdCategoria INT,
    FechaPublicacion DATE,
    ISBN VARCHAR(20),
    FOREIGN KEY (IdAutor) REFERENCES Autores(IdAutor),
    FOREIGN KEY (IdCategoria) REFERENCES Categorias(IdCategoria)
);

-- Tabla: Usuarios
CREATE TABLE Usuarios (
    IdUsuario INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(100),
    Correo VARCHAR(100),
    Telefono VARCHAR(20)
);

-- Tabla: Empleados
CREATE TABLE Empleados (
    IdEmpleado INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(100),
    Cargo VARCHAR(50)
);

-- Tabla: Sucursales
CREATE TABLE Sucursales (
    IdSucursal INT PRIMARY KEY IDENTITY(1,1),
    NombreSucursal VARCHAR(100),
    Direccion VARCHAR(255)
);

-- Tabla: Préstamos
CREATE TABLE Prestamos (
    IdPrestamo INT PRIMARY KEY IDENTITY(1,1),
    IdLibro INT,
    IdUsuario INT,
    IdEmpleado INT,
    IdSucursal INT,
    FechaPrestamo DATE,
    FechaDevolucion DATE,
    FOREIGN KEY (IdLibro) REFERENCES Libros(IdLibro),
    FOREIGN KEY (IdUsuario) REFERENCES Usuarios(IdUsuario),
    FOREIGN KEY (IdEmpleado) REFERENCES Empleados(IdEmpleado),
    FOREIGN KEY (IdSucursal) REFERENCES Sucursales(IdSucursal)
);

-- Insertar datos en Categorías (10 registros)
INSERT INTO Categorias (NombreCategoria) VALUES
('Ficción'),
('No Ficción'),
('Ciencia'),
('Historia'),
('Arte'),
('Tecnología'),
('Psicología'),
('Filosofía'),
('Biografía'),
('Literatura Infantil');

-- Insertar datos en Autores (10 registros)
INSERT INTO Autores (NombreAutor, Nacionalidad) VALUES
('Gabriel García Márquez', 'Colombiana'),
('Isabel Allende', 'Chilena'),
('Stephen Hawking', 'Británica'),
('Yuval Noah Harari', 'Israelí'),
('Frida Kahlo', 'Mexicana'),
('Bill Gates', 'Estadounidense'),
('Sigmund Freud', 'Austríaco'),
('Friedrich Nietzsche', 'Alemán'),
('Michelle Obama', 'Estadounidense'),
('J.K. Rowling', 'Británica');

-- Insertar datos en Libros (10 registros)
INSERT INTO Libros (Titulo, IdAutor, IdCategoria, FechaPublicacion, ISBN) VALUES
('Cien años de soledad', 1, 1, '1967-06-05', '978-3-16-148410-0'),
('La casa de los espíritus', 2, 1, '1982-01-01', '978-1-40-289462-6'),
('Breve historia del tiempo', 3, 1, '1988-03-01', '978-0-553-17521-4'),
('Sapiens', 4, 3, '2011-01-01', '978-0-06-231609-7'),
('Frida Kahlo: Una biografía', 5, 9, '1993-09-01', '978-0-06-093342-6'),
('El camino hacia el futuro', 6, 6, '1995-11-01', '978-0-06-097625-5'),
('Interpretación de los sueños', 7, 7, '1899-11-01', '978-0-14-243759-3'),
('Así habló Zaratustra', 8, 8, '1883-11-01', '978-0-19-283377-3'),
('Becoming', 9, 9, '2018-11-13', '978-1-5247-6319-8'),
('Harry Potter y la piedra filosofal', 10, 10, '1997-06-26', '978-0-7475-3269-9');

-- Insertar datos en Usuarios (10 registros)
INSERT INTO Usuarios (Nombre, Correo, Telefono) VALUES
('Luis Pérez', 'luis.perez@email.com', '555-1234'),
('Marta Gómez', 'marta.gomez@email.com', '555-2345'),
('Carlos Ruiz', 'carlos.ruiz@email.com', '555-3456'),
('Ana Torres', 'ana.torres@email.com', '555-4567'),
('Diego Méndez', 'diego.mendez@email.com', '555-5678'),
('Laura Castro', 'laura.castro@email.com', '555-6789'),
('Pedro Flores', 'pedro.flores@email.com', '555-7890'),
('Sofía Vargas', 'sofia.vargas@email.com', '555-8901'),
('Jorge Molina', 'jorge.molina@email.com', '555-9012'),
('Elena Reyes', 'elena.reyes@email.com', '555-0123');

-- Insertar datos en Empleados (10 registros)
INSERT INTO Empleados (Nombre, Cargo) VALUES
('Juan Pérez', 'Bibliotecario'),
('Ana López', 'Auxiliar'),
('Carlos Martínez', 'Encargado de préstamos'),
('Laura Gómez', 'Gerente'),
('Pedro Sánchez', 'Recepcionista'),
('María Fernández', 'Catalogadora'),
('Luis Ramírez', 'Supervisor'),
('Sofía Morales', 'Asistente'),
('Jorge Castillo', 'Mantenimiento'),
('Elena Díaz', 'Directora');

-- Insertar datos en Sucursales (10 registros)
INSERT INTO Sucursales (NombreSucursal, Direccion) VALUES
('Central', 'Av. Principal 123'),
('Norte', 'Calle Norte 456'),
('Sur', 'Calle Sur 789'),
('Este', 'Av. Este 101'),
('Oeste', 'Av. Oeste 202'),
('Centro', 'Plaza Central 303'),
('Uptown', 'Zona Uptown 404'),
('Downtown', 'Zona Downtown 505'),
('Suburbios', 'Barrio Suburbio 606'),
('Riverside', 'Río 707');

-- Insertar datos en Préstamos (10 registros)
INSERT INTO Prestamos (IdLibro, IdUsuario, IdEmpleado, IdSucursal, FechaPrestamo, FechaDevolucion) VALUES
(1, 1, 1, 1, '2025-09-01', '2025-09-15'),
(2, 2, 2, 2, '2025-09-02', '2025-09-16'),
(3, 3, 3, 3, '2025-09-03', '2025-09-17'),
(4, 4, 4, 4, '2025-09-04', '2025-09-18'),
(5, 5, 5, 5, '2025-09-05', '2025-09-19'),
(6, 6, 6, 6, '2025-09-06', '2025-09-20'),
(7, 7, 7, 7, '2025-09-07', '2025-09-21'),
(8, 8, 8, 8, '2025-09-08', '2025-09-22'),
(9, 9, 9, 9, '2025-09-09', '2025-09-23'),
(10, 10, 10, 10, '2025-09-10', '2025-09-24');

-- Crear índices
CREATE INDEX I_Autores_Nacionalidad --busca la nacionalidad de los autores
ON Autores(Nacionalidad);

CREATE INDEX I_Libros_Autor -- busca el id de los autores de los lbros
ON Libros(IdAutor);

CREATE INDEX I_Libros_Categoria --busca el id de la categoria de los libros
ON Libros(IdCategoria);

CREATE INDEX I_Usuarios_Correo --busca el correo de los usuarios, duplicados, loggings
ON Usuarios(Correo);

CREATE INDEX I_Prestamos_Usuario_Libro --busca el id del usuario y el id del libro
ON Prestamos(IdUsuario, IdLibro);
