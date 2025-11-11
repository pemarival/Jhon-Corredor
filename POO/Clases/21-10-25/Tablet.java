public class Tablet {

    // Atributos
    String material;
    String forma;
    String color;

    // Constructor
    public Tablet(String material, String forma, String color) {
        this.material = material;
        this.forma = forma;
        this.color = color;
    }

    // Método
    public void investigar() {
        System.out.println("La tablet de material " + material + ", forma " + forma + " y color " + color + " está investigando.");
    }
}