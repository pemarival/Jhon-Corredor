CREATE DATABASE redsocial;
USE redsocial;

CREATE TABLE Usuario (
  id_usuario INT PRIMARY KEY,
  nombre VARCHAR(100),
  correo VARCHAR(100),
  fecha_registro DATE
);

CREATE TABLE Publicacion (
  id_publicacion INT PRIMARY KEY,
  id_usuario INT,
  contenido TEXT,
  fecha_publicacion DATETIME,
  FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario)
);

CREATE TABLE Comentario (
  id_comentario INT PRIMARY KEY,
  id_usuario INT,
  id_publicacion INT,
  contenido TEXT,
  fecha_comentario DATETIME,
  FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario),
  FOREIGN KEY (id_publicacion) REFERENCES Publicacion(id_publicacion)
);

CREATE TABLE Reaccion (
  id_reaccion INT PRIMARY KEY,
  tipo VARCHAR(50)  -- Ej: 'Me gusta', 'Me encanta', 'Me enoja'
);

CREATE TABLE Hashtag (
  id_hashtag INT PRIMARY KEY,
  etiqueta VARCHAR(50)
);

CREATE TABLE usuario_reaccion (
  id_usuario INT,
  id_publicacion INT,
  id_reaccion INT,
  fecha_reaccion DATETIME,
  FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario),
  FOREIGN KEY (id_publicacion) REFERENCES Publicacion(id_publicacion),
  FOREIGN KEY (id_reaccion) REFERENCES Reaccion(id_reaccion)
);


CREATE TABLE publicacion_hashtag (
  id_publicacion INT,
  id_hashtag INT,
  FOREIGN KEY (id_publicacion) REFERENCES Publicacion(id_publicacion),
  FOREIGN KEY (id_hashtag) REFERENCES Hashtag(id_hashtag)
);

INSERT INTO Usuario VALUES 
(1, 'Ana López', 'ana@example.com', '2024-01-10'),
(2, 'Carlos Ruiz', 'carlos@example.com', '2024-02-15'),
(3, 'Laura Gómez', 'laura@example.com', '2024-03-20');

INSERT INTO Publicacion VALUES 
(1, 1, '¡Hola mundo!', '2025-06-10 14:00:00'),
(2, 2, 'Me encanta programar en SQL', '2025-06-11 09:30:00'),
(3, 3, '¿Alguien quiere colaborar en un proyecto?', '2025-06-12 16:45:00');

INSERT INTO Comentario VALUES 
(1, 2, 1, '¡Bienvenida!', '2025-06-10 14:10:00'),
(2, 1, 2, '¡Yo también!', '2025-06-11 10:00:00'),
(3, 3, 2, 'Cuenta conmigo.', '2025-06-11 11:15:00');

INSERT INTO Reaccion VALUES 
(1, 'Me gusta'),
(2, 'Me encanta'),
(3, 'Me enoja');

INSERT INTO Hashtag VALUES 
(1, '#Bienvenida'),
(2, '#SQL'),
(3, '#Colaboración');

INSERT INTO usuario_reaccion VALUES 
(1, 2, 2, '2025-06-11 10:05:00'),  -- Ana → Publicación 2 → Me encanta
(2, 1, 1, '2025-06-10 14:12:00'),  -- Carlos → Publicación 1 → Me gusta
(3, 2, 3, '2025-06-11 12:00:00');  -- Laura → Publicación 2 → Me enoja

INSERT INTO publicacion_hashtag VALUES 
(1, 1),  -- Publicación 1 → #Bienvenida
(2, 2),  -- Publicación 2 → #SQL
(3, 3);  -- Publicación 3 → #Colaboración
