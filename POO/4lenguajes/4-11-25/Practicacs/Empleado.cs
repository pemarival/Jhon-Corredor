using System;

namespace Practicacs
{
    public class Empleado
    {
        private string nombre;
        public int salario;
        protected bool contratado;
        public string json = "{\"nombre\":\"Carlos\", \"salario\":1000, \"contratado\":false}";
        public byte activo;

        public Empleado(string nombre, int salario, bool contratado)
        {
            this.nombre = nombre;
            this.salario = salario;
            this.contratado = contratado;
        }

        public string GetNombre() => nombre;
        public void SetNombre(string nombre) => this.nombre = nombre;

        public void Facturar() => Console.WriteLine("El empleado genera facturas diariamente.");
        public void Saludar() => Console.WriteLine($"Hola {nombre}, ¡bienvenido!");
        public void Agradecer(string nombre) => Console.WriteLine($"Querido {nombre}, gracias por tu esfuerzo.");
        public int SumarEmpleados(int a, int b) => a + b;
        public string ObtenerDespedida() => "Adiós empleado";
    }
}
