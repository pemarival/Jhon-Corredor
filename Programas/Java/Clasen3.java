package Java;

//Examen
public class Clasen3 extends Clasea3 implements Interfaz3 {
    private int totalPreguntas;

    public Clasen3(String nombre, int puntajeMaximo, int totalPreguntas) {
        super(); // llama al constructor vacío del padre
        this.nombre = nombre;
        this.puntajeMaximo = puntajeMaximo;
        this.totalPreguntas = totalPreguntas;
    }

    @Override
        //Calificar examen
    public int calificar(int respuestasCorrectas) {
        return (respuestasCorrectas * puntajeMaximo) / totalPreguntas;
    }

    @Override
    public void generarPreguntas() {
        //Generar preguntas por defecto
    }

    @Override
    public void mostrarResultados() {
        //Muestra datos básicos
        System.out.println("Resultados - totalPreguntas: " + totalPreguntas + ", puntajeMaximo: " + puntajeMaximo);
    }
}
