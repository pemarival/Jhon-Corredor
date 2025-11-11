class Empleado {
  // Atributos
  #nombre; // privado con #
  ganancias;
  tarjetaidentificadora;
  json = '{"nombre":"Carlos", "ganancias":1000, "tarjetaidentificadora":false}';
  activo; // número que representa el estado (como byte en Java)

  // Constructor
  constructor(nombre, ganancias, tarjetaidentificadora, activo) {
    this.#nombre = nombre;
    this.ganancias = ganancias;
    this.tarjetaidentificadora = tarjetaidentificadora;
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
  facturar() {
    console.log("Nuestros empleados facturan a diario");
  }

  saludar() {
    console.log(`Hola ${this.#nombre} bienvenido!`);
  }

  // Métodos con parámetros
  agradecer(nombre) {
    console.log(`Querido ${nombre}, gracias por trabajar con nosotros`);
  }

  // Métodos o funciones que retornan valores
  sumarEmpleados(a, b) {
    return a + b;
  }

  obtenerDespedida() {
    return "Chao empleado";
  }
}

// Ejemplo de uso
const empleado1 = new Empleado("Carlos", 1000, false, 1);
console.log(empleado1.json)
empleado1.saludar();
empleado1.facturar();
empleado1.agradecer("Carlos");
console.log("Suma de empleados:", empleado1.sumarEmpleados(5, 3));
console.log(empleado1.obtenerDespedida());
console.log(empleado1.getNombre());
empleado1.setNombre("Fernando");
console.log(empleado1.getNombre());