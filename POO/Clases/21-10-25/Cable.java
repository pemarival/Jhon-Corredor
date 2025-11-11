public class Cable {

    // Atributos
    String color;
    double largo;   // largo en metros, por ejemplo
    String marca;

    // Constructor
    public Cable(String color, double largo, String marca) {
        this.color = color;
        this.largo = largo;
        this.marca = marca;
    }

    // Método (usa solo el atributo 'marca')
    public void cargar() {
        System.out.println("El cable de la marca " + marca + " está cargando.");
    }
}
