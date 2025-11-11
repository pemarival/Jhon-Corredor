public class Regla {

    // Atributos
    String material;
    String forma;
    String color;

    // Constructor
    public Regla(String material, String forma, String color) {
        this.material = material;
        this.forma = forma;
        this.color = color;
    }

    // Método
    public void medir() {
        System.out.println("La regla de material " + material + ", forma " + forma + " y color " + color + " está midiendo.");
    }
}
