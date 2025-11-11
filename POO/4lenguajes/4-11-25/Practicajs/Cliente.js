class Cliente {
  // Atributos (en JS no se usan modificadores de acceso directamente)
  #nombre; // privado con #
  edad;
  cedula;
  json = '{"nombre":"Mariana", "edad":22, "cedula":true}';
  activo; // equivalente al byte en Java (usaremos number)

  // Constructor
  constructor(nombre, edad, cedula, activo) {
    this.#nombre = nombre;
    this.edad = edad;
    this.cedula = cedula;
    this.activo = activo;
  }

  // Encapsulación (getters y setters)
  getNombre() {
    return this.#nombre;
  }

  setNombre(nombre) {
    this.#nombre = nombre;
  }

  // Método sin parámetros
  comprar() {
    console.log("Nuestros clientes compran nuestros productos");
  }

  saludar() {
    console.log(`Hola ${this.#nombre} bienvenida!`);
  }

  // Método con parámetros
  agradecer(nombre) {
    console.log(`Querido ${nombre}, gracias por comprar`);
  }

  sumar(a, b) {
    const resultado = a + b;
    console.log("La suma es: " + resultado);
  }

  // Métodos que retornan valores
  sumarClientes(a, b) {
    return a + b;
  }

  obtenerDespedida() {
    return "Chao cliente";
  }
}

// Ejemplo de uso
const cliente1 = new Cliente("Mariana", 22, true, 1);
console.log(cliente1.json)
cliente1.saludar();
cliente1.comprar();
cliente1.agradecer("Mariana");
cliente1.sumar(4, 5);
console.log("Suma de clientes:", cliente1.sumarClientes(2, 3));
console.log(cliente1.obtenerDespedida());
console.log(cliente1.getNombre());
cliente1.setNombre("Laura");
console.log(cliente1.getNombre());
