CREATE DATABASE EventosDeportivosDB;
USE EventosDeportivosDB;

CREATE TABLE Atletas (
    IdAtleta INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(100),
    Pais VARCHAR(50),
    FechaNacimiento DATE
);

CREATE TABLE Deportes (
    IdDeporte INT PRIMARY KEY IDENTITY(1,1),
    NombreDeporte VARCHAR(50)
);

CREATE TABLE Equipos (
    IdEquipo INT PRIMARY KEY IDENTITY(1,1),
    NombreEquipo VARCHAR(100),
    Pais VARCHAR(50)
);

CREATE TABLE Estadios (
    IdEstadio INT PRIMARY KEY IDENTITY(1,1),
    NombreEstadio VARCHAR(100),
    Ciudad VARCHAR(50),
    Capacidad INT
);

CREATE TABLE Eventos (
    IdEvento INT PRIMARY KEY IDENTITY(1,1),
    NombreEvento VARCHAR(100),
    FechaEvento DATE,
    IdDeporte INT,
    IdEstadio INT,
    FOREIGN KEY (IdDeporte) REFERENCES Deportes(IdDeporte),
    FOREIGN KEY (IdEstadio) REFERENCES Estadios(IdEstadio)
);

CREATE TABLE Participaciones (
    IdParticipacion INT PRIMARY KEY IDENTITY(1,1),
    IdAtleta INT,
    IdEvento INT,
    IdEquipo INT NULL,
    FOREIGN KEY (IdAtleta) REFERENCES Atletas(IdAtleta),
    FOREIGN KEY (IdEvento) REFERENCES Eventos(IdEvento),
    FOREIGN KEY (IdEquipo) REFERENCES Equipos(IdEquipo)
);

CREATE TABLE Resultados (
    IdResultado INT PRIMARY KEY IDENTITY(1,1),
    IdParticipacion INT,
    Posicion INT,
    Tiempo DECIMAL(10,2) NULL,
    Puntos INT NULL,
    FOREIGN KEY (IdParticipacion) REFERENCES Participaciones(IdParticipacion)
);

INSERT INTO Atletas (Nombre, Pais, FechaNacimiento) VALUES
('Usain Bolt', 'Jamaica', '1986-08-21'),
('Simone Biles', 'USA', '1997-03-14'),
('Lionel Messi', 'Argentina', '1987-06-24'),
('Serena Williams', 'USA', '1981-09-26'),
('Roger Federer', 'Switzerland', '1981-08-08'),
('Michael Phelps', 'USA', '1985-06-30'),
('Cristiano Ronaldo', 'Portugal', '1985-02-05'),
('Katie Ledecky', 'USA', '1997-03-17'),
('LeBron James', 'USA', '1984-12-30'),
('Neymar Jr', 'Brazil', '1992-02-05');

INSERT INTO Deportes (NombreDeporte) VALUES
('Atletismo'),
('Gimnasia'),
('Futbol'),
('Tenis'),
('Natacion'),
('Baloncesto'),
('Ciclismo'),
('Boxeo'),
('Voleibol'),
('Esgrima');

INSERT INTO Equipos (NombreEquipo, Pais) VALUES
('Jamaica National Team', 'Jamaica'),
('USA Gymnastics', 'USA'),
('Argentina National Team', 'Argentina'),
('USA Tennis Team', 'USA'),
('USA Swimming', 'USA'),
('Los Angeles Lakers', 'USA'),
('Portugal National Team', 'Portugal'),
('Brazil National Team', 'Brazil'),
('USA Volleyball', 'USA'),
('Switzerland Boxing Team', 'Switzerland');

INSERT INTO Estadios (NombreEstadio, Ciudad, Capacidad) VALUES
('Estadio Olímpico', 'Londres', 80000),
('Madison Square Garden', 'New York', 20000),
('Maracaná', 'Río de Janeiro', 78000),
('Wimbledon', 'Londres', 15000),
('Aquatics Centre', 'Londres', 17500),
('Staples Center', 'Los Angeles', 19000),
('Estadio Azteca', 'Ciudad de México', 87000),
('Olympiastadion', 'Berlín', 74000),
('Tokyo Dome', 'Tokio', 55000),
('National Stadium', 'Beijing', 91000);

INSERT INTO Eventos (NombreEvento, FechaEvento, IdDeporte, IdEstadio) VALUES
('100m Final', '2024-07-30', 1, 1),
('Gimnasia Artistica', '2024-07-31', 2, 1),
('Final Copa Mundial', '2026-07-15', 3, 3),
('Final Wimbledon', '2024-07-10', 4, 4),
('Final Natacion 200m', '2024-07-28', 5, 5),
('NBA Finals Game 7', '2024-06-20', 6, 6),
('Tour de Francia - Etapa 1', '2024-07-01', 7, 8),
('Campeonato Boxeo', '2024-05-12', 8, 9),
('Final Voleibol', '2024-08-10', 9, 10),
('Torneo Esgrima', '2024-09-05', 10, 2);

INSERT INTO Participaciones (IdAtleta, IdEvento, IdEquipo) VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 3),
(4, 4, 4),
(5, 4, 4),
(6, 5, 5),
(7, 3, 7),
(8, 5, 5),
(9, 6, 6),
(10, 3, 8);

INSERT INTO Resultados (IdParticipacion, Posicion, Tiempo, Puntos) VALUES
(1, 1, 9.58, NULL),
(2, 1, NULL, 30),
(3, 1, NULL, 3),
(4, 2, NULL, 6),
(5, 1, NULL, 12),
(6, 1, 110.5, NULL),
(7, 3, NULL, 1),
(8, 2, 112.0, NULL),
(9, 1, NULL, 40),
(10, 1, NULL, 5);

CREATE INDEX I_Atletas_Pais --busca el pais de los atletas
ON Atletas(Pais);

CREATE INDEX I_Eventos_Deporte --busca el id del deporte de los eventos
ON Eventos(IdDeporte);

CREATE INDEX I_Eventos_Estadio --busca el id del estadio de los eventos
ON Eventos(IdEstadio);

CREATE INDEX I_Participaciones_Atleta --busca el id del atleta en las participaciones que estuvo
ON Participaciones(IdAtleta);

CREATE INDEX I_Resultados_Posicion --busca la posicion en los resultados
ON Resultados(Posicion);
