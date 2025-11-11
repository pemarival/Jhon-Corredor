CREATE OR ALTER VIEW Vista_PedidosClientes AS
SELECT p.IdPedido, c.Nombre AS Cliente, m.NumeroMesa, e.Nombre AS Empleado, p.FechaPedido
FROM Pedidos p
INNER JOIN Clientes c ON p.IdCliente = c.IdCliente
INNER JOIN Mesas m ON p.IdMesa = m.IdMesa
INNER JOIN Empleados e ON p.IdEmpleado = e.IdEmpleado;


CREATE OR ALTER VIEW Vista_FacturasPedidos AS
SELECT f.IdFactura, p.IdPedido, f.Total, f.FechaFactura, c.Nombre AS Cliente
FROM Facturas f
INNER JOIN Pedidos p ON f.IdPedido = p.IdPedido
INNER JOIN Clientes c ON p.IdCliente = c.IdCliente;


CREATE OR ALTER VIEW Vista_PlatosCategorias AS
SELECT pl.NombrePlato, pl.Precio, cp.NombreCategoria
FROM Platos pl
INNER JOIN CategoriasPlatos cp ON pl.IdCategoria = cp.IdCategoria;


CREATE OR ALTER VIEW Vista_EmpleadosCargo AS
SELECT Nombre, Cargo, FechaIngreso
FROM Empleados;


CREATE OR ALTER VIEW Vista_MesasPedidos AS
SELECT m.NumeroMesa, m.Capacidad, COUNT(p.IdPedido) AS TotalPedidos
FROM Mesas m
LEFT JOIN Pedidos p ON m.IdMesa = p.IdMesa
GROUP BY m.NumeroMesa, m.Capacidad;
