CREATE OR ALTER VIEW Vista_AnimalesHabitat AS
SELECT 
    a.NombreAnimal,
    e.NombreComun AS Especie,
    h.NombreHabitat AS Habitat,
    h.TipoHabitat
FROM Animales a
JOIN Especies e ON a.IdEspecie = e.IdEspecie
JOIN Habitats h ON a.IdHabitat = h.IdHabitat;

CREATE OR ALTER VIEW Vista_Alimentaciones AS
SELECT 
    al.NombreAnimal,
    alime.NombreAlimento,
    alime.TipoAlimento,
    a.Cantidad,
    a.FechaAlimentacion
FROM Alimentaciones a
JOIN Animales al ON a.IdAnimal = al.IdAnimal
JOIN Alimentos alime ON a.IdAlimento = alime.IdAlimento;

CREATE OR ALTER VIEW Vista_CantidadAnimalesPorEspecie AS
SELECT 
    e.NombreComun AS Especie,
    COUNT(a.IdAnimal) AS CantidadAnimales
FROM Animales a
JOIN Especies e ON a.IdEspecie = e.IdEspecie
GROUP BY e.NombreComun;

CREATE OR ALTER VIEW Vista_CuidadoresAlimentaciones AS
SELECT 
    c.NombreCuidador,
    COUNT(a.IdAnimal) AS CantidadAnimalesAlimentados
FROM Cuidadores c
JOIN Alimentaciones a ON 1=1 
GROUP BY c.NombreCuidador;

CREATE OR ALTER VIEW Vista_VisitasDiarias AS
SELECT 
    FechaVisita,
    CantidadVisitantes
FROM Visitas
ORDER BY FechaVisita;
