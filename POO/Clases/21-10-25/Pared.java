public class Pared {

    // Atributos
    String material;
    String forma;
    String color;

    // Constructor
    public Pared(String material, String forma, String color) {
        this.material = material;
        this.forma = forma;
        this.color = color;
    }

    // Método
    public void proteger() {
        System.out.println("La pared de material " + material + ", forma " + forma + " y color " + color + " está protegiendo el espacio.");
    }
}
