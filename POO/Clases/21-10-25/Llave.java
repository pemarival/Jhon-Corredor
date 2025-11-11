public class Llave {

    // Atributos
    String material;
    String forma;
    String color;

    // Constructor
    public Llave(String material, String forma, String color) {
        this.material = material;
        this.forma = forma;
        this.color = color;
    }

    // Método
    public void acceder() {
        System.out.println("La llave de material " + material + ", forma " + forma + " y color " + color + " está accediendo.");
    }
}