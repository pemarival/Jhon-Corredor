public class Bolso {

    // Atributos
    String marca;
    double precio;
    String color;

    // Constructor
    public Bolso(String marca, double precio, String color) {
        this.marca = marca;
        this.precio = precio;
        this.color = color;
    }

    // Método guardar que usa solo el atributo 'marca'
    public void guardar() {
        System.out.println("El bolso de marca " + marca + " ha sido guardado.");
    }
}