        CREATE VIEW vw_LibrosPorCategoria AS
        SELECT c.NombreCategoria, COUNT(l.IdLibro) AS TotalLibros
        FROM Categorias c
        LEFT JOIN Libros l ON c.IdCategoria = l.IdCategoria
        GROUP BY c.NombreCategoria;
   
        CREATE VIEW vw_PrestamosPorUsuario AS
        SELECT u.Nombre AS Usuario, COUNT(p.IdPrestamo) AS TotalPrestamos
        FROM Usuarios u
        LEFT JOIN Prestamos p ON u.IdUsuario = p.IdUsuario
        GROUP BY u.Nombre;

        CREATE VIEW vw_AutoresLibros AS
        SELECT a.NombreAutor, COUNT(l.IdLibro) AS TotalLibros
        FROM Autores a
        LEFT JOIN Libros l ON a.IdAutor = l.IdAutor
        GROUP BY a.NombreAutor;
  
        CREATE VIEW vw_EmpleadosPrestamos AS
        SELECT e.Nombre AS Empleado, e.Cargo, COUNT(p.IdPrestamo) AS TotalPrestamos
        FROM Empleados e
        LEFT JOIN Prestamos p ON e.IdEmpleado = p.IdEmpleado
        GROUP BY e.Nombre, e.Cargo;

        CREATE VIEW vw_PrestamosSucursales AS
        SELECT s.NombreSucursal, COUNT(p.IdPrestamo) AS TotalPrestamos
        FROM Sucursales s
        LEFT JOIN Prestamos p ON s.IdSucursal = p.IdSucursal
        GROUP BY s.NombreSucursal;
