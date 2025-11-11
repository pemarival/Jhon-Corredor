using System;

namespace Practicacs
{
    public class Empresa
    {
        private string nombre;
        public int capital;
        protected bool registrada;
        public string json = "{\"nombre\":\"Pictusatra\", \"capital\":50000, \"registrada\":true}";
        public byte activo;

        public Empresa(string nombre, int capital, bool registrada)
        {
            this.nombre = nombre;
            this.capital = capital;
            this.registrada = registrada;
        }

        public string GetNombre() => nombre;
        public void SetNombre(string nombre) => this.nombre = nombre;

        public void MostrarGastos() => Console.WriteLine("La empresa tiene gastos mensuales fijos.");
        public void Saludar() => Console.WriteLine($"Hola {nombre}, ¡bienvenida!");
        public void Agradecer(string nombre) => Console.WriteLine($"Querida empresa {nombre}, gracias por confiar.");
        public int SumarEmpresas(int a, int b) => a + b;
        public string ObtenerDespedida() => "Adiós empresa";
    }
}
