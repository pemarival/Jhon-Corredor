package Java;

//Persona
public abstract class Clasea1 {
    protected String nombre;
    protected String documento;
}    

    //Constructor vacio
    public Clasea1() {
}
    //Construcor que asigna vacio 
    public Clasea1() {
    this.nombre = "";
    this.documento = "";
}
    //Constructor que aigna null
    public Clasea1() {
    this.nombre = null;
    this.documento = null;
}

    public abstract String getTipoPersona();
    


    

