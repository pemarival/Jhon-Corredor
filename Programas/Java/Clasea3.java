package Java;

//Evaluacion
public abstract class Clasea3 {
    protected String nombre;
    protected int puntajeMaximo;

    public Clasea3() {
    }

    // Constructor copia
    public Clasea3(Clasea3 original) {
    this.nombre = original.nombre;
    this.puntajeMaximo = original.puntajeMaximo;
}

    public abstract int calificar(int respuestasCorrectas);
}

