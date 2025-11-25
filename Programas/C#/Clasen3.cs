//Examen
public class Clasen3 : Clasea3, Interfaz3 {
    private int totalPreguntas;

    public Clasen3(string nombre, int puntajeMaximo, int totalPreguntas) : base() {
        this.nombre = nombre;
        this.puntajeMaximo = puntajeMaximo;
        this.totalPreguntas = totalPreguntas;
    }

    public override int Calificar(int respuestasCorrectas) {
        if (totalPreguntas == 0) return 0;
        return (respuestasCorrectas * puntajeMaximo) / totalPreguntas;
    }

    public void GenerarPreguntas() {
        // lógica para generar preguntas
    }

    public void MostrarResultados() {
        System.Console.WriteLine($"Resultados - totalPreguntas: {totalPreguntas}, puntajeMaximo: {puntajeMaximo}");
    }
}