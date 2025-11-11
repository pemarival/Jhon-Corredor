public class Celular {

    // Atributos
    String material;
    String forma;
    String color;

    // Constructor
    public Celular(String material, String forma, String color) {
        this.material = material;
        this.forma = forma;
        this.color = color;
    }

    // Método 
    public void usar() {
        System.out.println("El celular de color " + color + " está siendo usado.");
    }
}
