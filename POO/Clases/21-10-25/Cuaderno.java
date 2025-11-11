public class Cuaderno {

    // Atributos
    String diseño;
    String material;
    String precio;

    // Constructor
    public Cuaderno(String diseño, String material, String precio) {
        this.diseño = diseño;
        this.material = material;
        this.precio = precio;
    }

    // Método
    public void mostrar() {
        System.out.println("El cuaderno de diseño " + diseño + ", material " + material + " y precio " + precio + " está listo para usar.");
    }
}