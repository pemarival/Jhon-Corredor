//Curso base
public abstract class Clasea2 {
    protected string nombre;
    protected string codigo;
    protected int duracionHoras;

    //Constructor con parametros
    protected Clasea2(string nombre, string codigo, int duracionHoras) {
        this.nombre = nombre;
        this.codigo = codigo;
        this.duracionHoras = duracionHoras;
    }

    public abstract void IniciarCurso();
}