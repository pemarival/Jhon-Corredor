public class Cartuchera {

    // Atributos
    String tamaño;
    String forma;
    String color;

    // Constructor
    public Cartuchera(String tamaño, String forma, String color) {
        this.tamaño = tamaño;
        this.forma = forma;
        this.color = color;
    }

    // Método (usa solo un atributo)
    public void guardar() {
        System.out.println("La cartuchera de color " + color + " está guardando útiles.");
    }
}
