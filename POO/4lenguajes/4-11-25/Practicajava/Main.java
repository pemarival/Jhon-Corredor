public class Main {
 
    public static void main(String[] args) {

        // objetos e instancias 

        // objeto creado sin constructor (todavía no hay valores asignados)

        Cliente cliente1 = new Cliente();
        System.out.println(cliente1.json);
        cliente1.setNombre("karla"); // privado
        cliente1.edad=22; // publico
        cliente1.cedula = true;
        cliente1.activo = 1;
        System.out.println(cliente1.getNombre() + " tiene " + cliente1.edad + " con "+ cliente1.cedula +" "+cliente1.activo);


        System.out.println("----------");

        // objetos creados con constructor

        Empleado empleado1 = new Empleado("Carlos",1000, false);
        Empresa empresa1 = new Empresa("Pictusatra", 50000, true);
        Inversionista inversionista1 = new Inversionista("Juana",2000000, false);
        Jefe jefe1 = new Jefe("Lucas",1000000, true);

        // Métodos 
        System.out.println(cliente1.json);
        cliente1.comprar();
        cliente1.saludar();
        cliente1.agradecer("Rastacuando");
        System.out.println("Hay " +cliente1.sumarClientes(300, 397)+ " clientes");
        System.out.println(cliente1.obtenerDespedida());

        System.out.println("----------");
        
        System.out.println(empleado1.json);
        empleado1.facturar();
        empleado1.saludar();
        empleado1.agradecer("Piroberta");
        System.out.println("Hay "+ empleado1.sumarEmpleados(50, 3)+" empleados");
        System.out.println(empleado1.obtenerDespedida());

        System.out.println("----------");

        System.out.println(empresa1.json);
        empresa1.mostrarGastos();
        empresa1.saludar();
        empresa1.agradecer("Mago");
        System.out.println("Hay "+ empresa1.sumarEmpresas(132, 150)+ " en el país");
        System.out.println(empresa1.obtenerDespedida());

        System.out.println("----------");

        System.out.println(inversionista1.json);
        inversionista1.invertir();
        inversionista1.saludar();
        inversionista1.agradecer("Chato");
        System.out.println("Hay "+ inversionista1.sumarInversionistas(123, 250)+ "inversionistas");
        System.out.println(inversionista1.obtenerDespedida());

        System.out.println("----------");

        System.out.println(jefe1.json);
        jefe1.pagar();
        jefe1.saludar();
        jefe1.agradecer("tovar");
        System.out.println("Hay "+ jefe1.sumarJefes(1, 4)+ " jefes");
        System.out.println(jefe1.obtenerDespedida());

        System.out.println("----------");

        // Trae los nombres predeterminados

        System.out.println(cliente1.getNombre());
        System.out.println(empleado1.getNombre());
        System.out.println(empresa1.getNombre());
        System.out.println(inversionista1.getNombre());
        System.out.println(jefe1.getNombre());

        System.out.println("----------");

        // Set, cambia los nombres

        cliente1.setNombre("Esperanza");
        empleado1.setNombre("Thomas");
        empresa1.setNombre("Paz");
        inversionista1.setNombre("Juan");
        jefe1.setNombre("Santiago");


        // Get, trae los nombres actualizados

        System.out.println(cliente1.getNombre());
        System.out.println(empleado1.getNombre());
        System.out.println(empresa1.getNombre());
        System.out.println(inversionista1.getNombre());
        System.out.println(jefe1.getNombre());
       
        System.out.println("----------");

    }
    
}
