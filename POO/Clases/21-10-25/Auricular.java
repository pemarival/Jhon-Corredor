public class Auricular {

    // Atributos
    String marca;
    String color;
    double precio;

    // Constructor
    public Auricular(String marca, String color, double precio) {
        this.marca = marca;
        this.color = color;
        this.precio = precio;
    }

    // Método
    public void escuchar() {
        System.out.println("Estás escuchando música con los auriculares " + marca + " de color " + color + ".");
    }
}
