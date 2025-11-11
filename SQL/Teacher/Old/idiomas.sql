CREATE DATABASE idiomas;
USE idiomas;

CREATE TABLE Usuario (
id_usuario INT PRIMARY KEY,
nombre VARCHAR(100),
correo VARCHAR(100) UNIQUE
);

CREATE TABLE Curso (
id_curso INT PRIMARY KEY,
titulo VARCHAR(100),
descripcion TEXT
);

CREATE TABLE Leccion (
id_leccion INT PRIMARY KEY,
id_curso INT,
titulo VARCHAR(100),
contenido TEXT,
FOREIGN KEY (id_curso) REFERENCES Curso(id_curso)
);

CREATE TABLE Examen (
id_examen INT PRIMARY KEY,
id_curso INT,
id_usuario INT,
nota DECIMAL(5,2),
fecha DATE,
FOREIGN KEY (id_curso) REFERENCES Curso(id_curso),
FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario)
);

CREATE TABLE Idioma (
id_idioma INT PRIMARY KEY,
nombre VARCHAR(50),
codigo_iso VARCHAR(10) UNIQUE
);

CREATE TABLE usuario_curso (
id_usuario INT,
id_curso INT,
fecha_inscripcion DATE,
FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario),
FOREIGN KEY (id_curso) REFERENCES Curso(id_curso)
);

CREATE TABLE curso_idioma (
id_curso INT,
id_idioma INT,
FOREIGN KEY (id_curso) REFERENCES Curso(id_curso),
FOREIGN KEY (id_idioma) REFERENCES Idioma(id_idioma)
);

INSERT INTO Usuario VALUES 
(1, 'María Pérez', 'maria@gmail.com'),
(2, 'Juan Torres', 'juan@gmail.com'),
(3, 'Laura Díaz', 'laura@gmail.com');

INSERT INTO Curso VALUES 
(1, 'Inglés Básico', 'Curso introductorio al inglés.'),
(2, 'Español Intermedio', 'Mejora tu nivel de español.'),
(3, 'Francés para Viajeros', 'Francés básico para turistas.');

INSERT INTO Leccion VALUES 
(1, 1, 'Saludos y Presentaciones', 'Contenido de la lección 1'),
(2, 2, 'Tiempos Verbales', 'Contenido de la lección 2'),
(3, 3, 'Frases en el aeropuerto', 'Contenido de la lección 3');

INSERT INTO Examen VALUES 
(1, 1, 1, 85.5, '2025-06-10'),
(2, 2, 2, 90.0, '2025-06-11'),
(3, 3, 3, 78.0, '2025-06-12');

INSERT INTO Idioma VALUES 
(1, 'Inglés', 'EN'),
(2, 'Español', 'ES'),
(3, 'Francés', 'FR');

INSERT INTO usuario_curso VALUES 
(1, 1, '2025-06-01'),
(2, 2, '2025-06-02'),
(3, 3, '2025-06-03');

INSERT INTO curso_idioma VALUES 
(1, 1), -- Inglés
(2, 2), -- Español
(3, 3); -- Francés