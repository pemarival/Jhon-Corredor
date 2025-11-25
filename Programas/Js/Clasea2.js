//Curso base
class Clasea2 {
  constructor(nombre, codigo, duracionHoras) {
    if (new.target === Clasea2) throw new Error("Clasea2 es abstracta.");
    this.nombre = nombre;
    this.codigo = codigo;
    this.duracionHoras = duracionHoras;
  }

  iniciarCurso() {
    throw new Error("iniciarCurso() debe implementarse en la subclase.");
  }
}