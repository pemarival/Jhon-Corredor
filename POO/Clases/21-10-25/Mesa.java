public class Mesa {

    // Atributos
    String material;
    String forma;
    String color;

    // Constructor
    public Mesa(String material, String forma, String color) {
        this.material = material;
        this.forma = forma;
        this.color = color;
    }

    // Método
    public void sostener() {
        System.out.println("La mesa de material " + material + ", forma " + forma + " y color " + color + " está sosteniendo objetos.");
    }
}