package Java;

//Material PDF
public class Clasen4 extends Clasea4 implements Interfaz4 {
    private int numPaginas;

    public Clasen4(String titulo,String autor, int numPaginas) {
        super(titulo, autor);
        this.numPaginas = numPaginas;
    }

    @Override
    public void mostrar() {
        //Muestra PDF
        System.out.println("Abriendo PDF: " + titulo);
    }

    @Override
    public void descargar() {
        //Descarga PDF
        System.out.println("Descargando PDF: " + titulo);
    }

    @Override
    public void abrir() {
        //Abre PDF
        System.out.println("Abriendo PDF: " + titulo);
    }

    @Override
    public void imprimir() {
        //Imprime PDF
        System.out.println("Imprimiendo PDF: " + titulo);
    }
}
