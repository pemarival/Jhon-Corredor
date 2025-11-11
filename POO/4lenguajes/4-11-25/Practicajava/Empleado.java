public class Empleado {

    // Modificadores de acceso, tipos de datos y atributos. 

    private String nombre;
    public int ganancias;
    protected boolean tarjetaidentificadora;
    String json = "{\"nombre\":\"Carlos\", \"ganancias\":1000, \":false}";
    byte activo;

    // Constructor.

    public Empleado (String nombre, int ganancias, boolean tarjetaidentificadora) {
        this.nombre = nombre;
        this.ganancias = ganancias;
        this.tarjetaidentificadora = tarjetaidentificadora;
    }

    // Encapsulación.

    public String getNombre(){
        return nombre;
    }

    public void setNombre(String nombre){
        this.nombre = nombre;
    }

    // Método sin parámetros.

    public void facturar(){
        System.out.println("Nuestros empleados facturan a diario");
    }

    public void saludar(){
        System.out.println("Hola "+ nombre+ " bienvenido!");
    }

    // Métodos con parámetos.

    public void agradecer(String nombre){
        System.out.println("Querido "+ nombre+ ", gracias por trabajar con nosotros");
    }

    // Métodos o funciones con parámetros de retorno

    public int sumarEmpleados(int a, int b){
        return a + b;
    }

    public String obtenerDespedida(){
        return "Chao empleado";
    }

   
}

