public class Bombillo {

    // Atributos
    String material;
    String forma;
    String color;

    // Constructor
    public Bombillo(String material, String forma, String color) {
        this.material = material;
        this.forma = forma;
        this.color = color;
    }

    // Método 
    public void alumbrar() {
        System.out.println("El bombillo de color " + color + " está alumbrando.");
    }
}
