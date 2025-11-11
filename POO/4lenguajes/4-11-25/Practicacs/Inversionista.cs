using System;

namespace Practicacs
{
    public class Inversionista
    {
        private string nombre;
        public int inversion;
        protected bool certificado;
        public string json = "{\"nombre\":\"Juana\", \"inversion\":2000000, \"certificado\":false}";
        public byte activo;

        public Inversionista(string nombre, int inversion, bool certificado)
        {
            this.nombre = nombre;
            this.inversion = inversion;
            this.certificado = certificado;
        }

        public string GetNombre() => nombre;
        public void SetNombre(string nombre) => this.nombre = nombre;

        public void Invertir() => Console.WriteLine("El inversionista deposita su dinero en la empresa.");
        public void Saludar() => Console.WriteLine($"Hola {nombre}, ¡bienvenido!");
        public void Agradecer(string nombre) => Console.WriteLine($"Querido {nombre}, gracias por invertir.");
        public int SumarInversionistas(int a, int b) => a + b;
        public string ObtenerDespedida() => "Adiós inversionista";
    }
}
