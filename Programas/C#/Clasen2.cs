//Curso virtual
public class Clasen2 : Clasea2, Interfaz2 {
    private string plataforma;

    public Clasen2(string nombre, string codigo, int duracionHoras, string plataforma)
        : base(nombre, codigo, duracionHoras) {
        this.plataforma = plataforma;
    }

    public override void IniciarCurso() {
        System.Console.WriteLine("Iniciando curso virtual en: " + plataforma);
    }

    public void AgregarLeccion(string leccion) {
        System.Console.WriteLine("Agregando lección: " + leccion + " al curso en: " + plataforma);
    }

    public void FinalizarCurso() {
        System.Console.WriteLine("Finalizando curso virtual en: " + plataforma);
    }
}