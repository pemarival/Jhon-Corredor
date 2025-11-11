CREATE DATABASE Reportes;
USE Reportes;

SELECT DISTINCT 
tipo_de_tematica
FROM Tematica;

SELECT COUNT(id_persona) AS Total_personas
FROM Persona;

SELECT nombre, apellido
FROM Persona
ORDER BY nombre ASC, apellido ASC;

SELECT id_producto, nombre
FROM Producto
WHERE id_producto IN (1, 3, 5, 7);

SELECT id_charla, nombre
FROM Charla
WHERE nombre LIKE '%Futuro%';

/**/

SELECT 
    s.id_stand AS StandID,
    e.nombre AS NombreEmpresa,
    p.id_pabellon AS PabellonID
FROM 
    Stand s
JOIN 
    Empresa e ON s.id_empresa = e.id_empresa
JOIN 
    Pabellon p ON s.id_pabellon = p.id_pabellon;

/**/

SELECT 
    c.nombre AS NombreCharla,
    p.nombre + p.apellido AS NombrePonente
FROM 
    Registro r
JOIN 
    Charla c ON r.id_charla = c.id_charla
JOIN 
    Ponente po ON r.id_ponente = po.id_ponente
JOIN 
    Persona p ON po.id_persona = p.id_persona;
