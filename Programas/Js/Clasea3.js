//Evaluacion
class Clasea3 {
  constructor() {
    if (new.target === Clasea3) throw new Error("Clasea3 es abstracta.");
    this.nombre = undefined;
    this.puntajeMaximo = undefined;
  }

  // copia
  static copy(original) {
    const c = Object.create(this.prototype);
    c.nombre = original.nombre;
    c.puntajeMaximo = original.puntajeMaximo;
    return c;
  }

  calificar(respuestasCorrectas) {
    throw new Error("calificar() debe implementarse en la subclase.");
  }
}