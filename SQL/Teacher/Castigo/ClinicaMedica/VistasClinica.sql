        CREATE VIEW vw_PacientesCitasDoctores AS
        SELECT p.Nombre AS Paciente, c.Fecha, c.Hora, d.Nombre AS Doctor, e.NombreEspecialidad
        FROM Citas c
        INNER JOIN Pacientes p ON c.IdPaciente = p.IdPaciente
        INNER JOIN Doctores d ON c.IdDoctor = d.IdDoctor
        INNER JOIN Especialidades e ON d.IdEspecialidad = e.IdEspecialidad;
    
        CREATE VIEW vw_ConsultoriosOcupados AS
        SELECT co.Numero, co.Piso, COUNT(c.IdCita) AS TotalCitas
        FROM Consultorios co
        LEFT JOIN Citas c ON co.IdConsultorio = c.IdConsultorio
        GROUP BY co.Numero, co.Piso;
 
        CREATE VIEW vw_DoctorAtenciones AS
        SELECT d.Nombre AS Doctor, e.NombreEspecialidad, COUNT(c.IdCita) AS NumeroCitas
        FROM Doctores d
        LEFT JOIN Citas c ON d.IdDoctor = c.IdDoctor
        INNER JOIN Especialidades e ON d.IdEspecialidad = e.IdEspecialidad
        GROUP BY d.Nombre, e.NombreEspecialidad;

        CREATE VIEW vw_TratamientosCostos AS
        SELECT c.IdCita, p.Nombre AS Paciente, SUM(t.Costo) AS TotalTratamientos
        FROM Tratamientos t
        INNER JOIN Citas c ON t.IdCita = c.IdCita
        INNER JOIN Pacientes p ON c.IdPaciente = p.IdPaciente
        GROUP BY c.IdCita, p.Nombre;
   
        CREATE VIEW vw_RecetasPorPaciente AS
        SELECT p.Nombre AS Paciente, r.Medicamento, r.Dosis, r.Duracion
        FROM RecetasMedicas r
        INNER JOIN Citas c ON r.IdCita = c.IdCita
        INNER JOIN Pacientes p ON c.IdPaciente = p.IdPaciente;