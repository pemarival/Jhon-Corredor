public class Recogedor {

    // Atributos
    String material;
    String forma;
    String color;

    // Constructor
    public Recogedor(String material, String forma, String color) {
        this.material = material;
        this.forma = forma;
        this.color = color;
    }

    // Método
    public void recoger() {
        System.out.println("El recogedor de material " + material + ", forma " + forma + " y color " + color + " está recogiendo.");
    }
}
