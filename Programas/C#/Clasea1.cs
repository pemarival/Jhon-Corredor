//Persona
public abstract class Clasea1 {
    protected string nombre;
    protected string documento;

    // Constructor por defecto (asigna cadenas vacías)
    protected Clasea1() {
        this.nombre = "";
        this.documento = "";
    }

    // Constructor que permite asignar null si se marca true
    protected Clasea1(bool asignarNull) {
        if (asignarNull) {
            this.nombre = null;
            this.documento = null;
        } else {
            this.nombre = "";
            this.documento = "";
        }
    }

    // Constructor con valores
    protected Clasea1(string nombre, string documento) {
        this.nombre = nombre;
        this.documento = documento;
    }

    public abstract string GetTipoPersona();
}