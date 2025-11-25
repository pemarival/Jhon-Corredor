//Reporte
class Clasea5 {
  constructor(fechaGeneracion) {
    if (new.target === Clasea5) throw new Error("Clasea5 es abstracta.");
    this.fechaGeneracion = fechaGeneracion;
  }

  generar() {
    throw new Error("generar() debe implementarse en la subclase.");
  }
}
