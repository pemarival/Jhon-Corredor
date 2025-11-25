//Instructor
class _BaseClasea1 {
  constructor(nombre = "", documento = "") {
    this.nombre = nombre;
    this.documento = documento;
  }
  getTipoPersona() { throw new Error("Implementar getTipoPersona"); }
}

class Clasen1_js extends _BaseClasea1 {
  constructor(nombre = "", documento = "", especialidad = "") {
    super(nombre, documento);
    this.especialidad = especialidad;
  }

  getTipoPersona() {
    return "Instructor";
  }

  dictarClase() {
    console.log("Dictando clase de " + this.especialidad);
  }

  calificarActividades() {
    console.log("Calificando actividades");
  }

  prepararClase() {
    console.log("Preparando la clase de " + this.especialidad);
  }
}