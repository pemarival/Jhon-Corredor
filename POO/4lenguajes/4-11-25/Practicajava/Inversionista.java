public class Inversionista {

    // Modificadores de acceso, tipos de datos y atributos.

    private String nombre;
    public int inversion;
    protected boolean certificado;
    String json = "{\"nombre\":\"Juana\", \"inversion\":2000000, \":false}";
    byte activo;

    // Constructor.

    public Inversionista(String nombre, int inversion, boolean certificado){
        this.nombre = nombre;
        this.inversion = inversion;
        this.certificado = certificado;
    }

    // Encapsulación.

    public String getNombre(){
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    // Método sin parámetros.

    public void invertir(){
        System.out.println("Nuestro inversionista nos consigna a diario");
    }

    public void saludar(){
        System.out.println("Hola "+ nombre+ " bienvenido!");
    }

    // Método con parámetos.

    public void agradecer(String nombre){
        System.out.println("Querido "+ nombre+" gracias por consignar");
    }

    // Metodos o funciones con parámetros de retorno 

    public int sumarInversionistas(int a, int b){
        return a + b;
    }

    public String obtenerDespedida(){
        return "Adios inversionista";
    }

    
}
