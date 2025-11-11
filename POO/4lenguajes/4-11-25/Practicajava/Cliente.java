public class Cliente {

    // Modificadores de acceso, tipos de datos y atributos.

    private String nombre;
    public int edad;
    protected boolean cedula;
    String json = "{\"nombre\":\"Karla\", \"edad\":22, \":true}";
    byte activo;

    // Encapsulación 

    public String getNombre(){
        return nombre;
    }

    public void setNombre(String nombre){
        this.nombre = nombre;
    }

    // Método sin parámetros. 

    public void comprar() {
        System.out.println("Nuestros clientes compran nuestros productos");
    }

    public void saludar() {
        System.out.println("Hola "+ nombre + " bienvenida!");

    }

    // Método con parámetros.

    public void agradecer(String nombre) {
        System.out.println("Querido " + nombre + ", gracias por comprar");
    }

    public void sumar(int a, int b) {
    int resultado = a + b;
    System.out.println("La suma es: " + resultado);
    }


    // Métodos o funciones que retornan parámetros 

    public int sumarClientes(int a, int b) {
        return a + b;
    }

    public String obtenerDespedida() {
        return "Chao cliente";
    }

}

