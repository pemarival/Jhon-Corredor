public class Enchufe {

    // Atributos
    String marca;
    String color;
    String costo;

    // Constructor
    public Enchufe(String marca, String color, String costo) {
        this.marca = marca;
        this.color = color;
        this.costo = costo;
    }

    // Método
    public void conectar() {
        System.out.println("El enchufe de marca " + marca + ", color " + color + " y costo " + costo + " está conectado.");
    }
}