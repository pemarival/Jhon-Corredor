public class Ventana {

    // Atributos
    String material;
    String forma;
    String color;

    // Constructor
    public Ventana(String material, String forma, String color) {
        this.material = material;
        this.forma = forma;
        this.color = color;
    }

    // Métodos
    public void abrir() {
        System.out.println("La ventana de material " + material + ", forma " + forma + " y color " + color + " se está abriendo.");
    }

    public void cerrar() {
        System.out.println("La ventana de material " + material + ", forma " + forma + " y color " + color + " se está cerrando.");
    }
}