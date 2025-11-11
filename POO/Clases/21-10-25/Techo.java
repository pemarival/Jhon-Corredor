public class Techo {

    // Atributos
    String material;
    String forma;
    String color;

    // Constructor
    public Techo(String material, String forma, String color) {
        this.material = material;
        this.forma = forma;
        this.color = color;
    }

    // Método
    public void cubrir() {
        System.out.println("El techo de material " + material + ", forma " + forma + " y color " + color + " está cubriendo el lugar.");
    }
}