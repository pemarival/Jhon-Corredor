class _BaseClasea2 {
  constructor(nombre, codigo, duracionHoras) {
    this.nombre = nombre;
    this.codigo = codigo;
    this.duracionHoras = duracionHoras;
  }
  iniciarCurso() { throw new Error("Implementar iniciarCurso"); }
}

class Clasen2_js extends _BaseClasea2 {
  constructor(nombre, codigo, duracionHoras, plataforma) {
    super(nombre, codigo, duracionHoras);
    this.plataforma = plataforma;
  }

  iniciarCurso() {
    console.log("Iniciando curso virtual en: " + this.plataforma);
  }

  agregarLeccion(leccion) {
    console.log("Agregando lección: " + leccion + " al curso en: " + this.plataforma);
  }

  finalizarCurso() {
    console.log("Finalizando curso virtual en: " + this.plataforma);
  }
}