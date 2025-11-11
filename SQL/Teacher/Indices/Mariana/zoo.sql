CREATE DATABASE ZooDB;
USE ZooDB;

CREATE TABLE Especies (
    IdEspecie INT PRIMARY KEY IDENTITY(1,1),
    NombreComun VARCHAR(100),
    NombreCientifico VARCHAR(150),
    Clasificacion VARCHAR(50),
    EstadoConservacion VARCHAR(50)
);

CREATE TABLE Habitats (
    IdHabitat INT PRIMARY KEY IDENTITY(1,1),
    NombreHabitat VARCHAR(100),
    TipoHabitat VARCHAR(50),
    Ubicacion VARCHAR(100)
);

CREATE TABLE Animales (
    IdAnimal INT PRIMARY KEY IDENTITY(1,1),
    NombreAnimal VARCHAR(100),
    IdEspecie INT,
    IdHabitat INT,
    FechaNacimiento DATE,
    Sexo CHAR(1),
    FOREIGN KEY (IdEspecie) REFERENCES Especies(IdEspecie),
    FOREIGN KEY (IdHabitat) REFERENCES Habitats(IdHabitat)
);

CREATE TABLE Cuidadores (
    IdCuidador INT PRIMARY KEY IDENTITY(1,1),
    NombreCuidador VARCHAR(100),
    Turno VARCHAR(20)
);

CREATE TABLE Alimentos (
    IdAlimento INT PRIMARY KEY IDENTITY(1,1),
    NombreAlimento VARCHAR(100),
    TipoAlimento VARCHAR(50)
);

CREATE TABLE Alimentaciones (
    IdAlimentacion INT PRIMARY KEY IDENTITY(1,1),
    IdAnimal INT,
    IdAlimento INT,
    Cantidad DECIMAL(5,2),
    FechaAlimentacion DATE,
    FOREIGN KEY (IdAnimal) REFERENCES Animales(IdAnimal),
    FOREIGN KEY (IdAlimento) REFERENCES Alimentos(IdAlimento)
);

CREATE TABLE Visitas (
    IdVisita INT PRIMARY KEY IDENTITY(1,1),
    FechaVisita DATE,
    CantidadVisitantes INT
);

INSERT INTO Especies (NombreComun, NombreCientifico, Clasificacion, EstadoConservacion) VALUES
('León', 'Panthera leo', 'Mamífero', 'Vulnerable'),
('Tigre', 'Panthera tigris', 'Mamífero', 'En Peligro'),
('Elefante Africano', 'Loxodonta africana', 'Mamífero', 'Vulnerable'),
('Jirafa', 'Giraffa camelopardalis', 'Mamífero', 'Vulnerable'),
('Cocodrilo', 'Crocodylus niloticus', 'Reptil', 'Preocupación Menor'),
('Pingüino', 'Aptenodytes forsteri', 'Ave', 'Preocupación Menor'),
('Cebra', 'Equus quagga', 'Mamífero', 'Preocupación Menor'),
('Águila Real', 'Aquila chrysaetos', 'Ave', 'Preocupación Menor'),
('Serpiente Cascabel', 'Crotalus atrox', 'Reptil', 'Preocupación Menor'),
('Oso Polar', 'Ursus maritimus', 'Mamífero', 'Vulnerable');

INSERT INTO Habitats (NombreHabitat, TipoHabitat, Ubicacion) VALUES
('Sabana Africana', 'Terrestre', 'Zona Norte'),
('Selva Tropical', 'Terrestre', 'Zona Este'),
('Desierto', 'Terrestre', 'Zona Oeste'),
('Pantano', 'Acuático', 'Zona Sur'),
('Zona Polar', 'Terrestre', 'Zona Norte'),
('Bosque Templado', 'Terrestre', 'Zona Centro'),
('Río', 'Acuático', 'Zona Este'),
('Montañas', 'Terrestre', 'Zona Oeste'),
('Pradera', 'Terrestre', 'Zona Sur'),
('Zona Costera', 'Acuático', 'Zona Este');

INSERT INTO Animales (NombreAnimal, IdEspecie, IdHabitat, FechaNacimiento, Sexo) VALUES
('Simba', 1, 1, '2018-05-12', 'M'),
('Shere Khan', 2, 2, '2016-11-07', 'M'),
('Dumbo', 3, 3, '2015-09-23', 'M'),
('Melman', 4, 1, '2017-03-15', 'M'),
('Crocky', 5, 4, '2019-07-20', 'F'),
('Pingu', 6, 6, '2020-12-10', 'F'),
('Marty', 7, 9, '2014-08-18', 'M'),
('Aquila', 8, 8, '2013-04-05', 'F'),
('Rattler', 9, 3, '2021-01-30', 'M'),
('Snow', 10, 5, '2016-02-12', 'F');

INSERT INTO Cuidadores (NombreCuidador, Turno) VALUES
('Juan Pérez', 'Mañana'),
('Luisa Gómez', 'Tarde'),
('Carlos Sánchez', 'Noche'),
('Marta Ruiz', 'Mañana'),
('Pedro Fernández', 'Tarde'),
('Ana Morales', 'Noche'),
('Luis Torres', 'Mañana'),
('Sofía Díaz', 'Tarde'),
('Jorge Castillo', 'Noche'),
('María López', 'Mañana');

INSERT INTO Alimentos (NombreAlimento, TipoAlimento) VALUES
('Carne', 'Proteína'),
('Frutas', 'Vegetal'),
('Pescado', 'Proteína'),
('Granos', 'Carbohidrato'),
('Hojas Verdes', 'Vegetal'),
('Insectos', 'Proteína'),
('Nueces', 'Vegetal'),
('Leche', 'Lácteo'),
('Hierba', 'Vegetal'),
('Vitaminas', 'Suplemento');

INSERT INTO Alimentaciones (IdAnimal, IdAlimento, Cantidad, FechaAlimentacion) VALUES
(1, 1, 5.5, '2024-09-01'),
(2, 1, 6.0, '2024-09-01'),
(3, 3, 10.0, '2024-09-01'),
(4, 5, 8.0, '2024-09-01'),
(5, 6, 2.5, '2024-09-01'),
(6, 5, 3.0, '2024-09-01'),
(7, 9, 7.0, '2024-09-01'),
(8, 7, 1.0, '2024-09-01'),
(9, 2, 0.5, '2024-09-01'),
(10, 10, 0.8, '2024-09-01');

INSERT INTO Visitas (FechaVisita, CantidadVisitantes) VALUES
('2024-09-01', 250),
('2024-09-02', 300),
('2024-09-03', 280),
('2024-09-04', 320),
('2024-09-05', 310),
('2024-09-06', 290),
('2024-09-07', 330),
('2024-09-08', 340),
('2024-09-09', 300),
('2024-09-10', 350);

CREATE INDEX IX_Especies_NombreComun --muestra el nombre comun de las especies
ON Especies(NombreComun);

CREATE INDEX IX_Habitats_TipoHabitat --muestra el tipo de habitad de los habitas
ON Habitats(TipoHabitat);

CREATE INDEX IX_Animales_IdEspecie --muestra el id de la especie de los animales
ON Animales(IdEspecie);

CREATE INDEX IX_Cuidadores_Turno --muestra el turno de los cuidadores 
ON Cuidadores(Turno);

CREATE INDEX IX_Alimentaciones_FechaAlimentacion --mestra la fecha de alimentacion de los alimentos 
ON Alimentaciones(FechaAlimentacion);
