public class Mouse {

    // Atributos
    String material;
    String forma;
    String color;

    // Constructor
    public Mouse(String material, String forma, String color) {
        this.material = material;
        this.forma = forma;
        this.color = color;
    }

    // Método
    public void usar() {
        System.out.println("El mouse de material " + material + ", forma " + forma + " y color " + color + " está siendo usado.");
    }
}