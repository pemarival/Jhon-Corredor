//Reporte curso
public class Clasen5 : Clasea5, Interfaz5 {
    private string nombreCurso;

    public Clasen5(string fechaGeneracion, string nombreCurso) : base(fechaGeneracion) {
        this.nombreCurso = nombreCurso;
    }

    public override void Generar() {
        System.Console.WriteLine($"Generando reporte del curso: {nombreCurso} el día {fechaGeneracion}");
    }

    public void EnviarPorCorreo(string destinatario) {
        System.Console.WriteLine($"Enviando reporte del curso '{nombreCurso}' a {destinatario}");
    }

    public void ExportarPDF() {
        System.Console.WriteLine($"Exportando reporte del curso '{nombreCurso}' a PDF.");
    }
}