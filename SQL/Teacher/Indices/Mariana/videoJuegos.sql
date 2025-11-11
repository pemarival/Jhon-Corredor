CREATE DATABASE VideojuegosDB;
USE VideojuegosDB;

CREATE TABLE Usuarios (
    IdUsuario INT PRIMARY KEY IDENTITY(1,1),
    NombreUsuario VARCHAR(100),
    Email VARCHAR(100),
    FechaRegistro DATE
);

CREATE TABLE Desarrolladoras (
    IdDesarrolladora INT PRIMARY KEY IDENTITY(1,1),
    NombreDesarrolladora VARCHAR(100),
    Pais VARCHAR(50)
);

CREATE TABLE Plataformas (
    IdPlataforma INT PRIMARY KEY IDENTITY(1,1),
    NombrePlataforma VARCHAR(50),
    Fabricante VARCHAR(50)
);

CREATE TABLE Categorias (
    IdCategoria INT PRIMARY KEY IDENTITY(1,1),
    NombreCategoria VARCHAR(50)
);

CREATE TABLE Juegos (
    IdJuego INT PRIMARY KEY IDENTITY(1,1),
    Titulo VARCHAR(150),
    IdDesarrolladora INT,
    IdPlataforma INT,
    IdCategoria INT,
    FechaLanzamiento DATE,
    Precio DECIMAL(7,2),
    FOREIGN KEY (IdDesarrolladora) REFERENCES Desarrolladoras(IdDesarrolladora),
    FOREIGN KEY (IdPlataforma) REFERENCES Plataformas(IdPlataforma),
    FOREIGN KEY (IdCategoria) REFERENCES Categorias(IdCategoria)
);

CREATE TABLE Resenas (
    IdResena INT PRIMARY KEY IDENTITY(1,1),
    IdUsuario INT,
    IdJuego INT,
    Puntuacion INT CHECK(Puntuacion BETWEEN 1 AND 10),
    Comentario VARCHAR(500),
    FechaResena DATE,
    FOREIGN KEY (IdUsuario) REFERENCES Usuarios(IdUsuario),
    FOREIGN KEY (IdJuego) REFERENCES Juegos(IdJuego)
);

CREATE TABLE Prestamos (
    IdPrestamo INT PRIMARY KEY IDENTITY(1,1),
    IdUsuario INT,
    IdJuego INT,
    FechaPrestamo DATE,
    FechaDevolucion DATE,
    FOREIGN KEY (IdUsuario) REFERENCES Usuarios(IdUsuario),
    FOREIGN KEY (IdJuego) REFERENCES Juegos(IdJuego)
);

INSERT INTO Usuarios (NombreUsuario, Email, FechaRegistro) VALUES
('GamerPro', 'gamerpro@email.com', '2023-01-10'),
('PixelMaster', 'pixelmaster@email.com', '2023-02-12'),
('NoobSlayer', 'noobslayer@email.com', '2023-03-15'),
('GameQueen', 'gamequeen@email.com', '2023-04-20'),
('FastFingers', 'fastfingers@email.com', '2023-05-25'),
('RetroKing', 'retroking@email.com', '2023-06-30'),
('VRHero', 'vrhero@email.com', '2023-07-05'),
('SpeedRunner', 'speedrunner@email.com', '2023-08-10'),
('CasualPlayer', 'casualplayer@email.com', '2023-09-15'),
('IndieFan', 'indiefan@email.com', '2023-10-01');

INSERT INTO Desarrolladoras (NombreDesarrolladora, Pais) VALUES
('Epic Games', 'USA'),
('Nintendo', 'Japan'),
('Valve', 'USA'),
('CD Projekt', 'Poland'),
('Ubisoft', 'France'),
('Rockstar Games', 'USA'),
('Bethesda', 'USA'),
('Square Enix', 'Japan'),
('Capcom', 'Japan'),
('FromSoftware', 'Japan');

INSERT INTO Plataformas (NombrePlataforma, Fabricante) VALUES
('PC', 'Varies'),
('PlayStation 5', 'Sony'),
('Xbox Series X', 'Microsoft'),
('Nintendo Switch', 'Nintendo'),
('Mobile', 'Various'),
('PlayStation 4', 'Sony'),
('Xbox One', 'Microsoft'),
('VR Headset', 'Various'),
('Arcade', 'Various'),
('Mac', 'Apple');

INSERT INTO Categorias (NombreCategoria) VALUES
('Accion'),
('Aventura'),
('RPG'),
('Deportes'),
('Carreras'),
('Estrategia'),
('Simulacion'),
('Lucha'),
('Terror'),
('Indie');

INSERT INTO Juegos (Titulo, IdDesarrolladora, IdPlataforma, IdCategoria, FechaLanzamiento, Precio) VALUES
('Fortnite', 1, 1, 1, '2017-07-25', 0.00),
('The Legend of Zelda: Breath of the Wild', 2, 4, 2, '2017-03-03', 59.99),
('Half-Life: Alyx', 3, 8, 3, '2020-03-23', 59.99),
('Cyberpunk 2077', 4, 1, 3, '2020-12-10', 49.99),
('Assassin''s Creed Valhalla', 5, 2, 2, '2020-11-10', 59.99),
('Red Dead Redemption 2', 6, 3, 1, '2018-10-26', 59.99),
('The Elder Scrolls V: Skyrim', 7, 1, 3, '2011-11-11', 39.99),
('Final Fantasy VII Remake', 8, 2, 3, '2020-04-10', 59.99),
('Resident Evil Village', 9, 2, 9, '2021-05-07', 59.99),
('Dark Souls III', 10, 2, 3, '2016-04-12', 59.99);

INSERT INTO Resenas (IdUsuario, IdJuego, Puntuacion, Comentario, FechaResena) VALUES
(1, 1, 8, 'Muy divertido, pero a veces repetitivo.', '2023-05-01'),
(2, 2, 10, 'Una obra maestra, increible mundo abierto.', '2023-05-03'),
(3, 3, 9, 'Realmente inmersivo, recomendable para VR.', '2023-06-10'),
(4, 4, 7, 'Buen juego, pero con varios bugs al principio.', '2023-07-15'),
(5, 5, 8, 'Historia solida y buena jugabilidad.', '2023-08-20'),
(6, 6, 10, 'Excelente narrativa y graficos impresionantes.', '2023-09-01'),
(7, 7, 9, 'Juego clasico que nunca pasa de moda.', '2023-09-10'),
(8, 8, 8, 'Buen remake, aunque un poco corto.', '2023-09-25'),
(9, 9, 7, 'Escalofriante y bien hecho.', '2023-10-05'),
(10, 10, 9, 'Gran desafio para jugadores hardcore.', '2023-10-15');

INSERT INTO Prestamos (IdUsuario, IdJuego, FechaPrestamo, FechaDevolucion) VALUES
(1, 2, '2023-05-15', '2023-06-15'),
(2, 3, '2023-06-01', '2023-06-30'),
(3, 5, '2023-07-05', '2023-08-05'),
(4, 6, '2023-08-10', '2023-09-10'),
(5, 7, '2023-09-01', '2023-10-01'),
(6, 8, '2023-09-15', '2023-10-15'),
(7, 9, '2023-10-01', '2023-11-01'),
(8, 10, '2023-10-10', '2023-11-10'),
(9, 1, '2023-10-15', '2023-11-15'),
(10, 4, '2023-11-01', '2023-12-01');

CREATE INDEX I_Juegos_Desarrolladora --muestra el id del desarrollador en los juegos
ON Juegos(IdDesarrolladora);

CREATE INDEX I_Juegos_Plataforma --muestra el id de la plataforma de los juegos
ON Juegos(IdPlataforma);

CREATE INDEX I_Juegos_Categoria --muestra el id de la categoria de los juegos
ON Juegos(IdCategoria);

CREATE INDEX I_Resenas_Usuario --muestra el id de los usuarios en las resenas
ON Resenas(IdUsuario);

CREATE INDEX I_Prestamos_Usuario --muestra el id de los usaurios en los prestamos 
ON Prestamos(IdUsuario);
