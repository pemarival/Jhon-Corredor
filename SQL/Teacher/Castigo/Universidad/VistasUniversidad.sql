CREATE OR ALTER VIEW Vista_CursosDepartamentosProfesores AS
SELECT cu.NombreCurso, cu.Creditos, d.NombreDepartamento, p.NombreProfesor
FROM Cursos cu
INNER JOIN Departamentos d ON cu.IdDepartamento = d.IdDepartamento
INNER JOIN Profesores p ON cu.IdProfesor = p.IdProfesor;

CREATE OR ALTER VIEW Vista_EstudiantesMatriculas AS
SELECT e.Nombre, e.Apellido, m.FechaMatricula, c.NombreCurso
FROM Matriculas m
INNER JOIN Estudiantes e ON m.IdEstudiante = e.IdEstudiante
INNER JOIN Cursos c ON m.IdCurso = c.IdCurso;

CREATE OR ALTER VIEW Vista_AulasCursos AS
SELECT a.NumeroAula, a.Capacidad, a.Edificio, cu.NombreCurso
FROM Aulas a
INNER JOIN Cursos cu ON cu.IdAula = a.IdAula;

CREATE OR ALTER VIEW Vista_CalificacionesEstudiantes AS
SELECT e.Nombre, e.Apellido, c.Nota, cu.NombreCurso
FROM Calificaciones c
INNER JOIN Matriculas m ON c.IdMatricula = m.IdMatricula
INNER JOIN Estudiantes e ON m.IdEstudiante = e.IdEstudiante
INNER JOIN Cursos cu ON m.IdCurso = cu.IdCurso;

CREATE OR ALTER VIEW Vista_DepartamentosProfesores AS
SELECT d.NombreDepartamento, d.Edificio, p.NombreProfesor, p.Email
FROM Departamentos d
INNER JOIN Profesores p ON p.IdDepartamento = d.IdDepartamento;
