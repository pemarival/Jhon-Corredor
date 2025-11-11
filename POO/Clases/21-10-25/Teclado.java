public class Teclado {

    // Atributos
    String codigo;
    String color;
    String marca;

    // Constructor
    public Teclado(String codigo, String color, String marca) {
        this.codigo = codigo;
        this.color = color;
        this.marca = marca;
    }

    // Método
    public void escribir() {
        System.out.println("El teclado de marca " + marca + ", color " + color + " y código " + codigo + " está escribiendo.");
    }
}
