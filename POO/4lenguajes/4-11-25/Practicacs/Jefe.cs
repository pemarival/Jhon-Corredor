using System;

namespace Practicacs
{
    public class Jefe
    {
        private string nombre;
        public int pago;
        protected bool experiencia;
        public string json = "{\"nombre\":\"Lucas\", \"pago\":1000000, \"experiencia\":true}";
        public byte activo;

        public Jefe(string nombre, int pago, bool experiencia)
        {
            this.nombre = nombre;
            this.pago = pago;
            this.experiencia = experiencia;
        }

        public string GetNombre() => nombre;
        public void SetNombre(string nombre) => this.nombre = nombre;

        public void Pagar() => Console.WriteLine("El jefe paga puntual a todos sus empleados.");
        public void Saludar() => Console.WriteLine($"Hola {nombre}, ¡bienvenido!");
        public void Agradecer(string apellido) => Console.WriteLine($"Querido {apellido}, gracias por liderarnos.");
        public int SumarJefes(int a, int b) => a + b;
        public string ObtenerDespedida() => "Adiós jefe";
    }
}
