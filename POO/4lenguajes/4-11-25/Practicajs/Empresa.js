class Empresa {
  // Atributos
  #nombre; // privado con #
  gastos;
  segurosocial;
  json = '{"nombre":"Pictusatra", "gastos":50000, "segurosocial":true}';
  activo; // número (equivalente al byte en Java)

  // Constructor
  constructor(nombre, gastos, segurosocial, activo) {
    this.#nombre = nombre;
    this.gastos = gastos;
    this.segurosocial = segurosocial;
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
  mostrarGastos() {
    console.log("Nuestra empresa es la mejor a nivel mundial");
  }

  saludar() {
    console.log(`Hola ${this.#nombre} bienvenido!`);
  }

  // Métodos con parámetros
  agradecer(nombre) {
    console.log(`Querido ${nombre}, gracias por crear la empresa`);
  }

  // Métodos que retornan valores
  sumarEmpresas(a, b) {
    return a + b;
  }

  obtenerDespedida() {
    return "Chao empresa";
  }
}

// Ejemplo de uso
const empresa1 = new Empresa("Pictusatra", 50000, true, 1);
console.log(empresa1.json)
empresa1.saludar();
empresa1.mostrarGastos();
empresa1.agradecer("Pictusatra");
console.log("Suma de empresas:", empresa1.sumarEmpresas(3, 2));
console.log(empresa1.obtenerDespedida());
console.log(empresa1.getNombre());
empresa1.setNombre("Dululu");
console.log(empresa1.getNombre());
