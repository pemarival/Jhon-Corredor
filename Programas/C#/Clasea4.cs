//Material de estudio
public abstract class Clasea4 {
    protected string titulo;
    protected string autor;

    //Constructor Sobrecargado
    public Clasea4(string titulo) {
        this.titulo = titulo;
    }

    public Clasea4(string titulo, string autor) {
        this.titulo = titulo;
        this.autor = autor;
    }

    public abstract void Mostrar();
}