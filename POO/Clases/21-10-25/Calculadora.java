public class Calculadora {

    // Atributos
    double costo;
    String color;
    double precio;

    // Constructor
    public Calculadora(double costo, String color, double precio) {
        this.costo = costo;
        this.color = color;
        this.precio = precio;
    }

    // Método 
    public void calcular() {
        System.out.println("La calculadora de color " + color + " está calculando.");
    }
}
