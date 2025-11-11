public class Silla {

    // Atributos
    String material;
    String forma;
    String color;

    // Constructor
    public Silla(String material, String forma, String color) {
        this.material = material;
        this.forma = forma;
        this.color = color;
    }

    // Método
    public void sostener() {
        System.out.println("La silla de material " + material + ", forma " + forma + " y color " + color + " está sosteniendo a alguien.");
    }
}
