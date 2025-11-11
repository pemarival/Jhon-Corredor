public class Corrector {

    // Atributos
    String marca;
    String material;
    String tamaño;

    // Constructor
    public Corrector(String marca, String material, String tamaño) {
        this.marca = marca;
        this.material = material;
        this.tamaño = tamaño;
    }

    // Método
    public void borrar() {
        System.out.println("El corrector de marca " + marca + " ha borrado el contenido.");
    }
}

