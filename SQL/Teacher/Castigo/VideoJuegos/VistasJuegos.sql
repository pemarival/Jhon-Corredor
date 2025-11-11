CREATE OR ALTER VIEW Vista_JuegosPlataformas AS
SELECT j.Titulo, p.NombrePlataforma, d.NombreDesarrolladora, j.Precio
FROM Juegos j
INNER JOIN Plataformas p ON j.IdPlataforma = p.IdPlataforma
INNER JOIN Desarrolladoras d ON j.IdDesarrolladora = d.IdDesarrolladora;

CREATE OR ALTER VIEW Vista_ResenasUsuarios AS
SELECT r.IdResena, u.NombreUsuario, j.Titulo, r.Puntuacion, r.Comentario, r.FechaResena
FROM Resenas r
INNER JOIN Usuarios u ON r.IdUsuario = u.IdUsuario
INNER JOIN Juegos j ON r.IdJuego = j.IdJuego;


CREATE OR ALTER VIEW Vista_PrestamosUsuarios AS
SELECT p.IdPrestamo, u.NombreUsuario, j.Titulo, p.FechaPrestamo, p.FechaDevolucion
FROM Prestamos p
INNER JOIN Usuarios u ON p.IdUsuario = u.IdUsuario
INNER JOIN Juegos j ON p.IdJuego = j.IdJuego;

CREATE OR ALTER VIEW Vista_CategoriasJuegos AS
SELECT c.NombreCategoria, COUNT(j.IdJuego) AS TotalJuegos
FROM Categorias c
LEFT JOIN Juegos j ON c.IdCategoria = j.IdCategoria
GROUP BY c.NombreCategoria;

CREATE OR ALTER VIEW Vista_PuntuacionPromedioJuegos AS
SELECT j.Titulo, AVG(r.Puntuacion) AS PromedioPuntuacion
FROM Juegos j
LEFT JOIN Resenas r ON j.IdJuego = r.IdJuego
GROUP BY j.Titulo;