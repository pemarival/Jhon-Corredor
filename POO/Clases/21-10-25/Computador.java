public class Computador {

    // Atributos
    String marca;
    String tamaño;
    String tipo;

    // Constructor
    public Computador(String marca, String tamaño, String tipo) {
        this.marca = marca;
        this.tamaño = tamaño;
        this.tipo = tipo;
    }

    // Método 
    public void investigar() {
        System.out.println("El computador de marca " + marca + " está investigando.");
    }
}
