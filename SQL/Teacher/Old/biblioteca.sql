CREATE DATABASE biblioteca;
USE biblioteca;

CREATE TABLE reader (
id_reader INT PRIMARY KEY,
nombre VARCHAR(50),
direccion VARCHAR(100)
);

CREATE TABLE book (
id_book INT PRIMARY KEY,
titulo VARCHAR(100),
editorial VARCHAR(50),
anio_publicacion INT
);

CREATE TABLE author (
id_author INT PRIMARY KEY,
nombre VARCHAR(50)
);

CREATE TABLE category (
id_category INT PRIMARY KEY,
nombre VARCHAR(50)
);

CREATE TABLE loan (
id_loan INT PRIMARY KEY,
id_reader INT,
id_book INT,
fecha_prestamo DATE,
fecha_devolucion DATE,
FOREIGN KEY (id_reader) REFERENCES reader(id_reader),
FOREIGN KEY (id_book) REFERENCES book(id_book)
);

CREATE TABLE book_author (
id_book INT,
id_author INT,
FOREIGN KEY (id_book) REFERENCES book(id_book),
FOREIGN KEY (id_author) REFERENCES author(id_author)
);

CREATE TABLE book_category (
id_book INT,
id_category INT,
FOREIGN KEY (id_book) REFERENCES book(id_book),
FOREIGN KEY (id_category) REFERENCES category(id_category)
);

INSERT INTO reader VALUES 
(1, 'Laura Torres', 'Calle 5 #12-45'),
(2, 'Miguel Rojas', 'Av. 3 Sur #18-22'),
(3, 'Ana Méndez', 'Cra. 10 #45-66');

INSERT INTO book VALUES 
(1, 'Cien años de soledad', 'Sudamericana', 1967),
(2, 'El principito', 'Reynal & Hitchcock', 1943),
(3, 'Don Quijote de la Mancha', 'Francisco de Robles', 1605);

INSERT INTO author VALUES 
(1, 'Gabriel García Márquez'),
(2, 'Antoine de Saint-Exupéry'),
(3, 'Miguel de Cervantes');

INSERT INTO category VALUES 
(1, 'Novela'),
(2, 'Ficción'),
(3, 'Clásico');

INSERT INTO loan VALUES 
(1, 1, 1, '2025-06-01', '2025-06-10'),
(2, 2, 2, '2025-06-03', '2025-06-12'),
(3, 3, 3, '2025-06-05', '2025-06-15');

INSERT INTO book_author VALUES
(1, 1), -- Cien años de soledad → García Márquez
(2, 2), -- El principito → Saint-Exupéry
(3, 3); -- Don Quijote → Cervantes

INSERT INTO book_category VALUES 
(1, 1), -- Novela
(1, 3), -- Clásico
(2, 2); -- Ficción
