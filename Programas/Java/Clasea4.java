package Java;

//Material estudio
public abstract class Clasea4 {
    protected String titulo;
    protected String autor;

    //Contructor sobrecargado 
    public Clasea4(String titulo) {
    this.titulo = titulo;
}

    public Clasea4(String titulo, String autor) {
    this.titulo = titulo;
    this.autor = autor;
}

    public abstract void mostrar();
}

    
