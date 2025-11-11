public class Jefe {

    // Modificadores de acceso, tipos de datos y atributos.

    private String nombre;
    public int pago;
    protected boolean experiencia;
    String json = "{\"nombre\":\"Lucas\", \"pago\":1000000, \":true}";
    byte activo;

    // Constructor.

    public Jefe(String nombre, int pago, boolean experiencia){
        this.nombre = nombre;
        this.pago = pago;
        this.experiencia = experiencia;
    }

    //Encapsulación.

    public String getNombre(){
        return nombre;
    }

    public void setNombre(String nombre){
        this.nombre = nombre;
    }

    // Método sin parámetros.

    public void pagar(){
        System.out.println("El jefe paga puntual a todos sus empleados");
    }

    public void saludar(){
        System.out.println("Hola "+ nombre+ "bienvenido!");
    }

    // Método con parámetos.

    public void agradecer(String apellido){
        System.out.println("Querido "+apellido+" gracias por liderarnos");
    }

    // Métodos o funciones con parámetros de entorno.

    public int sumarJefes(int a, int b) {
        return a + b;
    }

    public String obtenerDespedida(){
        return "Adios jefe";
    }

    
}
