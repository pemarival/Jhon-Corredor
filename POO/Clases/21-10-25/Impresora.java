public class Impresora {

    // Atributos
    String material;
    String forma;
    String color;

    // Constructor
    public Impresora(String material, String forma, String color) {
        this.material = material;
        this.forma = forma;
        this.color = color;
    }

    // Método
    public void imprimir() {
        System.out.println("La impresora de material " + material + ", forma " + forma + " y color " + color + " está imprimiendo.");
    }
}