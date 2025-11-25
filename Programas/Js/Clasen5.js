class _BaseClasea5 {
  constructor(fechaGeneracion) {
    this.fechaGeneracion = fechaGeneracion;
  }
  generar() { throw new Error("Implementar generar"); }
}

class Clasen5_js extends _BaseClasea5 {
  constructor(fechaGeneracion, nombreCurso) {
    super(fechaGeneracion);
    this.nombreCurso = nombreCurso;
  }

  generar() {
    console.log(`Generando reporte del curso: ${this.nombreCurso} el día ${this.fechaGeneracion}`);
  }

  enviarPorCorreo(destinatario) {
    console.log(`Enviando reporte del curso '${this.nombreCurso}' a ${destinatario}`);
  }

  exportarPDF() {
    console.log(`Exportando reporte del curso '${this.nombreCurso}' a PDF.`);
  }
}