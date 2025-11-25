//Material estudio
class Clasea4 {
  constructor(titulo, autor = null) {
    if (new.target === Clasea4) throw new Error("Clasea4 es abstracta.");
    this.titulo = titulo;
    this.autor = autor;
  }

  mostrar() {
    throw new Error("mostrar() debe implementarse en la subclase.");
  }
}