USE DDL_creacion;

INSERT INTO Feria VALUES
(1, 'Bogotá', '2025-01-10', '2025-01-15'),
(2, 'Medellín', '2025-02-05', '2025-02-10'),
(3, 'Cali', '2025-03-12', '2025-03-18'),
(4, 'Barranquilla', '2025-04-01', '2025-04-06'),
(5, 'Cartagena', '2025-05-15', '2025-05-20'),
(6, 'Bucaramanga', '2025-06-01', '2025-06-07'),
(7, 'Pereira', '2025-07-09', '2025-07-14'),
(8, 'Manizales', '2025-08-02', '2025-08-08'),
(9, 'Santa Marta', '2025-09-10', '2025-09-16'),
(10, 'Cúcuta', '2025-10-05', '2025-10-11');

INSERT INTO Persona VALUES
(1, 'Carlos', 'Pérez', '1001', 'carlos@tech.com', '3101111111'),
(2, 'María', 'Gómez', '1002', 'maria@ai.com', '3102222222'),
(3, 'Andrés', 'López', '1003', 'andres@cloud.com', '3103333333'),
(4, 'Luisa', 'Martínez', '1004', 'luisa@iot.com', '3104444444'),
(5, 'Jorge', 'Ramírez', '1005', 'jorge@robotics.com', '3105555555'),
(6, 'Ana', 'Hernández', '1006', 'ana@blockchain.com', '3106666666'),
(7, 'Felipe', 'Jiménez', '1007', 'felipe@vr.com', '3107777777'),
(8, 'Claudia', 'Torres', '1008', 'claudia@ar.com', '3108888888'),
(9, 'Sofía', 'Moreno', '1009', 'sofia@data.com', '3109999999'),
(10, 'Ricardo', 'Vargas', '1010', 'ricardo@cyber.com', '3110000000');

INSERT INTO TipoVisitante VALUES
(1, 'Estudiante de Tecnología'),
(2, 'Docente Universitario'),
(3, 'Investigador'),
(4, 'Desarrollador'),
(5, 'Ingeniero de Sistemas'),
(6, 'Prensa Tecnológica'),
(7, 'Inversionista'),
(8, 'Empresario'),
(9, 'Hacker Ético'),
(10, 'Científico de Datos');

INSERT INTO Tematica VALUES
(1, 'General'),
(2, 'Estudiante'),
(3, 'VIP'),
(4, 'General'),
(5, 'Estudiante'),
(6, 'VIP'),
(7, 'General'),
(8, 'Estudiante'),
(9, 'VIP'),
(10, 'General');

INSERT INTO Empresa VALUES
(1, 'AI Solutions'),
(2, 'CyberSafe'),
(3, 'BlockChain Labs'),
(4, 'IoT Global'),
(5, 'VR World'),
(6, 'AR Vision'),
(7, 'DataScience Corp'),
(8, 'RoboTech'),
(9, 'CloudNet'),
(10, 'GreenEnergy Tech');

INSERT INTO Demostracion VALUES
(1, 'Asistente Virtual con IA'),
(2, 'Firewall Inteligente'),
(3, 'Sistema Financiero Blockchain'),
(4, 'Casa Inteligente IoT'),
(5, 'Videojuego VR'),
(6, 'Aplicación AR'),
(7, 'Análisis de Big Data en tiempo real'),
(8, 'Robot Autónomo'),
(9, 'Nube Híbrida'),
(10, 'Panel Solar Inteligente');

INSERT INTO Charla VALUES
(1, 'Futuro de la Inteligencia Artificial'),
(2, 'Protección de Datos en la Era Digital'),
(3, 'Aplicaciones del Blockchain'),
(4, 'IoT y Ciudades Inteligentes'),
(5, 'Realidad Virtual en la Educación'),
(6, 'Avances en Realidad Aumentada'),
(7, 'Big Data y Machine Learning'),
(8, 'El Futuro de la Robótica'),
(9, 'Migración a la Nube'),
(10, 'Tecnología y Energía Verde');

INSERT INTO Responsable VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10);

INSERT INTO Ponente VALUES
(1, 2),
(2, 4),
(3, 6),
(4, 8),
(5, 10),
(6, 1),
(7, 3),
(8, 5),
(9, 7),
(10, 9);

INSERT INTO Visitante VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 3),
(4, 4, 4),
(5, 5, 5),
(6, 6, 6),
(7, 7, 7),
(8, 8, 8),
(9, 9, 9),
(10, 10, 10);

INSERT INTO Pabellon VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 3),
(4, 4, 4),
(5, 5, 5),
(6, 6, 6),
(7, 7, 7),
(8, 8, 8),
(9, 9, 9),
(10, 10, 10);

INSERT INTO Stand VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 3),
(4, 4, 4),
(5, 5, 5),
(6, 6, 6),
(7, 7, 7),
(8, 8, 8),
(9, 9, 9),
(10, 10, 10);

INSERT INTO Producto VALUES
(1, 'Chip IA-X1', 1, 1),
(2, 'Software Antivirus Pro', 2, 2),
(3, 'Cartera Digital Blockchain', 3, 3),
(4, 'Sensor IoT Hogar', 4, 4),
(5, 'Casco VR Ultra', 5, 5),
(6, 'Gafas AR Vision', 6, 6),
(7, 'Plataforma Big Data', 7, 7),
(8, 'Robot Industrial', 8, 8),
(9, 'Servidor Cloud', 9, 9),
(10, 'Batería Solar Eco', 10, 10);

INSERT INTO Registro VALUES
(1, 'Sí', 1, 1, 1, 1, 1, 1),
(2, 'No', 2, 2, 2, 2, 2, 2),
(3, 'Sí', 3, 3, 3, 3, 3, 3),
(4, 'No', 4, 4, 4, 4, 4, 4),
(5, 'Sí', 5, 5, 5, 5, 5, 5),
(6, 'No', 6, 6, 6, 6, 6, 6),
(7, 'Sí', 7, 7, 7, 7, 7, 7),
(8, 'No', 8, 8, 8, 8, 8, 8),
(9, 'Sí', 9, 9, 9, 9, 9, 9),
(10, 'No', 10, 10, 10, 10, 10, 10);

UPDATE Empresa SET nombre = 'AI Global Solutions' WHERE id_empresa = 1;
UPDATE Persona SET correo = 'luisa.martinez@iotglobal.com' WHERE id_persona = 4;
UPDATE Producto SET nombre = 'Servidor Cloud Pro' WHERE id_producto = 9;

DELETE FROM Registro WHERE id_registro = 10;
DELETE FROM Producto WHERE id_producto = 8;
DELETE FROM Demostracion WHERE id_demostracion = 7;
