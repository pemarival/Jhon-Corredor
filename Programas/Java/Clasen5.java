package Java;

//Reporte curso
public class Clasen5 extends Clasea5 implements Interfaz5 {
    private String nombreCurso;

    public Clasen5(String fechaGeneracion, String nombreCurso) {
        super(fechaGeneracion);
        this.nombreCurso = nombreCurso;
    }

    @Override
    public void generar() {
        //Generar reporte
        System.out.println("Generando reporte del curso: " + nombreCurso + " el día " + fechaGeneracion);
    }

    @Override
    public void enviarPorCorreo(String destinatario) {
        //Enviar por correo
        System.out.println("Enviando reporte del curso '" + nombreCurso + "' a " + destinatario);
    }

    @Override
    public void exportarPDF() {
        //Exportar PDF
        System.out.println("Exportando reporte del curso '" + nombreCurso + "' a PDF.");
    }
}
