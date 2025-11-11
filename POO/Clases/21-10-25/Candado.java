public class Candado {

    // Atributos
    String material;
    String marca;
    String color;

    //Constructor
    public Candado(String material, String marca, String color) {
        this.material = material;
        this.marca = marca;
        this.color = color;
    }

    // Método
    public void asegurar() {
        System.out.println("El candado de marca " + marca + " está asegurado.");
    }
}
