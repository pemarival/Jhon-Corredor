//Persona
class Clasea1 {
  constructor(nombre = "", documento = "") {
    if (new.target === Clasea1) {
      // Emular abstract: impedir instanciación directa
      // Si quieres permitir instanciarlo quita esta comprobación.
      throw new Error("Clasea1 es abstracta y no puede instanciarse directamente.");
    }
    this.nombre = nombre;
    this.documento = documento;
  }

  // método abstracto emulado
  getTipoPersona() {
    throw new Error("Método abstracto getTipoPersona() debe implementarse en la subclase.");
  }
}