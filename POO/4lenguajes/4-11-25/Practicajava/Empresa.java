public class Empresa {

    // Modificadores de acceso, tipos de datos y atributos.

    private String nombre;
    public int gastos;
    protected boolean segurosocial;
    String json = "{\"nombre\":\"Pictusatra\", \"gastos\":50000, \":true}";
    byte activo;

    // Constructor.

    public Empresa(String nombre, int gastos, boolean segurosocial ) {
        this.nombre = nombre;
        this.gastos = gastos;
        this.segurosocial = segurosocial;
    }

    // Encapsulación.

    public String getNombre(){
        return nombre;
    }

    public void setNombre(String nombre){
        this.nombre = nombre;
    }

    // Método sin parámetros.

    public void mostrarGastos(){
        System.out.println("Nuestra empresa es la mejor a nivel mundial" );
    }

    public void saludar(){
        System.out.println("Hola "+ nombre+ " bienvenido!");
    }

    // Métodos con parámetos.

    public void agradecer(String nombre){
        System.out.println("Querido "+ nombre + " gracias por crear la empresa");

    }

    // Métodos  o funciones con parámetros de retorno.

    public int sumarEmpresas(int a, int b){
        return a + b;
    }

    public String obtenerDespedida(){
        return "Chao empresa";
    }
    
}
