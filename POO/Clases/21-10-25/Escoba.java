public class Escoba {

    // Atributos
    String material;
    String forma;
    String color;

    // Constructor
    public Escoba(String material, String forma, String color) {
        this.material = material;
        this.forma = forma;
        this.color = color;
    }

    // Método
    public void barrer() {
        System.out.println("La escoba de material " + material + ", forma " + forma + " y color " + color + " está barriendo.");
    }
}