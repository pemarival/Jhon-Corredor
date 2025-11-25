class _BaseClasea4 {
  constructor(titulo, autor = null) {
    this.titulo = titulo;
    this.autor = autor;
  }
  mostrar() { throw new Error("Implementar mostrar"); }
}

class Clasen4_js extends _BaseClasea4 {
  constructor(titulo, autor, numPaginas) {
    super(titulo, autor);
    this.numPaginas = numPaginas;
  }

  mostrar() {
    console.log("Abriendo PDF: " + this.titulo);
  }

  descargar() {
    console.log("Descargando PDF: " + this.titulo);
  }

  abrir() {
    console.log("Abriendo PDF: " + this.titulo);
  }

  imprimir() {
    console.log("Imprimiendo PDF: " + this.titulo);
  }
}