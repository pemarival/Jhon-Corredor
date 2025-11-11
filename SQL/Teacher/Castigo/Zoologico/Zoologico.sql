CREATE OR ALTER PROCEDURE sp_CrearZooDB
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'ZooDB')
    BEGIN
        EXEC('CREATE DATABASE ZooDB');
    END;

    USE ZooDB;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Especies')
    BEGIN
        CREATE TABLE Especies (
            IdEspecie INT PRIMARY KEY IDENTITY(1,1),
            NombreComun VARCHAR(100) NOT NULL UNIQUE,
            NombreCientifico VARCHAR(150) NOT NULL UNIQUE,
            Clasificacion VARCHAR(50) NOT NULL,
            EstadoConservacion VARCHAR(50) NOT NULL
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Habitats')
    BEGIN
        CREATE TABLE Habitats (
            IdHabitat INT PRIMARY KEY IDENTITY(1,1),
            NombreHabitat VARCHAR(100) NOT NULL UNIQUE,
            TipoHabitat VARCHAR(50) NOT NULL,
            Ubicacion VARCHAR(100) NOT NULL
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Animales')
    BEGIN
        CREATE TABLE Animales (
            IdAnimal INT PRIMARY KEY IDENTITY(1,1),
            NombreAnimal VARCHAR(100) NOT NULL,
            IdEspecie INT NOT NULL,
            IdHabitat INT NOT NULL,
            FechaNacimiento DATE NOT NULL,
            Sexo CHAR(1) NOT NULL CHECK(Sexo IN ('M','F')),
            FOREIGN KEY (IdEspecie) REFERENCES Especies(IdEspecie),
            FOREIGN KEY (IdHabitat) REFERENCES Habitats(IdHabitat)
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Cuidadores')
    BEGIN
        CREATE TABLE Cuidadores (
            IdCuidador INT PRIMARY KEY IDENTITY(1,1),
            NombreCuidador VARCHAR(100) NOT NULL,
            Turno VARCHAR(20) NOT NULL
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Alimentos')
    BEGIN
        CREATE TABLE Alimentos (
            IdAlimento INT PRIMARY KEY IDENTITY(1,1),
            NombreAlimento VARCHAR(100) NOT NULL UNIQUE,
            TipoAlimento VARCHAR(50) NOT NULL
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Alimentaciones')
    BEGIN
        CREATE TABLE Alimentaciones (
            IdAlimentacion INT PRIMARY KEY IDENTITY(1,1),
            IdAnimal INT NOT NULL,
            IdAlimento INT NOT NULL,
            Cantidad DECIMAL(5,2) NOT NULL CHECK(Cantidad>0),
            FechaAlimentacion DATE NOT NULL,
            FOREIGN KEY (IdAnimal) REFERENCES Animales(IdAnimal),
            FOREIGN KEY (IdAlimento) REFERENCES Alimentos(IdAlimento)
        );
    END;

    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Visitas')
    BEGIN
        CREATE TABLE Visitas (
            IdVisita INT PRIMARY KEY IDENTITY(1,1),
            FechaVisita DATE NOT NULL,
            CantidadVisitantes INT NOT NULL CHECK(CantidadVisitantes>=0)
        );
    END;

    -- Insertar datos de prueba
    IF NOT EXISTS (SELECT 1 FROM Especies)
    BEGIN
        INSERT INTO Especies (NombreComun, NombreCientifico, Clasificacion, EstadoConservacion) VALUES
        ('León','Panthera leo','Mamífero','Vulnerable'),
        ('Tigre','Panthera tigris','Mamífero','En Peligro'),
        ('Elefante Africano','Loxodonta africana','Mamífero','Vulnerable'),
        ('Cocodrilo','Crocodylus porosus','Reptil','Menor Riesgo'),
        ('Águila Real','Aquila chrysaetos','Ave','Menor Riesgo'),
        ('Jirafa','Giraffa camelopardalis','Mamífero','Vulnerable'),
        ('Panda Gigante','Ailuropoda melanoleuca','Mamífero','En Peligro'),
        ('Pingüino Emperador','Aptenodytes forsteri','Ave','Vulnerable'),
        ('Serpiente Cobra','Naja naja','Reptil','Menor Riesgo'),
        ('Canguro Rojo','Macropus rufus','Mamífero','Menor Riesgo');
    END;

    IF NOT EXISTS (SELECT 1 FROM Habitats)
    BEGIN
        INSERT INTO Habitats (NombreHabitat, TipoHabitat, Ubicacion) VALUES
        ('Sabana Africana','Terrestre','Sección A'),
        ('Selva Tropical','Terrestre','Sección B'),
        ('Desierto','Terrestre','Sección C'),
        ('Pantano','Acuático','Sección D'),
        ('Montaña','Terrestre','Sección E'),
        ('Bosque','Terrestre','Sección F'),
        ('Antártico','Acuático','Sección G'),
        ('Río','Acuático','Sección H'),
        ('Sabana Australiana','Terrestre','Sección I'),
        ('Pradera','Terrestre','Sección J');
    END;

    IF NOT EXISTS (SELECT 1 FROM Animales)
    BEGIN
        INSERT INTO Animales (NombreAnimal, IdEspecie, IdHabitat, FechaNacimiento, Sexo) VALUES
        ('Leo',1,1,'2015-05-01','M'),
        ('Tigrito',2,2,'2016-06-15','F'),
        ('Dumbo',3,3,'2010-03-20','M'),
        ('Coco',4,4,'2012-07-12','M'),
        ('Aquila',5,5,'2018-09-01','F'),
        ('Jirafita',6,6,'2017-11-23','F'),
        ('Pandy',7,7,'2014-12-05','F'),
        ('Pingui',8,8,'2019-01-17','M'),
        ('Cobi',9,9,'2016-08-08','M'),
        ('Kangaroo',10,10,'2015-04-22','F');
    END;

    IF NOT EXISTS (SELECT 1 FROM Cuidadores)
    BEGIN
        INSERT INTO Cuidadores (NombreCuidador, Turno) VALUES
        ('Juan Pérez','Mañana'),
        ('Ana Gómez','Tarde'),
        ('Luis Torres','Mañana'),
        ('Marta Díaz','Tarde'),
        ('Pedro Sánchez','Mañana'),
        ('Camila Herrera','Tarde'),
        ('José Ramírez','Mañana'),
        ('Laura Jiménez','Tarde'),
        ('Carlos Ruiz','Mañana'),
        ('María López','Tarde');
    END;

    IF NOT EXISTS (SELECT 1 FROM Alimentos)
    BEGIN
        INSERT INTO Alimentos (NombreAlimento, TipoAlimento) VALUES
        ('Carne','Proteína'),
        ('Pescado','Proteína'),
        ('Frutas','Vegetal'),
        ('Verduras','Vegetal'),
        ('Semillas','Vegetal'),
        ('Heno','Vegetal'),
        ('Insectos','Proteína'),
        ('Granos','Vegetal'),
        ('Leche','Lácteo'),
        ('Pan','Carbohidrato');
    END;

    IF NOT EXISTS (SELECT 1 FROM Alimentaciones)
    BEGIN
        INSERT INTO Alimentaciones (IdAnimal, IdAlimento, Cantidad, FechaAlimentacion) VALUES
        (1,1,5.5,'2025-09-01'),
        (2,2,4.0,'2025-09-01'),
        (3,3,10.0,'2025-09-02'),
        (4,4,7.0,'2025-09-02'),
        (5,5,3.5,'2025-09-03'),
        (6,6,6.0,'2025-09-03'),
        (7,7,4.5,'2025-09-04'),
        (8,8,5.0,'2025-09-04'),
        (9,9,2.5,'2025-09-05'),
        (10,10,8.0,'2025-09-05');
    END;

    IF NOT EXISTS (SELECT 1 FROM Visitas)
    BEGIN
        INSERT INTO Visitas (FechaVisita, CantidadVisitantes) VALUES
        ('2025-09-01',150),
        ('2025-09-02',200),
        ('2025-09-03',180),
        ('2025-09-04',220),
        ('2025-09-05',170),
        ('2025-09-06',210),
        ('2025-09-07',190),
        ('2025-09-08',230),
        ('2025-09-09',160),
        ('2025-09-10',240);
    END;

EXEC sp_CrearZooDB;
