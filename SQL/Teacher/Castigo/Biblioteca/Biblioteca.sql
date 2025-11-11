CREATE OR ALTER PROCEDURE sp_CrearBiblioteca
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'BibliotecaDB')
    BEGIN
        EXEC('CREATE DATABASE BibliotecaDB');
    END;

    USE BibliotecaDB;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Categorias')
    BEGIN
        CREATE TABLE Categorias (
            IdCategoria INT PRIMARY KEY IDENTITY(1,1),
            NombreCategoria VARCHAR(100) NOT NULL UNIQUE
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Autores')
    BEGIN
        CREATE TABLE Autores (
            IdAutor INT PRIMARY KEY IDENTITY(1,1),
            NombreAutor VARCHAR(100) NOT NULL,
            Nacionalidad VARCHAR(50) NOT NULL
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Libros')
    BEGIN
        CREATE TABLE Libros (
            IdLibro INT PRIMARY KEY IDENTITY(1,1),
            Titulo VARCHAR(200) NOT NULL,
            IdAutor INT NOT NULL,
            IdCategoria INT NOT NULL,
            FechaPublicacion DATE NOT NULL,
            ISBN VARCHAR(20) NOT NULL UNIQUE,
            FOREIGN KEY (IdAutor) REFERENCES Autores(IdAutor),
            FOREIGN KEY (IdCategoria) REFERENCES Categorias(IdCategoria)
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Usuarios')
    BEGIN
        CREATE TABLE Usuarios (
            IdUsuario INT PRIMARY KEY IDENTITY(1,1),
            Nombre VARCHAR(100) NOT NULL,
            Correo VARCHAR(100) NOT NULL UNIQUE,
            Telefono VARCHAR(20) NULL
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Empleados')
    BEGIN
        CREATE TABLE Empleados (
            IdEmpleado INT PRIMARY KEY IDENTITY(1,1),
            Nombre VARCHAR(100) NOT NULL,
            Cargo VARCHAR(50) NOT NULL
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Sucursales')
    BEGIN
        CREATE TABLE Sucursales (
            IdSucursal INT PRIMARY KEY IDENTITY(1,1),
            NombreSucursal VARCHAR(100) NOT NULL,
            Direccion VARCHAR(255) NOT NULL
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Prestamos')
    BEGIN
        CREATE TABLE Prestamos (
            IdPrestamo INT PRIMARY KEY IDENTITY(1,1),
            IdLibro INT NOT NULL,
            IdUsuario INT NOT NULL,
            IdEmpleado INT NOT NULL,
            IdSucursal INT NOT NULL,
            FechaPrestamo DATE NOT NULL DEFAULT GETDATE(),
            FechaDevolucion DATE NULL,
            FOREIGN KEY (IdLibro) REFERENCES Libros(IdLibro),
            FOREIGN KEY (IdUsuario) REFERENCES Usuarios(IdUsuario),
            FOREIGN KEY (IdEmpleado) REFERENCES Empleados(IdEmpleado),
            FOREIGN KEY (IdSucursal) REFERENCES Sucursales(IdSucursal)
        );
    END;

    IF NOT EXISTS (SELECT 1 FROM Categorias)
    BEGIN
        INSERT INTO Categorias (NombreCategoria) VALUES
        ('Ficción'), ('No Ficción'), ('Ciencia'),
        ('Historia'), ('Arte'), ('Tecnología'),
        ('Psicología'), ('Filosofía'), ('Biografía'),
        ('Literatura Infantil');
    END;

    IF NOT EXISTS (SELECT 1 FROM Autores)
    BEGIN
        INSERT INTO Autores (NombreAutor, Nacionalidad) VALUES
        ('Gabriel García Márquez', 'Colombiana'),
        ('Isabel Allende', 'Chilena'),
        ('Stephen Hawking', 'Británica'),
        ('Yuval Noah Harari', 'Israelí'),
        ('Frida Kahlo', 'Mexicana'),
        ('Bill Gates', 'Estadounidense'),
        ('Sigmund Freud', 'Austriaco'),
        ('Friedrich Nietzsche', 'Alemán'),
        ('Michelle Obama', 'Estadounidense'),
        ('J.K. Rowling', 'Británica');
    END;

    IF NOT EXISTS (SELECT 1 FROM Libros)
    BEGIN
        INSERT INTO Libros (Titulo, IdAutor, IdCategoria, FechaPublicacion, ISBN) VALUES
        ('Cien Años de Soledad', 1, 1, '1967-05-30', 'ISBN001'),
        ('La Casa de los Espíritus', 2, 1, '1982-08-12', 'ISBN002'),
        ('Breve Historia del Tiempo', 3, 3, '1988-04-01', 'ISBN003'),
        ('Sapiens: De Animales a Dioses', 4, 2, '2011-09-04', 'ISBN004'),
        ('El Diario de Frida Kahlo', 5, 5, '1995-10-12', 'ISBN005'),
        ('El Camino hacia el Futuro', 6, 6, '1995-01-01', 'ISBN006'),
        ('La Interpretación de los Sueños', 7, 7, '1900-11-04', 'ISBN007'),
        ('Así habló Zaratustra', 8, 8, '1883-02-01', 'ISBN008'),
        ('Mi Historia', 9, 9, '2018-11-13', 'ISBN009'),
        ('Harry Potter y la Piedra Filosofal', 10, 10, '1997-06-26', 'ISBN010');
    END;

    IF NOT EXISTS (SELECT 1 FROM Usuarios)
    BEGIN
        INSERT INTO Usuarios (Nombre, Correo, Telefono) VALUES
        ('Juan Pérez','juanp@gmail.com','3001111111'),
        ('María López','marial@gmail.com','3002222222'),
        ('Carlos Ruiz','carlosr@gmail.com','3003333333'),
        ('Ana Torres','anat@gmail.com','3004444444'),
        ('Luis Gómez','luisg@gmail.com','3005555555'),
        ('Laura Díaz','laurad@gmail.com','3006666666'),
        ('Pedro Sánchez','pedros@gmail.com','3007777777'),
        ('Camila Herrera','camilah@gmail.com','3008888888'),
        ('José Castro','josec@gmail.com','3009999999'),
        ('Paola Ramírez','paolar@gmail.com','3010000000');
    END;

    IF NOT EXISTS (SELECT 1 FROM Empleados)
    BEGIN
        INSERT INTO Empleados (Nombre, Cargo) VALUES
        ('Andrés Martínez','Bibliotecario'),
        ('Claudia Rodríguez','Asistente'),
        ('Felipe Torres','Bibliotecario'),
        ('Diana Gómez','Archivista'),
        ('Roberto Díaz','Auxiliar'),
        ('Marta Sánchez','Recepcionista'),
        ('Camilo Herrera','Digitador'),
        ('Sandra López','Catalogador'),
        ('Miguel Ramírez','Restaurador'),
        ('Paula Jiménez','Gestora Cultural');
    END;

    IF NOT EXISTS (SELECT 1 FROM Sucursales)
    BEGIN
        INSERT INTO Sucursales (NombreSucursal, Direccion) VALUES
        ('Central','Calle 10 #20-30'),
        ('Norte','Av. 5 #45-12'),
        ('Sur','Cra. 50 #30-25'),
        ('Occidente','Calle 80 #100-15'),
        ('Oriente','Av. 68 #22-40'),
        ('Centro Histórico','Plaza Mayor #1'),
        ('Universitaria','Campus Principal'),
        ('Industrial','Zona Franca'),
        ('Rural','Km 15 vía al Llano'),
        ('Virtual','Plataforma Online');
    END;

    IF NOT EXISTS (SELECT 1 FROM Prestamos)
    BEGIN
        INSERT INTO Prestamos (IdLibro, IdUsuario, IdEmpleado, IdSucursal, FechaPrestamo, FechaDevolucion) VALUES
        (1,1,1,1,'2025-09-01','2025-09-10'),
        (2,2,2,2,'2025-09-02','2025-09-11'),
        (3,3,3,3,'2025-09-03','2025-09-12'),
        (4,4,4,4,'2025-09-04','2025-09-13'),
        (5,5,5,5,'2025-09-05','2025-09-14'),
        (6,6,6,6,'2025-09-06','2025-09-15'),
        (7,7,7,7,'2025-09-07','2025-09-16'),
        (8,8,8,8,'2025-09-08','2025-09-17'),
        (9,9,9,9,'2025-09-09','2025-09-18'),
        (10,10,10,10,'2025-09-10','2025-09-19');
    END;

EXEC sp_CrearBiblioteca;
