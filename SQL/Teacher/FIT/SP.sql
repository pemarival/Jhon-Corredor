USE DDL_creacion;
GO

CREATE PROCEDURE sp_ListarFeriaPorFecha
AS
BEGIN
	SELECT * FROM Feria
    WHERE fecha_inicio BETWEEN '2025-01-10' AND '2025-05-15';
END;
GO

EXEC sp_ListarFeria;

/**/

USE DDL_creacion;
GO

CREATE PROCEDURE sp_BuscarPersonaPorDNI
    @DNI VARCHAR(100)
AS
BEGIN
    SELECT * 
    FROM Persona
    WHERE dni = @DNI;
END;
GO

EXEC sp_BuscarPersonaPorDNI @DNI = '1005';

/**/

select * from Producto;





