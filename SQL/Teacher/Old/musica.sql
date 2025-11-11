CREATE DATABASE musica;
USE musica;

CREATE TABLE Usuario (
id_usuario INT PRIMARY KEY,
nombre VARCHAR(100),
correo VARCHAR(100) UNIQUE
);

CREATE TABLE Artista (
id_artista INT PRIMARY KEY,
nombre_artistico VARCHAR(100)
);

CREATE TABLE Album (
id_album INT PRIMARY KEY,
id_artista INT,
titulo VARCHAR(100),
anio INT,
FOREIGN KEY (id_artista) REFERENCES Artista(id_artista)
);

CREATE TABLE Cancion (
id_cancion INT PRIMARY KEY,
id_album INT,
titulo VARCHAR(100),
duracion TIME,
FOREIGN KEY (id_album) REFERENCES Album(id_album)
);

CREATE TABLE ListaReproduccion (
id_lista INT PRIMARY KEY,
id_usuario INT,
nombre VARCHAR(100),
fecha_creacion DATE,
FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario)
);

CREATE TABLE Lista_Cancion (
id_lista INT,
id_cancion INT,
FOREIGN KEY (id_lista) REFERENCES ListaReproduccion(id_lista),
FOREIGN KEY (id_cancion) REFERENCES Cancion(id_cancion)
);

CREATE TABLE Usuario_Artista (
id_usuario INT,
id_artista INT,
FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario),
FOREIGN KEY (id_artista) REFERENCES Artista(id_artista)
);

INSERT INTO Usuario VALUES 
(1, 'Laura Gómez', 'laura@gmail.com'),
(2, 'Carlos Ruiz', 'carlos@gmail.com'),
(3, 'Ana Torres', 'ana@gmail.com');

INSERT INTO Artista VALUES 
(1, 'The Synth Lords'),
(2, 'Lofi Vibes'),
(3, 'Indie Bloom');

INSERT INTO Album VALUES 
(1, 1, 'Digital Dreams', 2023),
(2, 2, 'Chill Nights', 2022),
(3, 3, 'Quiet Garden', 2021);

INSERT INTO Cancion VALUES 
(1, 1, 'Neon Pulse', '00:03:45'),
(2, 2, 'Midnight Coffee', '00:02:58'),
(3, 3, 'Blooming Silence', '00:04:10');

INSERT INTO ListaReproduccion VALUES 
(1, 1, 'Workout Mix', '2025-06-01'),
(2, 2, 'Focus Playlist', '2025-06-05'),
(3, 3, 'Indie Feels', '2025-06-10');

INSERT INTO Lista_Cancion VALUES 
(1, 1), -- Neon Pulse en Workout Mix
(2, 2), -- Midnight Coffee en Focus Playlist
(3, 3); -- Blooming Silence en Indie Feels

INSERT INTO Usuario_Artista VALUES 
(1, 1), -- Laura sigue The Synth Lords
(2, 2), -- Carlos sigue Lofi Vibes
(3, 3); -- Ana sigue Indie Bloom