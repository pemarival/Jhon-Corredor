public class Profesor {

    // Atributos
    String nombre;
    String materia;
    int edad;

    // Constructor
    public Profesor(String nombre, String materia, int edad) {
        this.nombre = nombre;
        this.materia = materia;
        this.edad = edad;
    }

    // Método
    public void enseñar() {
        System.out.println("El profesor " + nombre + " de la materia " + materia + " con " + edad + " años está enseñando.");
    }
}