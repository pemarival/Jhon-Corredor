package main

import "fmt"

//Reporte curso
type Clasen5 struct {
    *Clasea5
    nombreCurso string
}

func NewClasen5(fechaGeneracion, nombreCurso string) *Clasen5 {
    return &Clasen5{Clasea5: NewClasea5(fechaGeneracion), nombreCurso: nombreCurso}
}

func (c *Clasen5) Generar() {
    fmt.Printf("Generando reporte del curso: %s el día %s\n", c.nombreCurso, c.fechaGeneracion)
}
func (c *Clasen5) EnviarPorCorreo(destinatario string) {
    fmt.Printf("Enviando reporte del curso '%s' a %s\n", c.nombreCurso, destinatario)
}
func (c *Clasen5) ExportarPDF() {
    fmt.Printf("Exportando reporte del curso '%s' a PDF.\n", c.nombreCurso)
}