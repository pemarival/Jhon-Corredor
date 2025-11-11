        CREATE VIEW vw_ProyectosPorCliente AS
        SELECT c.Nombre AS Cliente, COUNT(p.IdProyecto) AS TotalProyectos
        FROM Clientes c
        LEFT JOIN Proyectos p ON c.IdCliente = p.IdCliente
        GROUP BY c.Nombre;

        CREATE VIEW vw_EmpleadosPorDepartamento AS
        SELECT d.NombreDepartamento, COUNT(e.IdEmpleado) AS TotalEmpleados
        FROM Departamentos d
        LEFT JOIN Empleados e ON d.IdDepartamento = e.IdDepartamento
        GROUP BY d.NombreDepartamento;

        CREATE VIEW vw_TareasPorProyecto AS
        SELECT p.NombreProyecto, COUNT(t.IdTarea) AS TotalTareas
        FROM Proyectos p
        LEFT JOIN Tareas t ON p.IdProyecto = t.IdProyecto
        GROUP BY p.NombreProyecto;

        CREATE VIEW vw_TareasPorEstado AS
        SELECT e.NombreEstado, COUNT(t.IdTarea) AS TotalTareas
        FROM EstadosTarea e
        LEFT JOIN Tareas t ON e.IdEstado = t.IdEstado
        GROUP BY e.NombreEstado;
 
        CREATE VIEW vw_AsignacionesPorEmpleado AS
        SELECT emp.Nombre AS Empleado, COUNT(a.IdAsignacion) AS TotalAsignaciones
        FROM Empleados emp
        LEFT JOIN Asignaciones a ON emp.IdEmpleado = a.IdEmpleado
        GROUP BY emp.Nombre;
