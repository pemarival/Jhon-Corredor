//Instructor
public class Clasen1 : Clasea1, Interfaz1 {
    private string especialidad;

    public Clasen1() : base() {
        this.especialidad = "";
    }

    public Clasen1(string nombre, string documento, string especialidad) : base(nombre, documento) {
        this.especialidad = especialidad;
    }

    public override string GetTipoPersona() {
        return "Instructor";
    }

    public void DictarClase() {
        System.Console.WriteLine("Dictando clase de " + especialidad);
    }

    public void CalificarActividades() {
        System.Console.WriteLine("Calificando actividades");
    }

    public void PrepararClase() {
        System.Console.WriteLine("Preparando la clase de " + especialidad);
    }
}