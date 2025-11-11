CREATE OR ALTER PROCEDURE sp_CrearVideojuegosDB
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'VideojuegosDB')
    BEGIN
        EXEC('CREATE DATABASE VideojuegosDB');
    END;

    USE VideojuegosDB;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Usuarios')
    BEGIN
        CREATE TABLE Usuarios (
            IdUsuario INT PRIMARY KEY IDENTITY(1,1),
            NombreUsuario VARCHAR(100) NOT NULL,
            Email VARCHAR(100) NOT NULL UNIQUE,
            FechaRegistro DATE NOT NULL DEFAULT GETDATE()
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Desarrolladoras')
    BEGIN
        CREATE TABLE Desarrolladoras (
            IdDesarrolladora INT PRIMARY KEY IDENTITY(1,1),
            NombreDesarrolladora VARCHAR(100) NOT NULL,
            Pais VARCHAR(50) NOT NULL
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Plataformas')
    BEGIN
        CREATE TABLE Plataformas (
            IdPlataforma INT PRIMARY KEY IDENTITY(1,1),
            NombrePlataforma VARCHAR(50) NOT NULL,
            Fabricante VARCHAR(50) NOT NULL
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Categorias')
    BEGIN
        CREATE TABLE Categorias (
            IdCategoria INT PRIMARY KEY IDENTITY(1,1),
            NombreCategoria VARCHAR(50) NOT NULL UNIQUE
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Juegos')
    BEGIN
        CREATE TABLE Juegos (
            IdJuego INT PRIMARY KEY IDENTITY(1,1),
            Titulo VARCHAR(150) NOT NULL,
            IdDesarrolladora INT NOT NULL,
            IdPlataforma INT NOT NULL,
            IdCategoria INT NOT NULL,
            FechaLanzamiento DATE NOT NULL,
            Precio DECIMAL(7,2) NOT NULL CHECK (Precio>0),
            FOREIGN KEY (IdDesarrolladora) REFERENCES Desarrolladoras(IdDesarrolladora),
            FOREIGN KEY (IdPlataforma) REFERENCES Plataformas(IdPlataforma),
            FOREIGN KEY (IdCategoria) REFERENCES Categorias(IdCategoria)
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Resenas')
    BEGIN
        CREATE TABLE Resenas (
            IdResena INT PRIMARY KEY IDENTITY(1,1),
            IdUsuario INT NOT NULL,
            IdJuego INT NOT NULL,
            Puntuacion INT CHECK(Puntuacion BETWEEN 1 AND 10),
            Comentario VARCHAR(500),
            FechaResena DATE NOT NULL DEFAULT GETDATE(),
            FOREIGN KEY (IdUsuario) REFERENCES Usuarios(IdUsuario),
            FOREIGN KEY (IdJuego) REFERENCES Juegos(IdJuego)
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Prestamos')
    BEGIN
        CREATE TABLE Prestamos (
            IdPrestamo INT PRIMARY KEY IDENTITY(1,1),
            IdUsuario INT NOT NULL,
            IdJuego INT NOT NULL,
            FechaPrestamo DATE NOT NULL DEFAULT GETDATE(),
            FechaDevolucion DATE NULL,
            FOREIGN KEY (IdUsuario) REFERENCES Usuarios(IdUsuario),
            FOREIGN KEY (IdJuego) REFERENCES Juegos(IdJuego)
        );
    END;

    IF NOT EXISTS (SELECT 1 FROM Usuarios)
    BEGIN
        INSERT INTO Usuarios (NombreUsuario, Email, FechaRegistro) VALUES
        ('Gamer1','gamer1@mail.com','2025-01-01'),
        ('Gamer2','gamer2@mail.com','2025-01-02'),
        ('Gamer3','gamer3@mail.com','2025-01-03'),
        ('Gamer4','gamer4@mail.com','2025-01-04'),
        ('Gamer5','gamer5@mail.com','2025-01-05'),
        ('Gamer6','gamer6@mail.com','2025-01-06'),
        ('Gamer7','gamer7@mail.com','2025-01-07'),
        ('Gamer8','gamer8@mail.com','2025-01-08'),
        ('Gamer9','gamer9@mail.com','2025-01-09'),
        ('Gamer10','gamer10@mail.com','2025-01-10');
    END;

    IF NOT EXISTS (SELECT 1 FROM Desarrolladoras)
    BEGIN
        INSERT INTO Desarrolladoras (NombreDesarrolladora, Pais) VALUES
        ('Nintendo','Japón'),
        ('Sony','Japón'),
        ('Microsoft','EEUU'),
        ('Ubisoft','Francia'),
        ('EA Games','EEUU'),
        ('Capcom','Japón'),
        ('Rockstar Games','EEUU'),
        ('Square Enix','Japón'),
        ('Konami','Japón'),
        ('CD Projekt','Polonia');
    END;

    IF NOT EXISTS (SELECT 1 FROM Plataformas)
    BEGIN
        INSERT INTO Plataformas (NombrePlataforma, Fabricante) VALUES
        ('Switch','Nintendo'),
        ('PS5','Sony'),
        ('Xbox Series X','Microsoft'),
        ('PC','Varios'),
        ('PS4','Sony'),
        ('Xbox One','Microsoft'),
        ('Wii U','Nintendo'),
        ('3DS','Nintendo'),
        ('PS Vita','Sony'),
        ('Steam Deck','Valve');
    END;

    IF NOT EXISTS (SELECT 1 FROM Categorias)
    BEGIN
        INSERT INTO Categorias (NombreCategoria) VALUES
        ('Acción'),('Aventura'),('RPG'),('Deportes'),('Estrategia'),
        ('Simulación'),('Shooter'),('Puzzle'),('Terror'),('Carreras');
    END;

    IF NOT EXISTS (SELECT 1 FROM Juegos)
    BEGIN
        INSERT INTO Juegos (Titulo, IdDesarrolladora, IdPlataforma, IdCategoria, FechaLanzamiento, Precio) VALUES
        ('Zelda BOTW',1,1,2,'2017-03-03',59.99),
        ('God of War',2,2,1,'2018-04-20',49.99),
        ('Halo Infinite',3,3,7,'2021-12-08',69.99),
        ('Assassins Creed Valhalla',4,2,2,'2020-11-10',59.99),
        ('FIFA 25',5,3,4,'2025-09-01',69.99),
        ('Resident Evil 4 Remake',6,2,10,'2023-03-24',59.99),
        ('GTA V',7,4,1,'2013-09-17',39.99),
        ('Final Fantasy XVI',8,2,3,'2023-06-22',69.99),
        ('Silent Hill 2 Remake',9,2,10,'2024-10-01',59.99),
        ('Cyberpunk 2077',10,4,3,'2020-12-10',49.99);
    END;

    IF NOT EXISTS (SELECT 1 FROM Resenas)
    BEGIN
        INSERT INTO Resenas (IdUsuario, IdJuego, Puntuacion, Comentario, FechaResena) VALUES
        (1,1,10,'Increíble juego','2025-02-01'),
        (2,2,9,'Muy bueno','2025-02-02'),
        (3,3,8,'Divertido','2025-02-03'),
        (4,4,7,'Buen juego','2025-02-04'),
        (5,5,6,'Aceptable','2025-02-05'),
        (6,6,9,'Excelente','2025-02-06'),
        (7,7,10,'Obra maestra','2025-02-07'),
        (8,8,8,'Muy bueno','2025-02-08'),
        (9,9,7,'Interesante','2025-02-09'),
        (10,10,6,'Mejorable','2025-02-10');
    END;

    IF NOT EXISTS (SELECT 1 FROM Prestamos)
    BEGIN
        INSERT INTO Prestamos (IdUsuario, IdJuego, FechaPrestamo, FechaDevolucion) VALUES
        (1,1,'2025-03-01','2025-03-10'),
        (2,2,'2025-03-02','2025-03-12'),
        (3,3,'2025-03-03','2025-03-13'),
        (4,4,'2025-03-04','2025-03-14'),
        (5,5,'2025-03-05','2025-03-15'),
        (6,6,'2025-03-06','2025-03-16'),
        (7,7,'2025-03-07','2025-03-17'),
        (8,8,'2025-03-08','2025-03-18'),
        (9,9,'2025-03-09','2025-03-19'),
        (10,10,'2025-03-10','2025-03-20');
    END;

EXEC sp_CrearVideojuegosDB;
