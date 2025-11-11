CREATE DATABASE GestionProyectosDB;
USE GestionProyectosDB;

CREATE TABLE Clientes (
    IdCliente INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(100),
    Correo VARCHAR(100),
    Telefono VARCHAR(20)
);

CREATE TABLE Departamentos (
    IdDepartamento INT PRIMARY KEY IDENTITY(1,1),
    NombreDepartamento VARCHAR(100)
);

CREATE TABLE Empleados (
    IdEmpleado INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(100),
    Cargo VARCHAR(50),
    IdDepartamento INT,
    FOREIGN KEY (IdDepartamento) REFERENCES Departamentos(IdDepartamento)
);

CREATE TABLE Proyectos (
    IdProyecto INT PRIMARY KEY IDENTITY(1,1),
    NombreProyecto VARCHAR(100),
    IdCliente INT,
    FechaInicio DATE,
    FechaFin DATE,
    Presupuesto DECIMAL(15,2),
    FOREIGN KEY (IdCliente) REFERENCES Clientes(IdCliente)
);

CREATE TABLE EstadosTarea (
    IdEstado INT PRIMARY KEY IDENTITY(1,1),
    NombreEstado VARCHAR(50)
);

CREATE TABLE Tareas (
    IdTarea INT PRIMARY KEY IDENTITY(1,1),
    IdProyecto INT,
    Descripcion VARCHAR(255),
    FechaInicio DATE,
    FechaFin DATE,
    IdEstado INT,
    FOREIGN KEY (IdProyecto) REFERENCES Proyectos(IdProyecto),
    FOREIGN KEY (IdEstado) REFERENCES EstadosTarea(IdEstado)
);

CREATE TABLE Asignaciones (
    IdAsignacion INT PRIMARY KEY IDENTITY(1,1),
    IdTarea INT,
    IdEmpleado INT,
    FechaAsignacion DATE,
    FOREIGN KEY (IdTarea) REFERENCES Tareas(IdTarea),
    FOREIGN KEY (IdEmpleado) REFERENCES Empleados(IdEmpleado)
);

INSERT INTO Clientes (Nombre, Correo, Telefono) VALUES
('Empresa A', 'contacto@empresaA.com', '123456789'),
('Empresa B', 'contacto@empresaB.com', '987654321'),
('Empresa C', 'contacto@empresaC.com', '456789123'),
('Empresa D', 'contacto@empresaD.com', '321654987'),
('Empresa E', 'contacto@empresaE.com', '789123456'),
('Empresa F', 'contacto@empresaF.com', '654987321'),
('Empresa G', 'contacto@empresaG.com', '147258369'),
('Empresa H', 'contacto@empresaH.com', '369258147'),
('Empresa I', 'contacto@empresaI.com', '258369147'),
('Empresa J', 'contacto@empresaJ.com', '159753486');

INSERT INTO Departamentos (NombreDepartamento) VALUES
('Desarrollo'),
('Marketing'),
('Recursos Humanos'),
('Administración'),
('Ventas'),
('Finanzas'),
('Legal'),
('Soporte Técnico'),
('Investigación'),
('Calidad');

INSERT INTO Empleados (Nombre, Cargo, IdDepartamento) VALUES
('Juan Pérez', 'Desarrollador', 1),
('Ana López', 'Analista', 1),
('Carlos Martínez', 'Especialista Marketing', 2),
('Laura Gómez', 'Gerente RRHH', 3),
('Pedro Sánchez', 'Contador', 4),
('María Fernández', 'Ejecutiva de Ventas', 5),
('Luis Ramírez', 'Auditor', 6),
('Sofía Morales', 'Abogada', 7),
('Jorge Castillo', 'Soporte Técnico', 8),
('Elena Díaz', 'Investigadora', 9);

INSERT INTO Proyectos (NombreProyecto, IdCliente, FechaInicio, FechaFin, Presupuesto) VALUES
('Proyecto Alpha', 1, '2025-01-01', '2025-06-30', 150000.00),
('Proyecto Beta', 2, '2025-03-15', '2025-09-15', 90000.00),
('Proyecto Gamma', 3, '2025-05-01', '2025-12-31', 120000.00),
('Proyecto Delta', 4, '2025-02-01', '2025-07-31', 80000.00),
('Proyecto Épsilon', 5, '2025-04-10', '2025-10-10', 110000.00),
('Proyecto Zeta', 6, '2025-06-01', '2025-12-01', 95000.00),
('Proyecto Eta', 7, '2025-07-15', '2026-01-15', 130000.00),
('Proyecto Theta', 8, '2025-08-01', '2026-02-28', 140000.00),
('Proyecto Iota', 9, '2025-09-10', '2026-03-10', 100000.00),
('Proyecto Kappa', 10, '2025-10-05', '2026-04-05', 115000.00);

INSERT INTO EstadosTarea (NombreEstado) VALUES
('Pendiente'),
('En Progreso'),
('Completada'),
('Cancelada'),
('En Espera'),
('Revisada'),
('Aprobada'),
('Rechazada'),
('Suspendida'),
('Finalizada');

INSERT INTO Tareas (IdProyecto, Descripcion, FechaInicio, FechaFin, IdEstado) VALUES
(1, 'Diseño de arquitectura', '2025-01-05', '2025-02-28', 3),
(1, 'Desarrollo módulo 1', '2025-03-01', '2025-04-30', 2),
(2, 'Campaña publicitaria', '2025-03-20', '2025-06-15', 1),
(3, 'Reclutamiento personal', '2025-05-10', '2025-08-10', 2),
(4, 'Implementación base de datos', '2025-02-05', '2025-04-05', 3),
(5, 'Pruebas de sistema', '2025-05-20', '2025-06-30', 1),
(6, 'Capacitación de usuarios', '2025-07-01', '2025-07-31', 4),
(7, 'Análisis de requisitos', '2025-07-20', '2025-08-20', 5),
(8, 'Optimización del rendimiento', '2025-08-15', '2025-10-15', 2),
(9, 'Documentación técnica', '2025-09-01', '2025-09-30', 6);

INSERT INTO Asignaciones (IdTarea, IdEmpleado, FechaAsignacion) VALUES
(1, 1, '2025-01-05'),
(2, 2, '2025-03-01'),
(3, 3, '2025-03-20'),
(4, 4, '2025-05-10'),
(5, 5, '2025-02-05'),
(6, 6, '2025-05-20'),
(7, 7, '2025-07-01'),
(8, 8, '2025-07-20'),
(9, 9, '2025-08-15'),
(10, 10, '2025-09-01');

CREATE INDEX I_Clientes_Correo --busca el correo de los clientes
ON Clientes(Correo);

CREATE INDEX I_Empleados_Departamento --busca el id de los departamentos de los empleados
ON Empleados(IdDepartamento);

CREATE INDEX I_Proyectos_Cliente --busca el id del cliente de los proyectos
ON Proyectos(IdCliente);

CREATE INDEX I_Tareas_Proyecto --busca el id del proyecto en las tareas
ON Tareas(IdProyecto);

CREATE INDEX I_Asignaciones_Tarea_Empleado --busca el id de tareas y empleados de las asignaciones
ON Asignaciones(IdTarea, IdEmpleado);
