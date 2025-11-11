USE DDL_creacion;
GO

CREATE OR ALTER TRIGGER t_inserta
ON Prueba
AFTER INSERT
AS 
  BEGIN
	   DECLARE @usuario VARCHAR(30);
	   SET @usuario = SUSER_NAME();
	   INSERT INTO Log VALUES(@usuario, GETDATE(), 'Insert');
END;

/**/

GO

CREATE OR ALTER TRIGGER t_update
ON Prueba
AFTER UPDATE
AS 
  BEGIN
	   DECLARE @usuario VARCHAR(30);
	   SET @usuario = SUSER_NAME();
	   INSERT INTO Log VALUES(@usuario, GETDATE(), 'Update');
END;

/**/ 

GO

CREATE OR ALTER TRIGGER t_delete
ON Prueba
AFTER DELETE
AS 
  BEGIN
	   DECLARE @usuario VARCHAR(30);
	   SET @usuario = SUSER_NAME();
	   INSERT INTO Log VALUES(@usuario, GETDATE(), 'Delete');
END;

select*from Prueba;
select*from Log;

INSERT INTO Log VALUES(@usuario, GETDATE(), 'Insert');
UPDATE Prueba SET id = 3 WHERE id=5;
DELETE FROM Prueba WHERE id=3;

