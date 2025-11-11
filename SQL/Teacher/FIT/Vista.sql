USE DDL_creacion;
GO

CREATE VIEW vw_OcultarDatos 
AS
SELECT id_persona, nombre, apellido,
    LEFT(correo, 3) + '***@***' AS correo,
    '****' AS telefono
FROM Persona;
GO

SELECT * FROM vw_OcultarDatos;
