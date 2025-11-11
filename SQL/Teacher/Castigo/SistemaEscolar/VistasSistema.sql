CREATE OR ALTER VIEW Vista_CursosProfesores AS
SELECT c.NombreCurso, c.Creditos, d.NombreDepartamento, p.Nombre AS Profesor
FROM Cursos c
INNER JOIN Departamentos d ON c.IdDepartamento = d.IdDepartamento
INNER JOIN Profesores p ON p.IdDepartamento = d.IdDepartamento;

CREATE OR ALTER VIEW Vista_EstudiantesCursos AS
SELECT e.Nombre AS Estudiante, c.NombreCurso, i.FechaInscripcion
FROM Inscripciones i
INNER JOIN Estudiantes e ON i.IdEstudiante = e.IdEstudiante
INNER JOIN Cursos c ON i.IdCurso = c.IdCurso;

CREATE OR ALTER VIEW Vista_HorariosAulas AS
SELECT h.DiaSemana, h.HoraInicio, h.HoraFin, a.Numero AS Aula, p.Nombre AS Profesor, c.NombreCurso
FROM Horarios h
INNER JOIN Aulas a ON h.IdAula = a.IdAula
INNER JOIN Profesores p ON h.IdProfesor = p.IdProfesor
INNER JOIN Cursos c ON h.IdCurso = c.IdCurso;

CREATE OR ALTER VIEW Vista_ProfesoresDepartamentos AS
SELECT p.Nombre AS Profesor, p.Especialidad, d.NombreDepartamento
FROM Profesores p
INNER JOIN Departamentos d ON p.IdDepartamento = d.IdDepartamento;

CREATE OR ALTER VIEW Vista_EstudiantesGeneros AS
SELECT Genero, COUNT(*) AS TotalEstudiantes
FROM Estudiantes
GROUP BY Genero;
