        CREATE VIEW vw_EventosPorDeporte AS
        SELECT d.NombreDeporte,
               COUNT(e.IdEvento) AS TotalEventos,
               MIN(e.FechaEvento) AS ProximaFecha
        FROM Deportes d
        LEFT JOIN Eventos e ON d.IdDeporte = e.IdDeporte
        GROUP BY d.NombreDeporte;

        CREATE VIEW vw_ParticipacionesPorAtleta AS
        SELECT a.IdAtleta,
               a.Nombre AS Atleta,
               a.Pais,
               COUNT(p.IdParticipacion) AS TotalParticipaciones
        FROM Atletas a
        LEFT JOIN Participaciones p ON a.IdAtleta = p.IdAtleta
        GROUP BY a.IdAtleta, a.Nombre, a.Pais;

        CREATE VIEW vw_ResultadosPodium AS
        SELECT ev.IdEvento,
               ev.NombreEvento,
               a.IdAtleta,
               a.Nombre AS Atleta,
               eq.IdEquipo,
               eq.NombreEquipo AS Equipo,
               r.Posicion,
               r.Tiempo,
               r.Puntos
        FROM Resultados r
        INNER JOIN Participaciones pa ON r.IdParticipacion = pa.IdParticipacion
        INNER JOIN Eventos ev ON pa.IdEvento = ev.IdEvento
        INNER JOIN Atletas a ON pa.IdAtleta = a.IdAtleta
        LEFT JOIN Equipos eq ON pa.IdEquipo = eq.IdEquipo
        WHERE r.Posicion <= 3;
  
        CREATE VIEW vw_EstadiosOcupacion AS
        SELECT es.IdEstadio,
               es.NombreEstadio,
               es.Ciudad,
               es.Capacidad,
               COUNT(ev.IdEvento) AS TotalEventos
        FROM Estadios es
        LEFT JOIN Eventos ev ON es.IdEstadio = ev.IdEstadio
        GROUP BY es.IdEstadio, es.NombreEstadio, es.Ciudad, es.Capacidad;
  
        CREATE VIEW vw_PuntosPorEquipo AS
        SELECT eq.IdEquipo,
               eq.NombreEquipo,
               ISNULL(SUM(r.Puntos),0) AS TotalPuntos,
               COUNT(r.IdResultado) AS ResultadosRegistrados
        FROM Equipos eq
        LEFT JOIN Participaciones pa ON eq.IdEquipo = pa.IdEquipo
        LEFT JOIN Resultados r ON pa.IdParticipacion = r.IdParticipacion
        GROUP BY eq.IdEquipo, eq.NombreEquipo;