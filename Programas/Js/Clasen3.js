class _BaseClasea3 {
  constructor() {
    this.nombre = undefined;
    this.puntajeMaximo = undefined;
  }

  calificar() { throw new Error("Implementar calificar"); }
}

class Clasen3_js extends _BaseClasea3 {
  constructor(nombre, puntajeMaximo, totalPreguntas) {
    super();
    this.nombre = nombre;
    this.puntajeMaximo = puntajeMaximo;
    this.totalPreguntas = totalPreguntas;
  }

  calificar(respuestasCorrectas) {
    if (this.totalPreguntas === 0) return 0;
    return (respuestasCorrectas * this.puntajeMaximo) / this.totalPreguntas;
  }

  generarPreguntas() {
    // lógica
  }

  mostrarResultados() {
    console.log("Resultados - totalPreguntas: " + this.totalPreguntas + ", puntajeMaximo: " + this.puntajeMaximo);
  }
}