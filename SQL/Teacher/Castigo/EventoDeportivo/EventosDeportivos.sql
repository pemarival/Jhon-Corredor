CREATE OR ALTER PROCEDURE sp_CrearEventosDeportivosDB
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'EventosDeportivosDB')
    BEGIN
        EXEC('CREATE DATABASE EventosDeportivosDB');
    END;

    USE EventosDeportivosDB;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Deportes')
    BEGIN
        CREATE TABLE Deportes (
            IdDeporte INT PRIMARY KEY IDENTITY(1,1),
            NombreDeporte VARCHAR(50) NOT NULL UNIQUE
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Estadios')
    BEGIN
        CREATE TABLE Estadios (
            IdEstadio INT PRIMARY KEY IDENTITY(1,1),
            NombreEstadio VARCHAR(100) NOT NULL UNIQUE,
            Ciudad VARCHAR(50) NOT NULL,
            Capacidad INT NOT NULL CHECK (Capacidad > 0)
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Equipos')
    BEGIN
        CREATE TABLE Equipos (
            IdEquipo INT PRIMARY KEY IDENTITY(1,1),
            NombreEquipo VARCHAR(100) NOT NULL UNIQUE,
            Pais VARCHAR(50) NOT NULL
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Atletas')
    BEGIN
        CREATE TABLE Atletas (
            IdAtleta INT PRIMARY KEY IDENTITY(1,1),
            Nombre VARCHAR(100) NOT NULL,
            Pais VARCHAR(50) NOT NULL,
            FechaNacimiento DATE NOT NULL CHECK (FechaNacimiento <= GETDATE())
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Eventos')
    BEGIN
        CREATE TABLE Eventos (
            IdEvento INT PRIMARY KEY IDENTITY(1,1),
            NombreEvento VARCHAR(100) NOT NULL,
            FechaEvento DATE NOT NULL,
            IdDeporte INT NOT NULL,
            IdEstadio INT NOT NULL,
            FOREIGN KEY (IdDeporte) REFERENCES Deportes(IdDeporte),
            FOREIGN KEY (IdEstadio) REFERENCES Estadios(IdEstadio)
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Participaciones')
    BEGIN
        CREATE TABLE Participaciones (
            IdParticipacion INT PRIMARY KEY IDENTITY(1,1),
            IdAtleta INT NOT NULL,
            IdEvento INT NOT NULL,
            IdEquipo INT NULL,
            FOREIGN KEY (IdAtleta) REFERENCES Atletas(IdAtleta),
            FOREIGN KEY (IdEvento) REFERENCES Eventos(IdEvento),
            FOREIGN KEY (IdEquipo) REFERENCES Equipos(IdEquipo)
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Resultados')
    BEGIN
        CREATE TABLE Resultados (
            IdResultado INT PRIMARY KEY IDENTITY(1,1),
            IdParticipacion INT NOT NULL,
            Posicion INT NOT NULL CHECK (Posicion > 0),
            Tiempo DECIMAL(10,2) NULL,
            Puntos INT NULL CHECK (Puntos >= 0),
            FOREIGN KEY (IdParticipacion) REFERENCES Participaciones(IdParticipacion)
        );
    END;

    IF NOT EXISTS (SELECT 1 FROM Deportes)
    BEGIN
        INSERT INTO Deportes (NombreDeporte) VALUES
        ('Atletismo'),('Natación'),('Gimnasia'),('Tenis'),('Fútbol'),
        ('Baloncesto'),('Ciclismo'),('Boxeo'),('Judo'),('Golf');
    END;

    IF NOT EXISTS (SELECT 1 FROM Estadios)
    BEGIN
        INSERT INTO Estadios (NombreEstadio, Ciudad, Capacidad) VALUES
        ('Camp Nou','Barcelona',99354),
        ('Santiago Bernabéu','Madrid',81044),
        ('Old Trafford','Manchester',74879),
        ('Anfield','Liverpool',54074),
        ('Juventus Stadium','Turín',41507),
        ('Parc des Princes','París',47929),
        ('Staples Center','Los Angeles',20000),
        ('United Center','Chicago',23500),
        ('Oracle Arena','Oakland',19596),
        ('Scotiabank Arena','Toronto',19800);
    END;

    IF NOT EXISTS (SELECT 1 FROM Equipos)
    BEGIN
        INSERT INTO Equipos (NombreEquipo, Pais) VALUES
        ('FC Barcelona','España'),
        ('Real Madrid','España'),
        ('Los Angeles Lakers','EEUU'),
        ('Chicago Bulls','EEUU'),
        ('Manchester United','Inglaterra'),
        ('Liverpool FC','Inglaterra'),
        ('Juventus','Italia'),
        ('Paris Saint-Germain','Francia'),
        ('Golden State Warriors','EEUU'),
        ('Toronto Raptors','Canadá');
    END;

    IF NOT EXISTS (SELECT 1 FROM Atletas)
    BEGIN
        INSERT INTO Atletas (Nombre, Pais, FechaNacimiento) VALUES
        ('Usain Bolt','Jamaica','1986-08-21'),
        ('Michael Phelps','EEUU','1985-06-30'),
        ('Simone Biles','EEUU','1997-03-14'),
        ('Rafael Nadal','España','1986-06-03'),
        ('Lionel Messi','Argentina','1987-06-24'),
        ('Cristiano Ronaldo','Portugal','1985-02-05'),
        ('Serena Williams','EEUU','1981-09-26'),
        ('Novak Djokovic','Serbia','1987-05-22'),
        ('LeBron James','EEUU','1984-12-30'),
        ('Roger Federer','Suiza','1981-08-08');
    END;

    IF NOT EXISTS (SELECT 1 FROM Eventos)
    BEGIN
        INSERT INTO Eventos (NombreEvento, FechaEvento, IdDeporte, IdEstadio) VALUES
        ('Final 100m Olímpicos','2024-07-30',1,1),
        ('Final Natación 200m','2024-07-31',2,2),
        ('Campeonato Mundial Gimnasia','2024-08-05',3,3),
        ('Roland Garros Final','2024-06-10',4,4),
        ('Final Champions League','2024-05-28',5,5),
        ('NBA Finals Game 7','2024-06-20',6,7),
        ('Tour de France Etapa 21','2024-07-28',7,7),
        ('Boxing Heavyweight Title','2024-09-15',8,8),
        ('Judo World Cup Final','2024-10-02',9,9),
        ('Masters de Golf','2024-11-12',10,10);
    END;

    IF NOT EXISTS (SELECT 1 FROM Participaciones)
    BEGIN
        INSERT INTO Participaciones (IdAtleta, IdEvento, IdEquipo) VALUES
        (1,1,NULL),
        (2,2,NULL),
        (3,3,NULL),
        (4,4,NULL),
        (5,5,1),
        (6,5,2),
        (7,4,NULL),
        (8,4,NULL),
        (9,6,3),
        (10,4,NULL);
    END;

    IF NOT EXISTS (SELECT 1 FROM Resultados)
    BEGIN
        INSERT INTO Resultados (IdParticipacion, Posicion, Tiempo, Puntos) VALUES
        (1,1,9.58,10),
        (2,1,110.34,10),
        (3,1,NULL,10),
        (4,2,NULL,8),
        (5,1,NULL,10),
        (6,2,NULL,8),
        (7,1,NULL,10),
        (8,2,NULL,8),
        (9,1,NULL,10),
        (10,3,NULL,6);
    END;

EXEC sp_CrearEventosDeportivosDB;

