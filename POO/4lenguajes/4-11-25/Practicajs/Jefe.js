class Jefe {
  // Atributos
  #nombre; // privado con #
  pago;
  experiencia;
  json = '{"nombre":"Lucas", "pago":1000000, "experiencia":true}';
  activo; // número (equivalente al byte en Java)

  // Constructor
  constructor(nombre, pago, experiencia, activo) {
    this.#nombre = nombre;
    this.pago = pago;
    this.experiencia = experiencia;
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
  pagar() {
    console.log("El jefe paga puntual a todos sus empleados");
  }

  saludar() {
    console.log(`Hola ${this.#nombre} bienvenido!`);
  }

  // Métodos con parámetros
  agradecer(apellido) {
    console.log(`Querido ${apellido}, gracias por liderarnos`);
  }

  // Métodos o funciones que retornan valores
  sumarJefes(a, b) {
    return a + b;
  }

  obtenerDespedida() {
    return "Adiós jefe";
  }
}

// Ejemplo de uso

const jefe1 = new Jefe("Lucas", 1000000, true, 1);
console.log(jefe1.json)
jefe1.saludar();
jefe1.pagar();
jefe1.agradecer("Martínez");
console.log("Suma de jefes:", jefe1.sumarJefes(2, 3));
console.log(jefe1.obtenerDespedida());
console.log(jefe1.getNombre());
jefe1.setNombre("Santiago");
console.log(jefe1.getNombre());