public class Aprendiz {

    // Atributos
    String nombre;
    int numero;
    int ficha;

    // Constructor
    public Aprendiz(String nombre, int numero, int ficha) {
        this.nombre = nombre;
        this.numero = numero;
        this.ficha = ficha;
    }

    // Método
    public void aprender() {
        System.out.println(nombre + " está aprendiendo en la ficha " + ficha + ".");
    }
}
