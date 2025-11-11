using System;

namespace Practicacs
{
    public class Cliente
    {
        private string nombre;
        public int edad;
        protected bool cedula;
        public string json = "{\"nombre\":\"Karla\", \"edad\":18, \"cedula\":true}";
        public byte activo;

        public Cliente(string nombre, int edad, bool cedula)
        {
            this.nombre = nombre;
            this.edad = edad;
            this.cedula = cedula;
        }

        public string GetNombre() => nombre;
        public void SetNombre(string nombre) => this.nombre = nombre;

        public void Comprar() => Console.WriteLine("El cliente compra todos los días.");
        public void Saludar() => Console.WriteLine($"Hola {nombre}, ¡bienvenido!");
        public void Agradecer(string nombre) => Console.WriteLine($"Querido {nombre}, gracias por tu compra.");
        public int SumarClientes(int a, int b) => a + b;
        public string ObtenerDespedida() => "Adiós cliente";
    }
}
