//Evaluacion
public abstract class Clasea3 {
    protected string nombre;
    protected int puntajeMaximo;

    protected Clasea3() { }

    // Constructor copia
    protected Clasea3(Clasea3 original) {
        this.nombre = original.nombre;
        this.puntajeMaximo = original.puntajeMaximo;
    }

    public abstract int Calificar(int respuestasCorrectas);
}