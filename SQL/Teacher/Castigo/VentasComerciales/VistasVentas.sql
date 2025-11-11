CREATE OR ALTER VIEW Vista_VentasClientes AS
SELECT v.IdVenta, v.Fecha, c.Nombre AS Cliente, v.MetodoPago, v.Total
FROM Ventas v
INNER JOIN Clientes c ON v.IdCliente = c.IdCliente;
GO

CREATE OR ALTER VIEW Vista_EmpleadosSucursales AS
SELECT e.Nombre AS Empleado, e.Cargo, s.Nombre AS Sucursal, s.Ciudad
FROM Empleados e
INNER JOIN Sucursales s ON e.SucursalID = s.IdSucursal;
GO

CREATE OR ALTER VIEW Vista_ProductosCategorias AS
SELECT p.NombreProducto, p.Precio, cp.NombreCategoria
FROM Productos p
INNER JOIN CategoriasProducto cp ON p.IdCategoria = cp.IdCategoria;
GO

CREATE OR ALTER VIEW Vista_DetallesVentas AS
SELECT dv.IdDetalle, v.Fecha, c.Nombre AS Cliente, p.NombreProducto, dv.Cantidad, dv.Subtotal
FROM DetallesVenta dv
INNER JOIN Ventas v ON dv.IdVenta = v.IdVenta
INNER JOIN Clientes c ON v.IdCliente = c.IdCliente
INNER JOIN Productos p ON dv.IdProducto = p.IdProducto;
GO

CREATE OR ALTER VIEW Vista_ResumenVentas AS
SELECT c.Nombre AS Cliente, SUM(dv.Subtotal) AS TotalGastado
FROM DetallesVenta dv
INNER JOIN Ventas v ON dv.IdVenta = v.IdVenta
INNER JOIN Clientes c ON v.IdCliente = c.IdCliente
GROUP BY c.Nombre;
GO