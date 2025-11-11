public class Piso {

    // Atributos
    String material;
    String forma;
    String color;

    // Constructor
    public Piso(String material, String forma, String color) {
        this.material = material;
        this.forma = forma;
        this.color = color;
    }

    // Método
    public void sostener() {
        System.out.println("El piso de material " + material + ", forma " + forma + " y color " + color + " está sosteniendo objetos.");
    }
}