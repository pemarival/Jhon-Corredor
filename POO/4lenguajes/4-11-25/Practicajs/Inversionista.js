class Inversionista {
  // Atributos
  #nombre; // privado con #
  inversion;
  certificado;
  json = '{"nombre":"Juana", "inversion":2000000, "certificado":false}';
  activo; // número (similar al byte en Java)

  // Constructor
  constructor(nombre, inversion, certificado, activo) {
    this.#nombre = nombre;
    this.inversion = inversion;
    this.certificado = certificado;
    this.activo = activo;
  }

  // Encapsulación (getters y setters)
  getNombre() {
    return this.#nombre;
  }

  setNombre(nombre) {
    this.#nombre = nombre;
  }

  // Métodos sin parámetros
  invertir() {
    console.log("Nuestro inversionista nos consigna a diario");
  }

  saludar() {
    console.log(`Hola ${this.#nombre} bienvenido!`);
  }

  // Métodos con parámetros
  agradecer(nombre) {
    console.log(`Querido ${nombre}, gracias por consignar`);
  }

  // Métodos o funciones que retornan valores
  sumarInversionistas(a, b) {
    return a + b;
  }

  obtenerDespedida() {
    return "Adiós inversionista";
  }
}

// Ejemplo de uso
const inversionista1 = new Inversionista("Juana", 2000000, false, 1);
console.log(inversionista1.json)
inversionista1.saludar();
inversionista1.invertir();
inversionista1.agradecer("Juana");
console.log("Suma de inversionistas:", inversionista1.sumarInversionistas(10, 5));
console.log(inversionista1.obtenerDespedida());
console.log(inversionista1.getNombre());
inversionista1.setNombre("Diana");
console.log(inversionista1.getNombre());