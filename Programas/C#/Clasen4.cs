//Material PDF
public class Clasen4 : Clasea4, Interfaz4 {
    private int numPaginas;

    public Clasen4(string titulo, string autor, int numPaginas) : base(titulo, autor) {
        this.numPaginas = numPaginas;
    }

    public override void Mostrar() {
        System.Console.WriteLine("Abriendo PDF: " + titulo);
    }

    public void Descargar() {
        System.Console.WriteLine("Descargando PDF: " + titulo);
    }

    public void Abrir() {
        System.Console.WriteLine("Abriendo PDF: " + titulo);
    }

    public void Imprimir() {
        System.Console.WriteLine("Imprimiendo PDF: " + titulo);
    }
}