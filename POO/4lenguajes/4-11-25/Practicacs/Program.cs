using System;

namespace Practicacs
{
    public class Program {
        public static void Main(string[] args)
        {
            Console.WriteLine("----- CLIENTE -----");
            Cliente cliente1 = new Cliente("Karla", 18, true);
            Console.WriteLine(cliente1.json);
            cliente1.Saludar();
            cliente1.Comprar();
            cliente1.Agradecer("Rastacuando");
            Console.WriteLine("Suma de clientes: " + cliente1.SumarClientes(3, 4));
            Console.WriteLine(cliente1.ObtenerDespedida());

            Console.WriteLine("\n----- EMPLEADO -----");
            Empleado empleado1 = new Empleado("Carlos", 1000, false);
            Console.WriteLine(empleado1.json);
            empleado1.Saludar();
            empleado1.Facturar();
            empleado1.Agradecer("Carlos");
            Console.WriteLine("Suma de empleados: " + empleado1.SumarEmpleados(5, 3));
            Console.WriteLine(empleado1.ObtenerDespedida());

            Console.WriteLine("\n----- EMPRESA -----");
            Empresa empresa1 = new Empresa("Pictusatra", 50000, true);
            Console.WriteLine(empresa1.json);
            empresa1.Saludar();
            empresa1.MostrarGastos();
            empresa1.Agradecer("Pictusatra");
            Console.WriteLine("Suma de empresas: " + empresa1.SumarEmpresas(3, 2));
            Console.WriteLine(empresa1.ObtenerDespedida());

            Console.WriteLine("\n----- INVERSIONISTA -----");
            Inversionista inversionista1 = new Inversionista("Juana", 2000000, false);
            Console.WriteLine(inversionista1.json);
            inversionista1.Saludar();
            inversionista1.Invertir();
            inversionista1.Agradecer("Juana");
            Console.WriteLine("Suma de inversionistas: " + inversionista1.SumarInversionistas(10, 5));
            Console.WriteLine(inversionista1.ObtenerDespedida());

            Console.WriteLine("\n----- JEFE -----");
            Jefe jefe1 = new Jefe("Lucas", 1000000, true);
            Console.WriteLine(jefe1.json);
            jefe1.Saludar();
            jefe1.Pagar();
            jefe1.Agradecer("Martínez");
            Console.WriteLine("Suma de jefes: " + jefe1.SumarJefes(2, 3));
            Console.WriteLine(jefe1.ObtenerDespedida());
        }
    }
}
