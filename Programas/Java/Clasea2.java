package Java;

//Curso base
public abstract class Clasea2 {
    protected String nombre;
    protected String codigo;
    protected int duracionHoras;

    //Constructor con parametros
    public Clasea2(String nombre, String codigo, int duracionHoras) {
        this.nombre = nombre;
        this.codigo = codigo;
        this.duracionHoras = duracionHoras;
    }

    public abstract void iniciarCurso();
}

    

