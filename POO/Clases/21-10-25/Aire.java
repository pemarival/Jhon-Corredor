public class Aire {

    // Atributos
    String tamaño;
    String marca;
    String color;

    // Constructor
    public Aire(String tamaño, String marca, String color) {
        this.tamaño = tamaño;
        this.marca = marca;
        this.color = color;
    }

    // Método
    public void ventilar() {
        System.out.println("El aire " + marca + " está ventilando.");
    }
}
